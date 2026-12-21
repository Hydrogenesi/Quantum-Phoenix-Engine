from enum import Enum, auto
from typing import Dict, Any, List

class Phase(Enum):
    MERGE = auto()
    REPLICATE = auto()
    DIVIDE = auto()
    ABSOLUTE_ZERO = auto()
    APEX = auto()

class PhoenixConfig:
    def __init__(
        self,
        allow_apex_escape: bool = False,
        divide_to_zero_entropy_max: float = 0.2,
        entropy_max: float = 2.0,
        entropy_min: float = 0.0,
    ):
        self.allow_apex_escape = allow_apex_escape
        self.divide_to_zero_entropy_max = divide_to_zero_entropy_max
        self.entropy_max = entropy_max
        self.entropy_min = entropy_min

class PhoenixEngineV3:
    def __init__(self, config: PhoenixConfig):
        self.config = config
        self.history: List[Dict[str, Any]] = []

    def apply(self, op: str, state: Dict[str, Any]) -> Dict[str, Any]:
        s = state.copy()

        if op == "⊕":
            s["energy"] = s.get("energy", 0) + 0.1
        elif op == "⊗":
            s["energy"] = s.get("energy", 0) * 1.5
        elif op == "⊛":
            stack = s.get("harmonic_stack", [])
            stack.append("harmonic-pulse")
            s["harmonic_stack"] = stack
        elif op == "△":
            s["phase"] = "converging"
        elif op == "⊞":
            s["stability"] = "mirrored"

        self.history.append({"op": op, "before": state, "after": s})
        return s

    def apply_chain(self, ops, state):
        s = state
        for op in ops:
            s = self.apply(op, s)
        return s

    def undo_last(self, state):
        if not self.history:
            return state
        last = self.history.pop()
        return last["before"]

    def verify_convergence(self, state, target="Apex"):
        energy = state.get("energy", 0)
        phase = state.get("phase", "")
        converged = energy >= 1.0 and phase == "converging"
        return {"target": target, "converged": converged, "energy": energy, "phase": phase}

    def diff(self, before, after):
        delta = {}
        keys = set(before.keys()) | set(after.keys())
        for k in keys:
            if before.get(k) != after.get(k):
                delta[k] = {"before": before.get(k), "after": after.get(k)}
        return delta
