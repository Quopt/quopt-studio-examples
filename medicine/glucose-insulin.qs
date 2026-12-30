{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "glucose-insulin",
 "title": "Glucose and insulin: the minimal model",
 "version": 1,
 "field": "medicine",
 "description": "After a glucose injection the blood sugar falls back as insulin acts. A person with insulin resistance clears it more slowly. The model is Bergman's minimal model, used to measure insulin sensitivity.",
 "assistant": {
  "main_variable": "glucose"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Bergman, R. N., Ider, Y. Z., Bowden, C. R., & Cobelli, C. (1979). Quantitative estimation of insulin sensitivity. American Journal of Physiology, 236(6), E667–E677",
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
      "glucose",
      "stock",
      "280",
      "glucose_change",
      "",
      "",
      "Glucose",
      "mg/dL",
      "Plasma glucose"
     ],
     [
      "insulin_action",
      "stock",
      "0",
      "action_change",
      "",
      "",
      "Insulin",
      "1/min",
      "Insulin action X (remote compartment)"
     ],
     [
      "insulin",
      "stock",
      "100",
      "insulin_change",
      "",
      "",
      "Insulin",
      "µU/mL",
      "Plasma insulin"
     ],
     [
      "glucose_change",
      "flow",
      "-(p1 + insulin_action) * glucose + p1 * basal_glucose",
      "",
      "",
      "",
      "Glucose",
      "mg/dL/min",
      "Clearing by glucose itself and by insulin action"
     ],
     [
      "action_change",
      "flow",
      "-p2 * insulin_action + p3 * (insulin - basal_insulin)",
      "",
      "",
      "",
      "Insulin",
      "1/min²",
      "Insulin action follows plasma insulin"
     ],
     [
      "insulin_change",
      "flow",
      "-insulin_decay * (insulin - basal_insulin) + secretion * MAX(glucose - 120, 0)",
      "",
      "",
      "",
      "Insulin",
      "µU/mL/min",
      "Insulin decays and is secreted when glucose is high"
     ],
     [
      "insulin_sensitivity",
      "aux",
      "p3 / p2",
      "",
      "",
      "",
      "Insulin",
      "per µU/mL per min",
      "S_I = p₃/p₂"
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
      "p1",
      0.03,
      "Glucose effectiveness (1/min)"
     ],
     [
      "p2",
      0.02,
      "Decay of insulin action (1/min)"
     ],
     [
      "p3",
      1e-05,
      "Insulin action gain (1/min² per µU/mL)"
     ],
     [
      "basal_glucose",
      90,
      "Basal glucose (mg/dL)"
     ],
     [
      "basal_insulin",
      7,
      "Basal insulin (µU/mL)"
     ],
     [
      "insulin_decay",
      0.3,
      "Decay of plasma insulin (1/min)"
     ],
     [
      "secretion",
      0.1,
      "Insulin secretion per mg/dL above 120"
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
  "resistant": {
   "of": "constants",
   "title": "Insulin resistance (S_I a quarter)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "p3"
     },
     "column": "value",
     "value": 2.5e-06,
     "was": 1e-05
    }
   ]
  },
  "weak_secretion": {
   "of": "constants",
   "title": "Weak insulin secretion",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "secretion"
     },
     "column": "value",
     "value": 0.02,
     "was": 0.1
    }
   ]
  }
 },
 "scenarios": {
  "resistant": {
   "title": "Insulin resistance (S_I a quarter)",
   "variants": [
    "resistant"
   ]
  },
  "weak_secretion": {
   "title": "Weak insulin secretion",
   "variants": [
    "weak_secretion"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "glucose-insulin",
  "title": "Glucose and insulin: the minimal model",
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
     "stop": 180,
     "dt": 0.05,
     "save_every": 18
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Glucose tolerance test",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "glucose",
      "insulin",
      "insulin_action"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Bergman, Cobelli and colleagues (1979) described the intravenous glucose tolerance test with two equations: dG/dt = −(p₁ + X)·G + p₁·G_b, and dX/dt = −p₂·X + p₃·(I − I_b). G is glucose, X the insulin action in a remote compartment, I the plasma insulin and G_b, I_b the basal levels.\n\np₁ is glucose effectiveness: glucose clearing itself. The insulin sensitivity S_I = p₃/p₂ says how much insulin speeds that up. Type 2 diabetes starts with a low S_I. Here plasma insulin follows a simple rise and decay after the injection.\n\nReferences: Bergman, R. N., Ider, Y. Z., Bowden, C. R., & Cobelli, C. (1979). Quantitative estimation of insulin sensitivity. American Journal of Physiology, 236(6), E667–E677; Bergman, R. N. (2005). Minimal model: perspective from 2005. Hormone Research, 64(suppl. 3), 8–15; Keener, J., & Sneyd, J. (2009). Mathematical Physiology II (2nd ed.), ch. 16. Springer\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Bergman, Cobelli and colleagues (1979) described the intravenous glucose tolerance test with two equations: dG/dt = −(p₁ + X)·G + p₁·G_b, and dX/dt = −p₂·X + p₃·(I − I_b). G is glucose, X the insulin action in a remote compartment, I the plasma insulin and G_b, I_b the basal levels.\n\np₁ is glucose effectiveness: glucose clearing itself. The insulin sensitivity S_I = p₃/p₂ says how much insulin speeds that up. Type 2 diabetes starts with a low S_I. Here plasma insulin follows a simple rise and decay after the injection.",
  "references": [
   "Bergman, R. N., Ider, Y. Z., Bowden, C. R., & Cobelli, C. (1979). Quantitative estimation of insulin sensitivity. American Journal of Physiology, 236(6), E667–E677",
   "Bergman, R. N. (2005). Minimal model: perspective from 2005. Hormone Research, 64(suppl. 3), 8–15",
   "Keener, J., & Sneyd, J. (2009). Mathematical Physiology II (2nd ed.), ch. 16. Springer"
  ],
  "exercises": [
   "How long until the glucose is back below 120 mg/dL?",
   "With insulin resistance, how much longer does it take?",
   "Compare the two scenarios: is low secretion or low sensitivity worse for the glucose curve?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Glucose and insulin: the minimal model: a short tour",
   "steps": [
    {
     "title": "Glucose and insulin: the minimal model",
     "text": "After a glucose injection the blood sugar falls back as insulin acts. A person with insulin resistance clears it more slowly. The model is Bergman's minimal model, used to measure insulin sensitivity.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Bergman, Cobelli and colleagues (1979) described the intravenous glucose tolerance test with two equations: dG/dt = −(p₁ + X)·G + p₁·G_b, and dX/dt = −p₂·X + p₃·(I − I_b). G is glucose, X the insulin action in a remote compartment, I the plasma insulin and G_b, I_b the basal levels.",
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
     "ask": "Why does Plasma glucose [mg/dL] change like this?",
     "object": {
      "type": "chart",
      "variable": "glucose"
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
     "text": "Try these:\n\n1. How long until the glucose is back below 120 mg/dL?\n2. With insulin resistance, how much longer does it take?\n3. Compare the two scenarios: is low secretion or low sensitivity worse for the glucose curve?"
    }
   ]
  }
 }
}
