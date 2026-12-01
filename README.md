# KesslerGrid

<img src="project-motion.gif" width="920" alt="Two satellites follow intersecting orbital paths." />

A close approach between two satellites creates a coordination problem: which operator should spend fuel to move? KesslerGrid explores that question in a 3D orbital simulation backed by a local Ethereum test network. Operators register assets, post collateral and respond to conjunction alerts. The contract records the response so the outcome can be inspected afterward.

## Follow a simulated conjunction

<img src="workflow.gif" width="920" alt="KesslerGrid workflow: Track, then Flag, then Respond, then Settle." />

| Stage | What to look for |
| --- | --- |
| Track | The 3D view places simulated objects on orbital paths. A conjunction is a predicted close approach between two objects. |
| Flag | A proximity or collision-risk threshold marks a pair for review. The project report describes a distance threshold of 50 km. |
| Respond | The operator can submit an avoidance action in the simulation. Registration requires a minimum collateral bond of 0.5 test ETH per asset. |
| Settle | The contract records the action. The penalty path can move forfeited collateral into the treasury. |

## Explore the implementation

- [Orbital interface](src/) combines React, Three.js and orbital calculations.
- [Backend](backend/) handles the service side of the simulation. [Smart contracts](contracts/) define registration, collateral and settlement.
- [Simulation scenarios](tests-and-sim/simulations/) and the [technical report](KesslerGrid_BCT_Report.md) explain the assumptions behind the demonstration.

## Start the interface

From the repository root, run `npm install` and `npm run dev`. To start the backend separately, install its dependencies with `npm --prefix backend install` and run `npm run start:backend`. Contract interactions also require a configured local chain and deployed contracts. The orbital events and funds described here belong to the simulation.

[Related project documentation](https://github.com/Zameer17/KesslerGrid)
