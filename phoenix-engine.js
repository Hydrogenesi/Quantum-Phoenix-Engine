// api_phoenix_node.js
import express from "express";
import bodyParser from "body-parser";
import { PhoenixEngine } from "./phoenix-engine.js";

const app = express();
const phoenix = new PhoenixEngine();

app.use(bodyParser.json());

app.post("/apply-chain", (req, res) => {
  const { state, ops } = req.body;
  const newState = phoenix.applyChain(ops, state);
  const report = phoenix.verifyConvergence(newState);
  res.json({ state: newState, report });
});

app.post("/verify", (req, res) => {
  const { state } = req.body;
  const report = phoenix.verifyConvergence(state);
  res.json(report);
});

app.listen(8002, () => {
  console.log("Phoenix Node API on :8002");
});
