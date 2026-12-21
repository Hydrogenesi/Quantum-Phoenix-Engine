export class DragonNode {
  distribute(states) {
    return states.map((s, i) => ({
      ...s,
      node: `dragon-${i % 3}`,
    }));
  }
}
