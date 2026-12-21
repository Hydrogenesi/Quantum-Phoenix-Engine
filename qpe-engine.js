export class QPEEngine {
  handle(state) {
    const s = { ...state };
    s.superposed = true;
    s.branches = [
      { ...s, energy: (s.energy ?? 0) * 0.8 },
      { ...s, energy: (s.energy ?? 0) * 1.2 },
    ];
    return s;
  }
}
