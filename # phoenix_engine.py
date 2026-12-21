# phoenix_engine.py

from enum import Enum, auto

class State(Enum):
    MERGE = auto()
    REPLICATE = auto()
    DIVIDE = auto()
    ABSOLUTE_ZERO = auto()
    APEX = auto()

class PhoenixEngine:
    def __init__(self, config):
        self.config = config
        self.history = []

    def step(self, state):
        energy = state.energy
        entropy = state.entropy

        # MERGE → REPLICATE
        if state.phase == State.MERGE:
            if energy > 0:
                return State.REPLICATE
            return State.MERGE

        # REPLICATE → DIVIDE
        if state.phase == State.REPLICATE:
            if entropy > self.config.divide_to_zero_entropy_max:
                return State.DIVIDE
            return State.REPLICATE

        # DIVIDE → ABSOLUTE_ZERO
        if state.phase == State.DIVIDE:
            if entropy <= self.config.divide_to_zero_entropy_max:
                return State.ABSOLUTE_ZERO
            return State.DIVIDE

        # ABSOLUTE_ZERO → APEX (escape disabled)
        if state.phase == State.ABSOLUTE_ZERO:
            if not self.config.allow_apex_escape:
                return State.APEX
            # escape enabled → oscillation
            if entropy > 0.2:
                return State.APEX
            return State.ABSOLUTE_ZERO

        # APEX → ABSOLUTE_ZERO (escape enabled)
        if state.phase == State.APEX:
            if self.config.allow_apex_escape:
                return State.ABSOLUTE_ZERO
            return State.APEX
