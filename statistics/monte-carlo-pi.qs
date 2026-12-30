{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "monte-carlo-pi",
 "title": "Estimating π by throwing darts",
 "version": 1,
 "field": "statistics",
 "description": "Throw random darts at a square with a quarter circle inside. The share that lands inside the circle is π/4, so four times that share estimates π. The more darts, the closer the estimate, but slowly.",
 "assistant": {
  "main_variable": "estimate"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Metropolis, N., & Ulam, S. (1949). The Monte Carlo method. Journal of the American Statistical Association, 44(247), 335–341",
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
      "estimate",
      "aux",
      "IF x * x + y * y <= 1 THEN 4 ELSE 0",
      "",
      "",
      "",
      "Dart",
      "",
      "4 if the dart lands inside the quarter circle, else 0: the mean estimates π"
     ],
     [
      "distance",
      "aux",
      "SQRT(x * x + y * y)",
      "",
      "",
      "",
      "Dart",
      "",
      "Distance of the dart from the corner"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "x",
      0.5,
      "Horizontal position of the dart (drawn uniformly from 0 to 1)"
     ],
     [
      "y",
      0.5,
      "Vertical position (drawn uniformly from 0 to 1)"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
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
  "id": "monte-carlo-pi",
  "title": "Estimating π by throwing darts",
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
     "stop": 1,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Estimating π by throwing darts",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "estimate",
      "distance"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "2000 random trials",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "x",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      },
      {
       "name": "y",
       "distribution": "uniform",
       "min": 0,
       "max": 1
      }
     ],
     "runs": 2000,
     "sampling": "random",
     "seed": 7,
     "outputs": [
      "estimate",
      "distance"
     ],
     "confidence": 0.95
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The quarter circle of radius 1 has area π/4; the unit square has area 1. A random point (x, y) falls inside the circle when x² + y² ≤ 1, with chance π/4. So 4 × (share inside) is an unbiased estimate of π.\n\nThis is the Monte Carlo method in its simplest form, named by Ulam, von Neumann and Metropolis at Los Alamos in the 1940s. Its error shrinks as 1/√n: a hundred times more darts gives one more correct digit. Buffon's needle (1777) was an earlier experiment of the same kind.\n\nReferences: Metropolis, N., & Ulam, S. (1949). The Monte Carlo method. Journal of the American Statistical Association, 44(247), 335–341; Kroese, D. P., Taimre, T., & Botev, Z. I. (2011). Handbook of Monte Carlo Methods, ch. 1. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The quarter circle of radius 1 has area π/4; the unit square has area 1. A random point (x, y) falls inside the circle when x² + y² ≤ 1, with chance π/4. So 4 × (share inside) is an unbiased estimate of π.\n\nThis is the Monte Carlo method in its simplest form, named by Ulam, von Neumann and Metropolis at Los Alamos in the 1940s. Its error shrinks as 1/√n: a hundred times more darts gives one more correct digit. Buffon's needle (1777) was an earlier experiment of the same kind.",
  "references": [
   "Metropolis, N., & Ulam, S. (1949). The Monte Carlo method. Journal of the American Statistical Association, 44(247), 335–341",
   "Kroese, D. P., Taimre, T., & Botev, Z. I. (2011). Handbook of Monte Carlo Methods, ch. 1. Wiley"
  ],
  "exercises": [
   "How close is the mean of 'estimate' to 3.14159? Does π fall inside the confidence interval?",
   "The standard error is about 1.64/√n. How many darts do you need for two correct decimals?",
   "Change the seed. How much does the estimate move?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Estimating π by throwing darts: a short tour",
   "steps": [
    {
     "title": "Estimating π by throwing darts",
     "text": "Throw random darts at a square with a quarter circle inside. The share that lands inside the circle is π/4, so four times that share estimates π. The more darts, the closer the estimate, but slowly.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The quarter circle of radius 1 has area π/4; the unit square has area 1. A random point (x, y) falls inside the circle when x² + y² ≤ 1, with chance π/4. So 4 × (share inside) is an unbiased estimate of π.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "Read the result",
     "text": "The app traces why the main variable moves as it does, back through the equations; it does not guess.",
     "action": "ask",
     "ask": "Why does 4 if the dart lands inside the quarter circle, else 0: the mean estimates π change like this?",
     "object": {
      "type": "chart",
      "variable": "estimate"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How close is the mean of 'estimate' to 3.14159? Does π fall inside the confidence interval?\n2. The standard error is about 1.64/√n. How many darts do you need for two correct decimals?\n3. Change the seed. How much does the estimate move?"
    }
   ]
  }
 }
}
