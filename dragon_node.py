class DragonNode:
    def distribute(self, states):
        result = []
        for i, s in enumerate(states):
            r = s.copy()
            r["node"] = f"dragon-{i % 3}"
            result.append(r)
        return result
