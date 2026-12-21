class QPEEngine:
    def handle(self, state):
        s = state.copy()
        s["superposed"] = True
        s["branches"] = [
            {**s, "energy": s.get("energy", 0) * 0.8},
            {**s, "energy": s.get("energy", 0) * 1.2},
        ]
        return s
