{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "lake-phosphorus",
 "title": "Lake eutrophication: a tipping point",
 "version": 1,
 "field": "earth",
 "description": "Farmland around a lake leaks phosphorus. Past a threshold the lake flips from clear to green and murky, and cutting the inflow back to the old level does not bring it back. The model shows hysteresis in an ecosystem. This example was made with AI. It is for educational purposes only.",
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
    "id": "k_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The constants in one row",
    "inputs": {
     "data": "k.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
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
    "id": "flip_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The water turns green",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "year",
     "expr": "time if phosphorus > 1 else 0 / 0"
    }
   },
   {
    "id": "flip",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The water turns green: the first moment",
    "inputs": {
     "data": "flip_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "year",
       "name": "year"
      }
     ]
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The worst moment",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "phosphorus",
     "n": 1
    }
   },
   {
    "id": "at_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last moment",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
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
   },
   {
    "id": "c_rec",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Released from the bottom",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "recycling"
     ],
     "type": "area",
     "names": [
      {
       "column": "recycling",
       "name": "Released from the bottom"
      }
     ],
     "colours": [
      {
       "name": "recycling",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Phosphorus released from the bottom, a year"
    }
   },
   {
    "id": "c_p",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Phosphorus in the water",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "phosphorus"
     ],
     "type": "line",
     "names": [
      {
       "column": "phosphorus",
       "name": "Phosphorus in the water"
      }
     ],
     "colours": [
      {
       "name": "phosphorus",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Phosphorus in the water, grams per cubic metre, per year"
    }
   },
   {
    "id": "c_in",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Washes in",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "inflow"
     ],
     "type": "area",
     "names": [
      {
       "column": "inflow",
       "name": "Washes in"
      }
     ],
     "colours": [
      {
       "name": "inflow",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Phosphorus that washes in, grams per cubic metre a year"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "rise",
    "label": "Extra that washes in, each year of the first 50",
    "cell": {
     "data": "constants",
     "row": {
      "name": "rise"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.015,
    "step": 0.0005,
    "unit": "g/m³",
    "note": "Start value 0.008."
   },
   {
    "id": "loss_rate",
    "label": "Share that sinks or flows away each year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "loss_rate"
     },
     "column": "value"
    },
    "min": 0.4,
    "max": 1,
    "step": 0.05,
    "unit": "",
    "note": "More when the lake is flushed. Start value 0.6."
   },
   {
    "id": "base_inflow",
    "label": "Washes in at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "base_inflow"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.2,
    "step": 0.01,
    "unit": "g/m³ a year",
    "note": "And again after year 100. Start value 0.1."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The lake that does not come back\n\n*This example was made with AI. It is for educational purposes only.*\n\nA clear lake among farmland. More and more fertiliser washes in, and for years you see nothing. Then the water turns green within a few seasons. The farmers clean up, and after fifty years as little washes in as at the start. The water stays green. Why does it not go back?\n\n**What you learn here:** what a tipping point is, and why the way back is longer than the way there."
   },
   {
    "type": "chart",
    "step": "c_in"
   },
   {
    "type": "chart",
    "step": "c_p"
   },
   {
    "type": "text",
    "text": "The inflow goes up and comes down again, neatly in a triangle. The lake does not. In year {{flip.year | decimals 0 | thousands}} it jumps, and afterwards it stays high."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nPhosphorus is food for algae. It comes in with the ditches, and part of it sinks to the bottom or flows away. As long as that is all there is, the lake simply follows what comes in.\n\nBut there is something else. With a lot of algae the water at the bottom loses its oxygen, and then the bottom **gives back** the phosphorus that sank there over the years. That feeds more algae, and so on. That release switches on steeply, around 1 gram per cubic metre.\n\nSo there are two states in which the lake can stay: clear, with a bottom that stores, and green, with a bottom that releases. Once it is green, the lake feeds itself."
   },
   {
    "type": "text",
    "text": "## Save the lake\n\nPredict first, then move the sliders.\n\n1. Find the border: how fast may the inflow rise without the lake turning green?\n2. The lake has turned green. Set what washes in at the start and at the end to 0. Does it recover within 150 years?\n3. Flush the lake harder, 0.8. What happens now?"
   },
   {
    "type": "sliders",
    "text": "**Highest amount of phosphorus:** {{top.phosphorus | decimals 2 | thousands}} g/m³, with your choices **{{top.phosphorus | choices | decimals 2 | thousands}} g/m³**\n\n**In year 150:** {{sim.data.phosphorus | time = last | decimals 2 | thousands}} g/m³, with your choices **{{sim.data.phosphorus | time = last | choices | decimals 2 | thousands}} g/m³**\n\n**The water turns green in year (… means: never):** {{flip.year | decimals 0 | thousands}}, with your choices **{{flip.year | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_in"
   },
   {
    "type": "chart",
    "step": "c_p"
   },
   {
    "type": "chart",
    "step": "c_rec"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nJust below the border nothing seems to be the matter. A tiny bit more and the lake tips over. And even with nothing coming in at all, it stays green. That the way back is different from the way there is called **hysteresis**. It means that preventing is much cheaper than repairing."
   },
   {
    "type": "text",
    "text": "## Questions\n\nThink of your own answer first. Then open the question."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Work it out yourself\n\n1. **By hand:** as long as the bottom does nothing, the level settles at inflow ÷ loss. With 0.1 and 0.6? *(0.17.)*\n2. **By hand:** and with 0.5 washing in? *(0.83. That is close to 1, where the bottom wakes up.)*\n3. **Draw it:** the loop: more phosphorus, more algae, less oxygen, more released, more phosphorus."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe lake is one tub, with the same everywhere. Seasons, fish and water plants are missing, while plants actually keep a shallow lake clear. In real lakes the amount in the bottom runs out in the end, so that they do recover, but after decades."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Carpenter, S. R., Ludwig, D., & Brock, W. A. (1999). Management of eutrophication for lakes subject to potentially irreversible change. *Ecological Applications*, 9(3), 751–771.\n\n**The theory**\n\n- Scheffer, M. and others (2001). [Catastrophic shifts in ecosystems](https://physiology.med.cornell.edu/faculty/nirenberg/lab/pel/environment/catastrophe.pdf). *Nature*, 413, 591–596. Six pages, very readable.\n\n**Going further**\n\n- [Early warning signals have limited applicability to empirical lake data](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10692136/). *Nature Communications* (2023). Why it is so hard to see it coming.\n- Scheffer, M. (1998). *Ecology of Shallow Lakes*. Chapman & Hall."
   }
  ],
  "questions": [
   {
    "question": "Can you see a tipping point coming?",
    "answer": "Sometimes. Close to the border a lake recovers more slowly from a small disturbance, such as a rainy month. Scientists look for such signals, but in real lakes they are not reliable."
   },
   {
    "question": "Can you still save a green lake?",
    "answer": "Yes, with a push. Taking out the mud, binding the phosphorus, or catching the fish that stir up the bottom and eat the water fleas. In the Netherlands that has worked in several lakes."
   },
   {
    "question": "Are there other examples?",
    "answer": "Coral reefs that become overgrown with algae, savannah that turns to desert, ice sheets. Also outside nature: a bank run, or a neighbourhood that goes downhill."
   }
  ],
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
