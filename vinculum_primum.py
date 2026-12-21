from typing import Dict, Any
from qpe_engine import QPEEngine
from dragon_node import DragonNode

class VinculumPrimum:
    def __init__(self, qpe: QPEEngine, dragon: DragonNode):
        self.qpe = qpe
        self.dragon = dragon

    def route(self, state: Dict[str, Any]) -> Dict[str, Any]:
        s = state.copy()

        if s.get("phase") == "superposition":
            s = self.qpe.handle(s)

        if s.get("load", 0) > 0.7:
            s = self.dragon.distribute([s])[0]

        return s
