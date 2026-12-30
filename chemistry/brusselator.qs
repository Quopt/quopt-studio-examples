{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "brusselator",
 "title": "Oscillating reaction: the Brusselator",
 "version": 1,
 "field": "chemistry",
 "description": "Some reactions do not settle but oscillate, as the Belousov–Zhabotinsky reaction does in the lab. The Brusselator is the simplest model of such a chemical clock.",
 "assistant": {
  "main_variable": "x"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Prigogine, I., & Lefever, R. (1968). Symmetry breaking instabilities in dissipative systems II. Journal of Chemical Physics, 48(4), 1695–1700",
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
      "x",
      "stock",
      "1",
      "x_change",
      "",
      "",
      "Reaction",
      "mol/L",
      "Concentration of X"
     ],
     [
      "y",
      "stock",
      "1",
      "y_change",
      "",
      "",
      "Reaction",
      "mol/L",
      "Concentration of Y"
     ],
     [
      "x_change",
      "flow",
      "a - (b + 1) * x + x ^ 2 * y",
      "",
      "",
      "",
      "Reaction",
      "mol/(L·s)",
      "Net production of X"
     ],
     [
      "y_change",
      "flow",
      "b * x - x ^ 2 * y",
      "",
      "",
      "",
      "Reaction",
      "mol/(L·s)",
      "Net production of Y"
     ],
     [
      "threshold",
      "aux",
      "1 + a ^ 2",
      "",
      "",
      "",
      "Reaction",
      "",
      "B above this oscillates"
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
      "a",
      1,
      "Concentration of A, held constant"
     ],
     [
      "b",
      3,
      "Concentration of B, held constant"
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
 "variants": {
  "stable": {
   "of": "constants",
   "title": "B below the threshold",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "b"
     },
     "column": "value",
     "value": 1.5,
     "was": 3
    }
   ]
  },
  "strong": {
   "of": "constants",
   "title": "B far above the threshold",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "b"
     },
     "column": "value",
     "value": 4.5,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "stable": {
   "title": "B below the threshold",
   "variants": [
    "stable"
   ]
  },
  "strong": {
   "title": "B far above the threshold",
   "variants": [
    "strong"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "brusselator",
  "title": "Oscillating reaction: the Brusselator",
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
     "stop": 50,
     "dt": 0.005,
     "save_every": 50
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "X and Y over time",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "x",
      "y"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Prigogine and Lefever (1968) proposed four steps: A → X, B + X → Y + D, 2X + Y → 3X, X → E. With A and B held constant this gives dX/dt = A − (B + 1)·X + X²·Y and dY/dt = B·X − X²·Y. The step 2X + Y → 3X is autocatalytic: X speeds up its own production.\n\nThe fixed point X = A, Y = B/A is stable when B < 1 + A². Above that threshold it loses stability (a Hopf bifurcation) and the concentrations cycle on a limit cycle, whatever the start. Far from equilibrium, chemistry can keep time: the basis of Prigogine's work on dissipative structures (Nobel Prize 1977).\n\nReferences: Prigogine, I., & Lefever, R. (1968). Symmetry breaking instabilities in dissipative systems II. Journal of Chemical Physics, 48(4), 1695–1700; Strogatz, S. H. (2015). Nonlinear Dynamics and Chaos (2nd ed.), ch. 8 (Hopf bifurcations, exercise on the Brusselator). Westview Press; Zhabotinsky, A. M. (1964). Periodic processes of malonic acid oxidation in a liquid phase. Biofizika, 9, 306–311\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Prigogine and Lefever (1968) proposed four steps: A → X, B + X → Y + D, 2X + Y → 3X, X → E. With A and B held constant this gives dX/dt = A − (B + 1)·X + X²·Y and dY/dt = B·X − X²·Y. The step 2X + Y → 3X is autocatalytic: X speeds up its own production.\n\nThe fixed point X = A, Y = B/A is stable when B < 1 + A². Above that threshold it loses stability (a Hopf bifurcation) and the concentrations cycle on a limit cycle, whatever the start. Far from equilibrium, chemistry can keep time: the basis of Prigogine's work on dissipative structures (Nobel Prize 1977).",
  "references": [
   "Prigogine, I., & Lefever, R. (1968). Symmetry breaking instabilities in dissipative systems II. Journal of Chemical Physics, 48(4), 1695–1700",
   "Strogatz, S. H. (2015). Nonlinear Dynamics and Chaos (2nd ed.), ch. 8 (Hopf bifurcations, exercise on the Brusselator). Westview Press",
   "Zhabotinsky, A. M. (1964). Periodic processes of malonic acid oxidation in a liquid phase. Biofizika, 9, 306–311"
  ],
  "exercises": [
   "With B = 1.5, where do X and Y settle? Compare with X = A, Y = B/A.",
   "Measure the period of the oscillation at B = 3 and at B = 4.5.",
   "Change the starting values of X and Y: does the cycle end up the same?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Oscillating reaction: the Brusselator: a short tour",
   "steps": [
    {
     "title": "Oscillating reaction: the Brusselator",
     "text": "Some reactions do not settle but oscillate, as the Belousov–Zhabotinsky reaction does in the lab. The Brusselator is the simplest model of such a chemical clock.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Prigogine and Lefever (1968) proposed four steps: A → X, B + X → Y + D, 2X + Y → 3X, X → E. With A and B held constant this gives dX/dt = A − (B + 1)·X + X²·Y and dY/dt = B·X − X²·Y. The step 2X + Y → 3X is autocatalytic: X speeds up its own production.",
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
     "ask": "Why does Concentration of X [mol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "x"
     },
     "needs_run": true
    },
    {
     "title": "Compare the scenarios",
     "text": "Running the model runs the base and every scenario. Compare them with the base.",
     "action": "ask",
     "ask": "Compare the scenarios with the base",
     "object": {
      "type": "scenarios"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. With B = 1.5, where do X and Y settle? Compare with X = A, Y = B/A.\n2. Measure the period of the oscillation at B = 3 and at B = 4.5.\n3. Change the starting values of X and Y: does the cycle end up the same?"
    }
   ]
  }
 }
}
