{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "lake-phosphorus",
 "title": "Lake eutrophication: a tipping point",
 "version": 1,
 "field": "earth",
 "description": "Farmland around a lake leaks phosphorus. Past a threshold the lake flips from clear to green and murky, and cutting the inflow back to the old level does not bring it back. The model shows hysteresis in an ecosystem.",
 "assistant": {
  "main_variable": "phosphorus"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Carpenter, S. R., Ludwig, D., & Brock, W. A. (1999). Management of eutrophication for lakes subject to potentially irreversible change. Ecological Applications, 9(3), 751–771",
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
      "phosphorus",
      "stock",
      "0.17",
      "phosphorus_change",
      "",
      "",
      "Lake",
      "g/m³",
      "Phosphorus in the water"
     ],
     [
      "inflow",
      "aux",
      "IF TIME < 50 THEN base_inflow + rise * TIME ELSE MAX(base_inflow + rise * (100 - TIME), base_inflow)",
      "",
      "",
      "",
      "Catchment",
      "g/m³/year",
      "Inflow from farmland: rises for 50 years, then falls back"
     ],
     [
      "recycling",
      "aux",
      "recycling_max * phosphorus ^ 8 / (half_point ^ 8 + phosphorus ^ 8)",
      "",
      "",
      "",
      "Lake",
      "g/m³/year",
      "Release from the sediments: switches on steeply"
     ],
     [
      "phosphorus_change",
      "flow",
      "inflow - loss_rate * phosphorus + recycling",
      "",
      "",
      "",
      "Lake",
      "g/m³/year",
      "Inflow minus loss plus recycling"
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
      "base_inflow",
      0.1,
      "Inflow at the start (g/m³/year)"
     ],
     [
      "rise",
      0.008,
      "Yearly rise of the inflow"
     ],
     [
      "loss_rate",
      0.6,
      "Loss by sedimentation and outflow per year"
     ],
     [
      "recycling_max",
      1,
      "Most recycling from the sediments (g/m³/year)"
     ],
     [
      "half_point",
      1,
      "Phosphorus at which recycling is half its maximum (g/m³)"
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
  "early_stop": {
   "of": "constants",
   "title": "Inflow rises for only 25 years",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "rise"
     },
     "column": "value",
     "value": 0.004,
     "was": 0.008
    }
   ]
  }
 },
 "scenarios": {
  "early_stop": {
   "title": "Inflow rises for only 25 years",
   "variants": [
    "early_stop"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "lake-phosphorus",
  "title": "Lake eutrophication: a tipping point",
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
     "stop": 150,
     "dt": 0.02,
     "save_every": 38
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Phosphorus as the inflow rises and falls",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "phosphorus",
      "inflow",
      "recycling"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Carpenter, Ludwig and Brock (1999) modelled phosphorus P in a lake as dP/dt = L − s·P + r·P^q/(m^q + P^q): inflow L, loss by sedimentation and outflow s·P, and recycling from the sediments that switches on steeply once the water is rich and oxygen-poor.\n\nFor low inflow the lake has one clear state. As inflow grows past a threshold, the clear state vanishes and the lake jumps to a turbid state. To return, the inflow must fall far below the level where the jump happened: hysteresis. Here the inflow rises for 50 years and then falls back to its starting level, but the lake does not recover.\n\nReferences: Carpenter, S. R., Ludwig, D., & Brock, W. A. (1999). Management of eutrophication for lakes subject to potentially irreversible change. Ecological Applications, 9(3), 751–771; Scheffer, M. (1998). Ecology of Shallow Lakes. Chapman & Hall; Scheffer, M., et al. (2001). Catastrophic shifts in ecosystems. Nature, 413, 591–596\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Carpenter, Ludwig and Brock (1999) modelled phosphorus P in a lake as dP/dt = L − s·P + r·P^q/(m^q + P^q): inflow L, loss by sedimentation and outflow s·P, and recycling from the sediments that switches on steeply once the water is rich and oxygen-poor.\n\nFor low inflow the lake has one clear state. As inflow grows past a threshold, the clear state vanishes and the lake jumps to a turbid state. To return, the inflow must fall far below the level where the jump happened: hysteresis. Here the inflow rises for 50 years and then falls back to its starting level, but the lake does not recover.",
  "references": [
   "Carpenter, S. R., Ludwig, D., & Brock, W. A. (1999). Management of eutrophication for lakes subject to potentially irreversible change. Ecological Applications, 9(3), 751–771",
   "Scheffer, M. (1998). Ecology of Shallow Lakes. Chapman & Hall",
   "Scheffer, M., et al. (2001). Catastrophic shifts in ecosystems. Nature, 413, 591–596"
  ],
  "exercises": [
   "At which inflow does the lake flip?",
   "After the inflow is back at its start level, is the lake clear again? Why not?",
   "How far must the inflow fall to make the lake clear again? Try lowering base_inflow."
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Lake eutrophication: a tipping point: a short tour",
   "steps": [
    {
     "title": "Lake eutrophication: a tipping point",
     "text": "Farmland around a lake leaks phosphorus. Past a threshold the lake flips from clear to green and murky, and cutting the inflow back to the old level does not bring it back. The model shows hysteresis in an ecosystem.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Carpenter, Ludwig and Brock (1999) modelled phosphorus P in a lake as dP/dt = L − s·P + r·P^q/(m^q + P^q): inflow L, loss by sedimentation and outflow s·P, and recycling from the sediments that switches on steeply once the water is rich and oxygen-poor.",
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
     "ask": "Why does Phosphorus in the water [g/m³] change like this?",
     "object": {
      "type": "chart",
      "variable": "phosphorus"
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
     "text": "Try these:\n\n1. At which inflow does the lake flip?\n2. After the inflow is back at its start level, is the lake clear again? Why not?\n3. How far must the inflow fall to make the lake clear again? Try lowering base_inflow."
    }
   ]
  }
 }
}
