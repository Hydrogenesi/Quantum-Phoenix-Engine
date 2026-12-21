import { QPEEngine } from "./qpe-engine.js";
import { DragonNode } from "./dragon-node.js";

export class VinculumPrimum {
  constructor() {
    this.qpe = new QPEEngine();
    this.dragon = new DragonNode();
  }

  route(state) {
    let s = { ...state };

    if (s.phase === "superposition") {
      s = this.qpe.handle(s);
    }

    if ((s.load ?? 0) > 0.7) {
      s = this.dragon.distribute([s])[0];
    }

    return s;
  }
}
