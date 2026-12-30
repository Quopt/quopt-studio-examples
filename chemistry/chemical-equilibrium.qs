{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "chemical-equilibrium",
 "title": "Chemical equilibrium and Le Chatelier",
 "version": 1,
 "field": "chemistry",
 "description": "A reaction A ⇌ B runs both ways until the forward and backward rates are equal. Halfway, extra A is added and the equilibrium shifts back. The model shows dynamic equilibrium and Le Chatelier's principle.",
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
      "addition",
      "forward",
      "",
      "Reaction",
      "mol/L",
      "[A]"
     ],
     [
      "b",
      "stock",
      "0",
      "forward",
      "",
      "",
      "Reaction",
      "mol/L",
      "[B]"
     ],
     [
      "forward",
      "flow",
      "kf * a - kb * b",
      "",
      "",
      "",
      "Reaction",
      "mol/(L·min)",
      "Net reaction: forward minus backward"
     ],
     [
      "addition",
      "flow",
      "IF TIME >= add_time AND TIME < add_time + 1 THEN extra_a ELSE 0",
      "",
      "",
      "",
      "Reaction",
      "mol/(L·min)",
      "Extra A poured in during one minute"
     ],
     [
      "ratio",
      "aux",
      "b / MAX(a, 0.000001)",
      "",
      "",
      "",
      "Reaction",
      "",
      "[B]/[A]: tends to K"
     ],
     [
      "k_equilibrium",
      "aux",
      "kf / kb",
      "",
      "",
      "",
      "Reaction",
      "",
      "Equilibrium constant K = k_f/k_b"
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
      "Starting [A] (mol/L)"
     ],
     [
      "kf",
      0.3,
      "Forward rate constant (1/min)"
     ],
     [
      "kb",
      0.1,
      "Backward rate constant (1/min)"
     ],
     [
      "add_time",
      30,
      "Minute at which A is added"
     ],
     [
      "extra_a",
      0.5,
      "A added (mol/L)"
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
  "catalyst": {
   "of": "constants",
   "title": "With a catalyst (both ways 3 times faster)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "kf"
     },
     "column": "value",
     "value": 0.9,
     "was": 0.3
    },
    {
     "match": {
      "name": "kb"
     },
     "column": "value",
     "value": 0.3,
     "was": 0.1
    }
   ]
  }
 },
 "scenarios": {
  "catalyst": {
   "title": "With a catalyst (both ways 3 times faster)",
   "variants": [
    "catalyst"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "chemical-equilibrium",
  "title": "Chemical equilibrium and Le Chatelier",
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
     "stop": 60,
     "dt": 0.05,
     "save_every": 6
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Equilibrium, disturbed at minute 30",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "a",
      "b",
      "ratio"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In A ⇌ B the forward rate k_f·[A] and the backward rate k_b·[B] meet at equilibrium, where [B]/[A] = K = k_f/k_b (Guldberg and Waage's law of mass action). Equilibrium is dynamic: both reactions go on at the same speed.\n\nLe Chatelier (1884): a system at equilibrium that is disturbed shifts to undo part of the disturbance. Adding A makes the forward reaction faster until the ratio is K again; part, not all, of the added A turns into B.\n\nReferences: Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press; Guldberg, C. M., & Waage, P. (1864). Studier over Affiniteten. Forhandlinger i Videnskabs-Selskabet i Christiania; Le Chatelier, H. L. (1884). Sur un énoncé général des lois des équilibres chimiques. Comptes Rendus, 99, 786–789\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "In A ⇌ B the forward rate k_f·[A] and the backward rate k_b·[B] meet at equilibrium, where [B]/[A] = K = k_f/k_b (Guldberg and Waage's law of mass action). Equilibrium is dynamic: both reactions go on at the same speed.\n\nLe Chatelier (1884): a system at equilibrium that is disturbed shifts to undo part of the disturbance. Adding A makes the forward reaction faster until the ratio is K again; part, not all, of the added A turns into B.",
  "references": [
   "Atkins, P., de Paula, J., & Keeler, J. (2018). Physical Chemistry (11th ed.), ch. 17 (chemical kinetics). Oxford University Press",
   "Guldberg, C. M., & Waage, P. (1864). Studier over Affiniteten. Forhandlinger i Videnskabs-Selskabet i Christiania",
   "Le Chatelier, H. L. (1884). Sur un énoncé général des lois des équilibres chimiques. Comptes Rendus, 99, 786–789"
  ],
  "exercises": [
   "What is [B]/[A] just before minute 30, and long after? Compare with K.",
   "Of the 0.5 mol/L A added, how much ends up as B?",
   "Does a catalyst change the equilibrium, or only how fast it is reached?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Chemical equilibrium and Le Chatelier: a short tour",
   "steps": [
    {
     "title": "Chemical equilibrium and Le Chatelier",
     "text": "A reaction A ⇌ B runs both ways until the forward and backward rates are equal. Halfway, extra A is added and the equilibrium shifts back. The model shows dynamic equilibrium and Le Chatelier's principle.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In A ⇌ B the forward rate k_f·[A] and the backward rate k_b·[B] meet at equilibrium, where [B]/[A] = K = k_f/k_b (Guldberg and Waage's law of mass action). Equilibrium is dynamic: both reactions go on at the same speed.",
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
     "ask": "Why does [A] [mol/L] change like this?",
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
     "text": "Try these:\n\n1. What is [B]/[A] just before minute 30, and long after? Compare with K.\n2. Of the 0.5 mol/L A added, how much ends up as B?\n3. Does a catalyst change the equilibrium, or only how fast it is reached?"
    }
   ]
  }
 }
}
