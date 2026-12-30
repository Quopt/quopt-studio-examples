{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "arms-race",
 "title": "Richardson's arms race",
 "version": 1,
 "field": "social",
 "description": "Two countries arm because the other arms, and disarm because arms are costly. Whether the race settles or escalates depends on how strongly each reacts to the other. Richardson's model was one of the first mathematical models in political science.",
 "assistant": {
  "main_variable": "arms_x"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Richardson, L. F. (1960). Arms and Insecurity: A Mathematical Study of the Causes and Origins of War. Boxwood Press",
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
      "arms_x",
      "stock",
      "10",
      "change_x",
      "",
      "",
      "Country X",
      "€ bn",
      "Arms of country X"
     ],
     [
      "arms_y",
      "stock",
      "20",
      "change_y",
      "",
      "",
      "Country Y",
      "€ bn",
      "Arms of country Y"
     ],
     [
      "change_x",
      "flow",
      "a * arms_y - m * arms_x + g",
      "",
      "",
      "",
      "Country X",
      "€ bn/year",
      "X reacts to Y, tires of its own arms, has grievances"
     ],
     [
      "change_y",
      "flow",
      "b * arms_x - n * arms_y + h",
      "",
      "",
      "",
      "Country Y",
      "€ bn/year",
      "Y reacts to X, tires of its own arms, has grievances"
     ],
     [
      "stability",
      "aux",
      "m * n - a * b",
      "",
      "",
      "",
      "Theory",
      "",
      "Positive: the race settles; negative: it escalates"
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
      0.4,
      "Reaction of X to Y's arms"
     ],
     [
      "b",
      0.3,
      "Reaction of Y to X's arms"
     ],
     [
      "m",
      0.6,
      "Restraint of X (cost of its arms)"
     ],
     [
      "n",
      0.5,
      "Restraint of Y"
     ],
     [
      "g",
      2,
      "Grievance of X (€ bn/year)"
     ],
     [
      "h",
      3,
      "Grievance of Y (€ bn/year)"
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
  "escalation": {
   "of": "constants",
   "title": "Fearful rivals",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "a"
     },
     "column": "value",
     "value": 0.8,
     "was": 0.4
    },
    {
     "match": {
      "name": "b"
     },
     "column": "value",
     "value": 0.6,
     "was": 0.3
    }
   ]
  },
  "goodwill": {
   "of": "constants",
   "title": "Goodwill (negative grievances)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "g"
     },
     "column": "value",
     "value": -1,
     "was": 2
    },
    {
     "match": {
      "name": "h"
     },
     "column": "value",
     "value": -1,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "escalation": {
   "title": "Fearful rivals",
   "variants": [
    "escalation"
   ]
  },
  "goodwill": {
   "title": "Goodwill (negative grievances)",
   "variants": [
    "goodwill"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "arms-race",
  "title": "Richardson's arms race",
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
     "dt": 0.05,
     "save_every": 4
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Arms of the two countries",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "arms_x",
      "arms_y",
      "stability"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Richardson (1960) wrote the arms levels x and y of two rivals as dx/dt = a·y − m·x + g and dy/dt = b·x − n·y + h. a and b measure fear of the other, m and n the fatigue or cost of arms, g and h grievances that drive arming regardless.\n\nThe race settles at a stable balance when the restraints outweigh the reactions (m·n > a·b); otherwise it escalates without limit. Richardson fitted it to the arms spending before the First World War. The model is still used to teach stability analysis of a two-variable linear system.\n\nReferences: Richardson, L. F. (1960). Arms and Insecurity: A Mathematical Study of the Causes and Origins of War. Boxwood Press; Intriligator, M. D. (1975). Strategic considerations in the Richardson model of arms races. Journal of Political Economy, 83(2), 339–353; Gillespie, J. V., & Zinnes, D. A. (Eds.) (1977). Mathematical Systems in International Relations Research. Praeger\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Richardson (1960) wrote the arms levels x and y of two rivals as dx/dt = a·y − m·x + g and dy/dt = b·x − n·y + h. a and b measure fear of the other, m and n the fatigue or cost of arms, g and h grievances that drive arming regardless.\n\nThe race settles at a stable balance when the restraints outweigh the reactions (m·n > a·b); otherwise it escalates without limit. Richardson fitted it to the arms spending before the First World War. The model is still used to teach stability analysis of a two-variable linear system.",
  "references": [
   "Richardson, L. F. (1960). Arms and Insecurity: A Mathematical Study of the Causes and Origins of War. Boxwood Press",
   "Intriligator, M. D. (1975). Strategic considerations in the Richardson model of arms races. Journal of Political Economy, 83(2), 339–353",
   "Gillespie, J. V., & Zinnes, D. A. (Eds.) (1977). Mathematical Systems in International Relations Research. Praeger"
  ],
  "exercises": [
   "Where does the race settle in the base run? Solve the two equilibrium equations to check.",
   "With fearful rivals, is m·n larger or smaller than a·b? What happens?",
   "With negative grievances, do the arms go to zero?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Richardson's arms race: a short tour",
   "steps": [
    {
     "title": "Richardson's arms race",
     "text": "Two countries arm because the other arms, and disarm because arms are costly. Whether the race settles or escalates depends on how strongly each reacts to the other. Richardson's model was one of the first mathematical models in political science.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Richardson (1960) wrote the arms levels x and y of two rivals as dx/dt = a·y − m·x + g and dy/dt = b·x − n·y + h. a and b measure fear of the other, m and n the fatigue or cost of arms, g and h grievances that drive arming regardless.",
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
     "ask": "Why does Arms of country X [€ bn] change like this?",
     "object": {
      "type": "chart",
      "variable": "arms_x"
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
     "text": "Try these:\n\n1. Where does the race settle in the base run? Solve the two equilibrium equations to check.\n2. With fearful rivals, is m·n larger or smaller than a·b? What happens?\n3. With negative grievances, do the arms go to zero?"
    }
   ]
  }
 }
}
