{
  "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
  "qs_model": "1.0",
  "id": "rabbits-foxes-sd",
  "title": "Rabbits and foxes",
  "version": 1,
  "data": {
    "equations": {
      "title": "Equations",
      "description": "One row per variable of the stock-and-flow model (ADR-0024).",
      "licence": "LicenseRef-Facts",
      "attribution": "Lotka (1925); Volterra (1926)",
      "embedded": {
        "columns": [
          "name",
          "kind",
          "equation",
          "inflows",
          "outflows",
          "table",
          "group",
          "units",
          "doc"
        ],
        "rows": [
          [
            "rabbits",
            "stock",
            "initial_rabbits",
            "rabbit_births",
            "rabbits_eaten",
            "",
            "Rabbits",
            "animals",
            "Rabbits in the field"
          ],
          [
            "foxes",
            "stock",
            "initial_foxes",
            "fox_births",
            "fox_deaths",
            "",
            "Foxes",
            "animals",
            "Foxes around the field"
          ],
          [
            "rabbit_births",
            "flow",
            "rabbit_birth_rate * rabbits",
            "",
            "",
            "",
            "Rabbits",
            "animals/year",
            "New rabbits per year"
          ],
          [
            "rabbits_eaten",
            "flow",
            "predation_rate * rabbits * foxes",
            "",
            "",
            "",
            "Rabbits",
            "animals/year",
            "Rabbits caught by foxes per year"
          ],
          [
            "fox_births",
            "flow",
            "fox_growth_per_rabbit * rabbits * foxes",
            "",
            "",
            "",
            "Foxes",
            "animals/year",
            "New foxes per year, more when food is plenty"
          ],
          [
            "fox_deaths",
            "flow",
            "fox_death_rate * foxes",
            "",
            "",
            "",
            "Foxes",
            "animals/year",
            "Foxes that die per year"
          ]
        ]
      }
    },
    "constants": {
      "title": "Constants",
      "licence": "CC0-1.0",
      "attribution": "Quopt Studio example (made-up numbers)",
      "embedded": {
        "columns": [
          "name",
          "value",
          "doc"
        ],
        "rows": [
          [
            "initial_rabbits",
            30,
            "Rabbits at the start"
          ],
          [
            "initial_foxes",
            10,
            "Foxes at the start"
          ],
          [
            "rabbit_birth_rate",
            1,
            "Rabbit births per rabbit per year"
          ],
          [
            "predation_rate",
            0.1,
            "Share of rabbits a single fox catches per year"
          ],
          [
            "fox_growth_per_rabbit",
            0.075,
            "Fox births per fox per rabbit per year"
          ],
          [
            "fox_death_rate",
            1.5,
            "Fox deaths per fox per year"
          ]
        ]
      }
    },
    "tables": {
      "title": "Graphical functions",
      "licence": "CC0-1.0",
      "attribution": "Quopt Studio example (made-up numbers)",
      "embedded": {
        "columns": [
          "table",
          "x",
          "y"
        ],
        "rows": []
      }
    }
  },
  "variants": {},
  "scenarios": {},
  "pipeline": {
    "schema_version": "1.0",
    "id": "rabbits",
    "title": "Rabbits and foxes",
    "steps": [
      {
        "id": "eq",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "equations"
        }
      },
      {
        "id": "k",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "constants"
        }
      },
      {
        "id": "lk",
        "module": "io.embedded_source",
        "version": "1.0.0",
        "params": {
          "data": "tables"
        }
      },
      {
        "id": "sim",
        "module": "sim.system_dynamics",
        "version": "1.1.0",
        "inputs": {
          "equations": "eq.data",
          "constants": "k.data",
          "tables": "lk.data"
        },
        "params": {
          "start": 0,
          "stop": 30,
          "dt": 0.001,
          "save_every": 50
        }
      },
      {
        "id": "chart",
        "module": "viz.chart",
        "version": "1.0.0",
        "inputs": {
          "data": "sim.data",
          "labels": "sim.structure"
        },
        "params": {
          "x": "time",
          "primary": [
            "rabbits",
            "foxes"
          ],
          "title": "Rabbits and foxes"
        }
      }
    ]
  },
  "analyses": [],
  "provenance": {
    "notes": "Predator and prey (Lotka 1925, Volterra 1926; STEP_CATALOGUE §9.1). Rabbits grow on their own and are eaten by foxes; foxes starve without rabbits. The two populations cycle. Written for Quopt Studio; numbers are illustrative."
  }
}
