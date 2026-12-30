{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "consecutive-reactions",
 "title": "Consecutive reactions: when to stop the reactor",
 "version": 1,
 "field": "chemistry",
 "description": "A reacts to the wanted product B, which reacts further to the unwanted C. The amount of B rises, peaks and falls. The model shows the intermediate and the best moment to stop.",
 "assistant": {
  "main_variable": "a"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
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
      "a",
      "stock",
      "a0",
      "",
      "step1",
      "",
      "Reactor",
      "mol/L",
      "[A], the raw material"
     ],
     [
      "b",
      "stock",
      "0",
      "step1",
      "step2",
      "",
      "Reactor",
      "mol/L",
      "[B], the wanted product"
     ],
     [
      "c",
      "stock",
      "0",
      "step2",
      "",
      "",
      "Reactor",
      "mol/L",
      "[C], the unwanted by-product"
     ],
     [
      "step1",
      "flow",
      "k1 * a",
      "",
      "",
      "",
      "Reactor",
      "mol/(L·min)",
      "A → B"
     ],
     [
      "step2",
      "flow",
      "k2 * b",
      "",
      "",
      "",
      "Reactor",
      "mol/(L·min)",
      "B → C"
     ],
     [
      "yield_b",
      "aux",
      "b / a0",
      "",
      "",
      "",
      "Reactor",
      "",
      "Share of A turned into B"
     ],
     [
      "t_max",
      "aux",
      "LN(k1 / k2) / (k1 - k2)",
      "",
      "",
      "",
      "Reactor",
      "min",
      "Time of the highest [B] by the formula"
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
      "a0",
      1.0,
      "Starting concentration of A (mol/L)"
     ],
     [
      "k1",
      0.2,
      "Rate constant of A → B (1/min)"
     ],
     [
      "k2",
      0.05,
      "Rate constant of B → C (1/min)"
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
  "fast_second": {
   "of": "constants",
   "title": "B reacts on fast",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "k2"
     },
     "column": "value",
     "value": 0.4,
     "was": 0.05
    }
   ]
  },
  "hotter": {
   "of": "constants",
   "title": "Hotter: both steps twice as fast",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "k1"
     },
     "column": "value",
     "value": 0.4,
     "was": 0.2
    },
    {
     "match": {
      "name": "k2"
     },
     "column": "value",
     "value": 0.1,
     "was": 0.05
    }
   ]
  }
 },
 "scenarios": {
  "fast_second": {
   "title": "B reacts on fast",
   "variants": [
    "fast_second"
   ]
  },
  "hotter": {
   "title": "Hotter: both steps twice as fast",
   "variants": [
    "hotter"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "consecutive-reactions",
  "title": "Consecutive reactions: when to stop the reactor",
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
     "stop": 80,
     "dt": 0.05,
     "save_every": 8
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Raw material, product and by-product",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a",
      "b",
      "c",
      "yield_b"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "For A → B → C with first-order steps k₁ and k₂, [A] falls exponentially, [B] rises while it is made faster than it reacts away, and peaks at t_max = ln(k₁/k₂)/(k₁ − k₂). The highest yield of B depends only on the ratio k₂/k₁. Process engineers stop a batch reactor at t_max, or change the temperature to shift the ratio.\n\nWhen k₂ ≫ k₁ the intermediate hardly builds up and its concentration follows the steady-state approximation d[B]/dt ≈ 0, a tool used throughout kinetics.\n\nReferences: Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press; Levenspiel, O. (1999). Chemical Reaction Engineering (3rd ed.), ch. 8 (reactions in series). Wiley; Fogler, H. S. (2016). Elements of Chemical Reaction Engineering (5th ed.), ch. 8. Prentice Hall\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "For A → B → C with first-order steps k₁ and k₂, [A] falls exponentially, [B] rises while it is made faster than it reacts away, and peaks at t_max = ln(k₁/k₂)/(k₁ − k₂). The highest yield of B depends only on the ratio k₂/k₁. Process engineers stop a batch reactor at t_max, or change the temperature to shift the ratio.\n\nWhen k₂ ≫ k₁ the intermediate hardly builds up and its concentration follows the steady-state approximation d[B]/dt ≈ 0, a tool used throughout kinetics.",
  "references": [
   "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
   "Levenspiel, O. (1999). Chemical Reaction Engineering (3rd ed.), ch. 8 (reactions in series). Wiley",
   "Fogler, H. S. (2016). Elements of Chemical Reaction Engineering (5th ed.), ch. 8. Prentice Hall"
  ],
  "exercises": [
   "When does B peak? Compare with t_max.",
   "Does heating (both steps twice as fast) change the highest yield, or only when it is reached?",
   "In the scenario where B reacts on fast, how high does B get?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Consecutive reactions: when to stop the reactor: a short tour",
   "steps": [
    {
     "title": "Consecutive reactions: when to stop the reactor",
     "text": "A reacts to the wanted product B, which reacts further to the unwanted C. The amount of B rises, peaks and falls. The model shows the intermediate and the best moment to stop.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "For A → B → C with first-order steps k₁ and k₂, [A] falls exponentially, [B] rises while it is made faster than it reacts away, and peaks at t_max = ln(k₁/k₂)/(k₁ − k₂). The highest yield of B depends only on the ratio k₂/k₁. Process engineers stop a batch reactor at t_max, or change the temperature to shift the ratio.",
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
     "ask": "Why does [A], the raw material [mol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "a"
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
     "text": "Try these:\n\n1. When does B peak? Compare with t_max.\n2. Does heating (both steps twice as fast) change the highest yield, or only when it is reached?\n3. In the scenario where B reacts on fast, how high does B get?"
    }
   ]
  }
 }
}
