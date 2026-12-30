{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "spruce-budworm",
 "title": "Spruce budworm: a sudden outbreak",
 "version": 1,
 "field": "biology",
 "description": "Budworm larvae live at low numbers in a young forest, kept down by birds. As the forest grows, nothing seems to change until the population jumps to an outbreak. The model shows a tipping point.",
 "assistant": {
  "main_variable": "budworm"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Ludwig, D., Jones, D. D., & Holling, C. S. (1978). Qualitative analysis of insect outbreak systems: the spruce budworm and forest. Journal of Animal Ecology, 47(1), 315–332",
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
      "budworm",
      "stock",
      "2",
      "budworm_change",
      "",
      "",
      "Insects",
      "larvae per branch",
      "Budworm density"
     ],
     [
      "capacity",
      "stock",
      "start_capacity",
      "forest_growth",
      "",
      "",
      "Forest",
      "larvae per branch",
      "Carrying capacity: grows with the forest"
     ],
     [
      "predation",
      "aux",
      "beta * budworm ^ 2 / (alpha ^ 2 + budworm ^ 2)",
      "",
      "",
      "",
      "Insects",
      "larvae per branch per year",
      "Eaten by birds: saturates"
     ],
     [
      "budworm_change",
      "flow",
      "r * budworm * (1 - budworm / capacity) - predation",
      "",
      "",
      "",
      "Insects",
      "larvae per branch per year",
      "Growth minus predation"
     ],
     [
      "forest_growth",
      "flow",
      "capacity_growth",
      "",
      "",
      "",
      "Forest",
      "larvae per branch per year",
      "The forest matures"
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
      "r",
      0.55,
      "Growth rate of the budworm per year"
     ],
     [
      "alpha",
      1,
      "Density at which predation is half its maximum"
     ],
     [
      "beta",
      1,
      "Most larvae the birds eat per branch per year"
     ],
     [
      "start_capacity",
      5,
      "Carrying capacity of the young forest"
     ],
     [
      "capacity_growth",
      0.25,
      "Growth of the carrying capacity per year"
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
  "old_growth": {
   "of": "constants",
   "title": "Forest stops growing at once",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "capacity_growth"
     },
     "column": "value",
     "value": 0,
     "was": 0.25
    }
   ]
  },
  "fast_forest": {
   "of": "constants",
   "title": "Forest grows twice as fast",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "capacity_growth"
     },
     "column": "value",
     "value": 0.5,
     "was": 0.25
    }
   ]
  }
 },
 "scenarios": {
  "old_growth": {
   "title": "Forest stops growing at once",
   "variants": [
    "old_growth"
   ]
  },
  "fast_forest": {
   "title": "Forest grows twice as fast",
   "variants": [
    "fast_forest"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "spruce-budworm",
  "title": "Spruce budworm: a sudden outbreak",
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
     "stop": 100,
     "dt": 0.02,
     "save_every": 25
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Budworm density as the forest matures",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "budworm",
      "capacity",
      "predation"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Ludwig, Jones and Holling (1978) modelled the budworm as dB/dt = r·B·(1 − B/K) − P(B), where predation by birds P = β·B²/(α² + B²) saturates: the birds can eat only so much. The carrying capacity K grows with the foliage of the maturing forest.\n\nFor small K there is one low, stable state. As K grows a second, high state appears; past a threshold the low state disappears and the population jumps to the outbreak. Lowering K a little afterwards does not bring it back: hysteresis. The same picture explains lake eutrophication and other regime shifts.\n\nReferences: Ludwig, D., Jones, D. D., & Holling, C. S. (1978). Qualitative analysis of insect outbreak systems: the spruce budworm and forest. Journal of Animal Ecology, 47(1), 315–332; Strogatz, S. H. (2015). Nonlinear Dynamics and Chaos (2nd ed.), ch. 3.7 (insect outbreak). Westview Press; Scheffer, M., et al. (2001). Catastrophic shifts in ecosystems. Nature, 413, 591–596\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Ludwig, Jones and Holling (1978) modelled the budworm as dB/dt = r·B·(1 − B/K) − P(B), where predation by birds P = β·B²/(α² + B²) saturates: the birds can eat only so much. The carrying capacity K grows with the foliage of the maturing forest.\n\nFor small K there is one low, stable state. As K grows a second, high state appears; past a threshold the low state disappears and the population jumps to the outbreak. Lowering K a little afterwards does not bring it back: hysteresis. The same picture explains lake eutrophication and other regime shifts.",
  "references": [
   "Ludwig, D., Jones, D. D., & Holling, C. S. (1978). Qualitative analysis of insect outbreak systems: the spruce budworm and forest. Journal of Animal Ecology, 47(1), 315–332",
   "Strogatz, S. H. (2015). Nonlinear Dynamics and Chaos (2nd ed.), ch. 3.7 (insect outbreak). Westview Press",
   "Scheffer, M., et al. (2001). Catastrophic shifts in ecosystems. Nature, 413, 591–596"
  ],
  "exercises": [
   "At which carrying capacity does the outbreak start?",
   "Does the budworm density grow gradually before the jump?",
   "Why do the birds lose control once the density passes a few larvae per branch?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Spruce budworm: a sudden outbreak: a short tour",
   "steps": [
    {
     "title": "Spruce budworm: a sudden outbreak",
     "text": "Budworm larvae live at low numbers in a young forest, kept down by birds. As the forest grows, nothing seems to change until the population jumps to an outbreak. The model shows a tipping point.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Ludwig, Jones and Holling (1978) modelled the budworm as dB/dt = r·B·(1 − B/K) − P(B), where predation by birds P = β·B²/(α² + B²) saturates: the birds can eat only so much. The carrying capacity K grows with the foliage of the maturing forest.",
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
     "ask": "Why does Budworm density [larvae per branch] change like this?",
     "object": {
      "type": "chart",
      "variable": "budworm"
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
     "text": "Try these:\n\n1. At which carrying capacity does the outbreak start?\n2. Does the budworm density grow gradually before the jump?\n3. Why do the birds lose control once the density passes a few larvae per branch?"
    }
   ]
  }
 }
}
