export const State = Object.freeze({
  MERGE: "MERGE",
  REPLICATE: "REPLICATE",
  DIVIDE: "DIVIDE",
  ABSOLUTE_ZERO: "ABSOLUTE_ZERO",
  APEX: "APEX",
});

export class PhoenixConfig {
  constructor({
    allow_apex_escape = false,
    divide_to_zero_entropy_max = 0.2,
    entropy_max = 2.0,
    entropy_min = 0.0,
  } = {}) {
    this.allow_apex_escape = allow_apex_escape;
    this.divide_to_zero_entropy_max = divide_to_zero_entropy_max;
    this.entropy_max = entropy_max;
    this.entropy_min = entropy_min;
  }
}

export class PhoenixEngineV3 {
  constructor(config = new PhoenixConfig()) {
    this.config = config;
    this.history = [];
  }

  step(stateObj) {
    const phase = stateObj.phase;
    const energy = stateObj.energy ?? 0;
    const entropy = stateObj.entropy ?? 0;

    let nextPhase = phase;

    if (phase === State.MERGE) {
      nextPhase = energy > 0 ? State.REPLICATE : State.MERGE;
    } else if (phase === State.REPLICATE) {
      nextPhase =
        entropy > this.config.divide_to_zero_entropy_max
          ? State.DIVIDE
          : State.REPLICATE;
    } else if (phase === State.DIVIDE) {
      nextPhase =
        entropy <= this.config.divide_to_zero_entropy_max
          ? State.ABSOLUTE_ZERO
          : State.DIVIDE;
    } else if (phase === State.ABSOLUTE_ZERO) {
      if (!this.config.allow_apex_escape) {
        nextPhase = State.APEX;
      } else {
        nextPhase = entropy > 0.2 ? State.APEX : State.ABSOLUTE_ZERO;
      }
    } else if (phase === State.APEX) {
      nextPhase = this.config.allow_apex_escape
        ? State.ABSOLUTE_ZERO
        : State.APEX;
    }

    const nextState = { ...stateObj, phase: nextPhase };
    this.history.push({ before: stateObj, after: nextState });
    return nextState;
  }

  cascade(initialState, steps = 5) {
    let s = initialState;
    const seq = [s];
    for (let i = 0; i < steps; i++) {
      s = this.step(s);
      seq.push(s);
    }
    return seq;
  }

  undoLast(stateObj) {
    if (!this.history.length) return stateObj;
    const last = this.history.pop();
    return last.before;
  }
}

