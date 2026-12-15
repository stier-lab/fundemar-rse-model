# Coral restoration simulator

The browser app shows how coral abundance and cover change over time. The diagram follows corals from the lab to the nursery and reef.

Run these commands from `coral-app/` and open the local address Vite prints.

```sh
npm ci
npm run dev
```

Run `npm test` for the simulation, matrix and interface tests. Run `npm run build` to compile the app into `dist/` and `npm run preview` to view that build.

The browser uses [TypeScript simulation code](src/lib/model/simulation.ts) and [local defaults](src/lib/constants.ts). For the paper analyses, use the [R scenario notebook](../rse_new_scenario_analyses.rmd) and its [demographic inputs](../docs/PARAMETER_PROVENANCE.md).
