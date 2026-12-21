import express from "express";
import bodyParser from "body-parser";
import { PhoenixEngineV3, PhoenixConfig } from "./phoenix-state.js";
import { VinculumPrimum } from "./vinculum-primum.js";

const app = express();
const config = new PhoenixConfig({
  allow_apex_escape: true,
  divide_to_zero_entropy_max: 0.15,
});
const phoenix = new PhoenixEngineV3(config);
const vinculum = new VinculumPrimum();

app.use(bodyParser.json());

app.post("/step", (req, res) => {
  const { state } = req.body;
  const next = phoenix.step(state);
  const routed = vinculum.route(next);
  res.json({ next: routed });
});

app.post("/cascade", (req, res) => {
  const { state, steps } = req.body;
  const seq = phoenix.cascade(state, steps ?? 5).map((s) => vinculum.route(s));
  res.json({ sequence: seq });
});

app.post("/undo-last", (req, res) => {
  const { state } = req.body;
  const prev = phoenix.undoLast(state);
  res.json({ previous: prev });
});

app.listen(8002, () => {
  console.log("Phoenix Node Apex runtime on :8002");
});
