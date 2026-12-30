{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "multiplier-accelerator",
 "title": "Multiplier and accelerator: Samuelson's business cycle",
 "version": 1,
 "field": "economics",
 "description": "Government spending rises once. Consumers spend part of every extra euro (the multiplier) and firms invest when consumption grows (the accelerator). Together they make the economy overshoot and swing.",
 "assistant": {
  "main_variable": "output"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Samuelson, P. A. (1939). Interactions between the multiplier analysis and the principle of acceleration. Review of Economics and Statistics, 21(2), 75–78",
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
      "last_output",
      "stock",
      "government / (1 - c)",
      "update_output",
      "",
      "",
      "Lags",
      "€ bn",
      "Output last year"
     ],
     [
      "last_consumption",
      "stock",
      "c * government / (1 - c)",
      "update_consumption",
      "",
      "",
      "Lags",
      "€ bn",
      "Consumption last year"
     ],
     [
      "government_spending",
      "aux",
      "IF TIME >= 5 THEN government + extra ELSE government",
      "",
      "",
      "",
      "Demand",
      "€ bn",
      "Government spending, raised from year 5"
     ],
     [
      "consumption",
      "aux",
      "c * last_output",
      "",
      "",
      "",
      "Demand",
      "€ bn",
      "Consumption: c times last year's output"
     ],
     [
      "investment",
      "aux",
      "v * (consumption - last_consumption)",
      "",
      "",
      "",
      "Demand",
      "€ bn",
      "Investment: v times the growth of consumption"
     ],
     [
      "output",
      "aux",
      "consumption + investment + government_spending",
      "",
      "",
      "",
      "Demand",
      "€ bn",
      "Output Y = C + I + G"
     ],
     [
      "update_output",
      "flow",
      "(output - last_output) / DT",
      "",
      "",
      "",
      "Lags",
      "€ bn/year",
      "Next year, this year's output is last year's"
     ],
     [
      "update_consumption",
      "flow",
      "(consumption - last_consumption) / DT",
      "",
      "",
      "",
      "Lags",
      "€ bn/year",
      "Next year, this year's consumption is last year's"
     ],
     [
      "new_equilibrium",
      "aux",
      "(government + extra) / (1 - c)",
      "",
      "",
      "",
      "Theory",
      "€ bn",
      "Output after the swings: G/(1 − c)"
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
      "c",
      0.8,
      "Marginal propensity to consume"
     ],
     [
      "v",
      0.9,
      "Accelerator: investment per € of consumption growth"
     ],
     [
      "government",
      20,
      "Government spending at the start (€ bn)"
     ],
     [
      "extra",
      5,
      "Extra spending from year 5 (€ bn)"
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
  "explosive": {
   "of": "constants",
   "title": "Strong accelerator (c·v > 1)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "v"
     },
     "column": "value",
     "value": 1.3,
     "was": 0.9
    }
   ]
  },
  "no_accelerator": {
   "of": "constants",
   "title": "Multiplier only",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "v"
     },
     "column": "value",
     "value": 0,
     "was": 0.9
    }
   ]
  }
 },
 "scenarios": {
  "explosive": {
   "title": "Strong accelerator (c·v > 1)",
   "variants": [
    "explosive"
   ]
  },
  "no_accelerator": {
   "title": "Multiplier only",
   "variants": [
    "no_accelerator"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "multiplier-accelerator",
  "title": "Multiplier and accelerator: Samuelson's business cycle",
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
     "stop": 40,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Output after a rise in spending",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "output",
      "new_equilibrium",
      "investment"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Samuelson (1939) combined Keynes's multiplier with the accelerator in yearly steps: consumption C_t = c·Y_{t−1}, investment I_t = v·(C_t − C_{t−1}), output Y_t = C_t + I_t + G. In equilibrium Y = G/(1 − c): with c = 0.8 every euro of spending gives five euros of output.\n\nOn the way the accelerator makes output overshoot. Whether the swings die out depends on c and v: with c·v < 1 they dampen, with c·v > 1 they grow. It was the first model to show that a business cycle can come from the economy's own structure. The model runs in whole years (dt = 1).\n\nReferences: Samuelson, P. A. (1939). Interactions between the multiplier analysis and the principle of acceleration. Review of Economics and Statistics, 21(2), 75–78; Keynes, J. M. (1936). The General Theory of Employment, Interest and Money. Macmillan; Gandolfo, G. (2009). Economic Dynamics (4th ed.), ch. 6. Springer\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Samuelson (1939) combined Keynes's multiplier with the accelerator in yearly steps: consumption C_t = c·Y_{t−1}, investment I_t = v·(C_t − C_{t−1}), output Y_t = C_t + I_t + G. In equilibrium Y = G/(1 − c): with c = 0.8 every euro of spending gives five euros of output.\n\nOn the way the accelerator makes output overshoot. Whether the swings die out depends on c and v: with c·v < 1 they dampen, with c·v > 1 they grow. It was the first model to show that a business cycle can come from the economy's own structure. The model runs in whole years (dt = 1).",
  "references": [
   "Samuelson, P. A. (1939). Interactions between the multiplier analysis and the principle of acceleration. Review of Economics and Statistics, 21(2), 75–78",
   "Keynes, J. M. (1936). The General Theory of Employment, Interest and Money. Macmillan",
   "Gandolfo, G. (2009). Economic Dynamics (4th ed.), ch. 6. Springer"
  ],
  "exercises": [
   "Where does output settle? Compare with (G + extra)/(1 − c).",
   "With the multiplier only, does output overshoot?",
   "Find the accelerator v at which the swings neither grow nor shrink (c·v = 1)."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Multiplier and accelerator: Samuelson's business cycle: a short tour",
   "steps": [
    {
     "title": "Multiplier and accelerator: Samuelson's business cycle",
     "text": "Government spending rises once. Consumers spend part of every extra euro (the multiplier) and firms invest when consumption grows (the accelerator). Together they make the economy overshoot and swing.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Samuelson (1939) combined Keynes's multiplier with the accelerator in yearly steps: consumption C_t = c·Y_{t−1}, investment I_t = v·(C_t − C_{t−1}), output Y_t = C_t + I_t + G. In equilibrium Y = G/(1 − c): with c = 0.8 every euro of spending gives five euros of output.",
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
     "ask": "Why does Output Y = C + I + G [€ bn] change like this?",
     "object": {
      "type": "chart",
      "variable": "output"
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
     "text": "Try these:\n\n1. Where does output settle? Compare with (G + extra)/(1 − c).\n2. With the multiplier only, does output overshoot?\n3. Find the accelerator v at which the swings neither grow nor shrink (c·v = 1)."
    }
   ]
  }
 }
}
