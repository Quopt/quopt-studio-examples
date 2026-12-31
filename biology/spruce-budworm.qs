{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "spruce-budworm",
 "title": "Spruce budworm: a sudden outbreak",
 "version": 1,
 "field": "biology",
 "description": "Budworm larvae live at low numbers in a young forest, kept down by birds. As the forest grows, nothing seems to change until the population jumps to an outbreak. The model shows a tipping point. This example was made with AI. It is for educational purposes only.",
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
     "stop": 100,
     "dt": 0.02,
     "save_every": 25
    }
   },
   {
    "id": "c_birds",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Eaten by birds",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "predation"
     ],
     "type": "line",
     "names": [
      {
       "column": "predation",
       "name": "Eaten by birds"
      }
     ],
     "colours": [
      {
       "name": "predation",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Larvae eaten by birds, per branch per year"
    }
   },
   {
    "id": "c_forest",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Room in the forest",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "capacity"
     ],
     "type": "area",
     "names": [
      {
       "column": "capacity",
       "name": "Room in the forest"
      }
     ],
     "colours": [
      {
       "name": "capacity",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Larvae that the forest could feed, per branch"
    }
   },
   {
    "id": "c_worm",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Larvae per branch",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "budworm"
     ],
     "type": "line",
     "names": [
      {
       "column": "budworm",
       "name": "Larvae per branch"
      }
     ],
     "colours": [
      {
       "name": "budworm",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Budworm larvae per branch"
    }
   },
   {
    "id": "many",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "An outbreak: more than ten larvae",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "budworm",
       "op": ">=",
       "value": 10
      }
     ]
    }
   },
   {
    "id": "outbreak",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The first year of the outbreak",
    "inputs": {
     "data": "many.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "time",
       "name": "year"
      },
      {
       "fn": "min",
       "column": "capacity",
       "name": "capacity"
      }
     ]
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "capacity_growth",
    "label": "Growth of the forest",
    "cell": {
     "data": "constants",
     "row": {
      "name": "capacity_growth"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.5,
    "step": 0.05,
    "unit": "a year",
    "note": "How much room for larvae the forest adds each year.",
    "min_text": "no growth",
    "max_text": "fast"
   },
   {
    "id": "beta",
    "label": "Most that the birds can eat",
    "cell": {
     "data": "constants",
     "row": {
      "name": "beta"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 2,
    "step": 0.1,
    "unit": "larvae a year",
    "note": "More birds, more larvae eaten. Spraying works in the same way."
   },
   {
    "id": "r",
    "label": "Growth of the larvae",
    "cell": {
     "data": "constants",
     "row": {
      "name": "r"
     },
     "column": "value"
    },
    "min": 0.3,
    "max": 0.8,
    "step": 0.05,
    "unit": "a year",
    "note": "Warm, dry springs are good for the larvae."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The forest that suddenly loses its needles\n\n*This example was made with AI. It is for educational purposes only.*\n\nFor decades you find {{sim.data.budworm | time = 20 | decimals 1 | thousands}} larvae on a branch of a spruce, and nobody notices. Then, within a few years, there are {{sim.data.budworm | time = 80 | decimals 0 | thousands}}. Nothing special happened. The forest only grew a little, as it did every year.\n\n**What you learn here:** what a tipping point is, and why a slow change can have a sudden effect that is hard to undo."
   },
   {
    "type": "chart",
    "step": "c_worm"
   },
   {
    "type": "chart",
    "step": "c_forest"
   },
   {
    "type": "text",
    "text": "Look at both charts. The forest grows in a straight line. The larvae jump, in year {{outbreak.year | decimals 0 | thousands}}."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n- **Larvae** multiply like any population: r × larvae × (1 − larvae ÷ room in the forest).\n- **Birds** eat them. With few larvae the birds do not bother. With more they learn to look for them. But a bird can eat only so much, at most {{k_row.beta | decimals 0 | thousands}} larva per branch per year here.\n- **The forest** grows, and with it the room for larvae: {{k_row.capacity_growth | decimals 2 | thousands}} a year.\n\nWhile the larvae are few, the birds eat what is born. When a few more are born than the birds can eat, nothing holds them back any more."
   },
   {
    "type": "text",
    "text": "## Look for the tipping point\n\nPredict first, then move the sliders.\n\n1. Stop the growth of the forest. Is there still an outbreak?\n2. Give the birds a little more appetite. Does the outbreak become smaller, later, or both?\n3. Find a growth of the larvae at which there is no outbreak within a hundred years."
   },
   {
    "type": "sliders",
    "text": "**Larvae per branch in year 50:** {{sim.data.budworm | time = 50 | decimals 1 | thousands}}, with your choices **{{sim.data.budworm | time = 50 | choices | decimals 1 | thousands}}**\n\n**Larvae per branch in year 100:** {{sim.data.budworm | time = last | decimals 1 | thousands}}, with your choices **{{sim.data.budworm | time = last | choices | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_worm"
   },
   {
    "type": "chart",
    "step": "c_birds"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nMore birds delay the outbreak and hardly make it smaller. Between low and high there is almost nothing: the forest has two states, and it jumps from one to the other. That is a **tipping point**."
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
    "text": "## Work it out yourself\n\n1. **Sketch:** draw how many larvae the birds eat, against the number of larvae. Why does the line flatten?\n2. **Compare:** open the example about a lake with phosphorus. What plays the part of the birds there?\n3. **Discuss:** you manage this forest and may spend money once. Do you spray early, spray during the outbreak, or cut old trees?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe trees do not die in this model, so the outbreak never ends. The original model of Ludwig, Jones and Holling lets the forest react, and then you get outbreaks that come back."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Ludwig, D., Jones, D. D., & Holling, C. S. (1978). [Qualitative analysis of insect outbreak systems: the spruce budworm and forest](https://web.math.ku.dk/~moller/e04/bio/ludwig78.pdf). *Journal of Animal Ecology*, 47(1), 315–332.\n\n**The theory**\n\n- Strogatz, S. H. (2015). *Nonlinear Dynamics and Chaos* (2nd ed.), section 3.7. Westview Press. This model step by step.\n\n**Going further**\n\n- Scheffer, M., Carpenter, S., Foley, J. A., Folke, C., & Walker, B. (2001). Catastrophic shifts in ecosystems. *Nature*, 413, 591–596. Lakes, coral reefs and deserts."
   }
  ],
  "questions": [
   {
    "question": "Can you see it coming?",
    "answer": "Hardly, from the larvae alone: the number is low until just before the jump. Researchers look for signs such as a slower recovery after a disturbance."
   },
   {
    "question": "Does it go back when the forest shrinks a little?",
    "answer": "No. Once there are many larvae, the birds cannot bring them down, even with less room. The forest has to become much smaller first. Going back by another road than you came is called **hysteresis**. In reality the larvae kill the trees, and it all starts again after some forty years."
   },
   {
    "question": "Where else do you find this?",
    "answer": "In a clear lake that turns green, a savanna that turns to forest, and perhaps in parts of the climate. A slow change, and then a jump."
   }
  ],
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
