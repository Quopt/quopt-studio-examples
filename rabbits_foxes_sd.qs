{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "rabbits-foxes-sd",
 "title": "Rabbits and foxes",
 "version": 1,
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model (ADR-0024).",
   "licence": "LicenseRef-Facts",
   "attribution": "Lotka (1925); Volterra (1926)",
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
      "rabbits",
      "stock",
      "initial_rabbits",
      "rabbit_births",
      "rabbits_eaten",
      "",
      "Rabbits",
      "animals",
      "Rabbits in the field"
     ],
     [
      "foxes",
      "stock",
      "initial_foxes",
      "fox_births",
      "fox_deaths",
      "",
      "Foxes",
      "animals",
      "Foxes around the field"
     ],
     [
      "rabbit_births",
      "flow",
      "rabbit_birth_rate * rabbits",
      "",
      "",
      "",
      "Rabbits",
      "animals/year",
      "New rabbits per year"
     ],
     [
      "rabbits_eaten",
      "flow",
      "predation_rate * rabbits * foxes",
      "",
      "",
      "",
      "Rabbits",
      "animals/year",
      "Rabbits caught by foxes per year"
     ],
     [
      "fox_births",
      "flow",
      "fox_growth_per_rabbit * rabbits * foxes",
      "",
      "",
      "",
      "Foxes",
      "animals/year",
      "New foxes per year, more when food is plenty"
     ],
     [
      "fox_deaths",
      "flow",
      "fox_death_rate * foxes",
      "",
      "",
      "",
      "Foxes",
      "animals/year",
      "Foxes that die per year"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "initial_rabbits",
      30,
      "Rabbits at the start"
     ],
     [
      "initial_foxes",
      10,
      "Foxes at the start"
     ],
     [
      "rabbit_birth_rate",
      1,
      "Rabbit births per rabbit per year"
     ],
     [
      "predation_rate",
      0.1,
      "Share of rabbits a single fox catches per year"
     ],
     [
      "fox_growth_per_rabbit",
      0.075,
      "Fox births per fox per rabbit per year"
     ],
     [
      "fox_death_rate",
      1.5,
      "Fox deaths per fox per year"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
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
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "rabbits",
  "title": "Rabbits and foxes",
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
    "id": "rest_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where nothing changes",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "rabbits",
     "expr": "fox_death_rate / fox_growth_per_rabbit"
    }
   },
   {
    "id": "rest_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where nothing changes",
    "inputs": {
     "data": "rest_1.data"
    },
    "params": {
     "name": "foxes",
     "expr": "rabbit_birth_rate / predation_rate"
    }
   },
   {
    "id": "rest",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where nothing changes",
    "inputs": {
     "data": "rest_2.data"
    },
    "params": {
     "name": "years",
     "expr": "2 * 3.14159265 / sqrt(rabbit_birth_rate * fox_death_rate) if fox_death_rate > 0 else 0 / 0"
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
     "stop": 30,
     "dt": 0.001,
     "save_every": 50
    }
   },
   {
    "id": "c_round_small",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Small dots for the way",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "size",
     "expr": "1"
    }
   },
   {
    "id": "c_round_end",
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
    "id": "c_round_dot",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "One large dot",
    "inputs": {
     "data": "c_round_end.data"
    },
    "params": {
     "name": "size",
     "expr": "25"
    }
   },
   {
    "id": "c_round_all",
    "module": "data.stack",
    "version": "1.0.0",
    "title": "Chart only: the way and the large dot",
    "inputs": {
     "data": "c_round_small.data",
     "data2": "c_round_dot.data"
    },
    "params": {}
   },
   {
    "id": "c_round_const",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Chart only: the way and the large dot, with the constants",
    "inputs": {
     "left": "c_round_all.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "range",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Lowest, highest and average",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "rabbits",
       "name": "low_rabbits"
      },
      {
       "fn": "max",
       "column": "rabbits",
       "name": "high_rabbits"
      },
      {
       "fn": "mean",
       "column": "rabbits",
       "name": "mean_rabbits"
      },
      {
       "fn": "min",
       "column": "foxes",
       "name": "low_foxes"
      },
      {
       "fn": "max",
       "column": "foxes",
       "name": "high_foxes"
      },
      {
       "fn": "mean",
       "column": "foxes",
       "name": "mean_foxes"
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "rabbits",
      "foxes"
     ],
     "title": "Rabbits and foxes"
    }
   },
   {
    "id": "c_round",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Foxes",
    "inputs": {
     "data": "c_round_const.data"
    },
    "params": {
     "x": "rabbits",
     "primary": [
      "foxes"
     ],
     "type": "bubble",
     "size": "size",
     "moment": "initial_foxes",
     "axis_start": "data",
     "legend": "hide",
     "chart_size": "medium",
     "colours": [
      {
       "name": "foxes",
       "colour": "purple"
      }
     ],
     "names": [
      {
       "column": "foxes",
       "name": "Foxes"
      }
     ],
     "title": "Foxes (up) and rabbits (to the right). The large dot is the end. Foxes at the start"
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Rabbits and foxes",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "rabbits",
      "foxes"
     ],
     "type": "lines",
     "names": [
      {
       "column": "rabbits",
       "name": "Rabbits"
      },
      {
       "column": "foxes",
       "name": "Foxes"
      }
     ],
     "colours": [
      {
       "name": "rabbits",
       "colour": "blue"
      },
      {
       "name": "foxes",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Rabbits and foxes, by the number of years"
    }
   },
   {
    "id": "c_foxes",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Foxes",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "foxes"
     ],
     "type": "line",
     "names": [
      {
       "column": "foxes",
       "name": "Foxes"
      }
     ],
     "colours": [
      {
       "name": "foxes",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Foxes, by the number of years"
    }
   },
   {
    "id": "c_rabbits",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Rabbits",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "rabbits"
     ],
     "type": "line",
     "names": [
      {
       "column": "rabbits",
       "name": "Rabbits"
      }
     ],
     "colours": [
      {
       "name": "rabbits",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Rabbits, by the number of years"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Predator and prey (Lotka 1925, Volterra 1926; STEP_CATALOGUE §9.1). Rabbits grow on their own and are eaten by foxes; foxes starve without rabbits. The two populations cycle. Written for Quopt Studio; numbers are illustrative."
 },
 "description": "Foxes eat rabbits. Many rabbits give many foxes, and many foxes give few rabbits. The two chase each other round for ever. This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "initial_rabbits",
    "label": "Rabbits at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "initial_rabbits"
     },
     "column": "value"
    },
    "min": 5,
    "max": 80,
    "step": 1,
    "unit": "",
    "note": "Start value 30."
   },
   {
    "id": "initial_foxes",
    "label": "Foxes at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "initial_foxes"
     },
     "column": "value"
    },
    "min": 2,
    "max": 30,
    "step": 1,
    "unit": "",
    "note": "Start value 10."
   },
   {
    "id": "rabbit_birth_rate",
    "label": "Young per rabbit per year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "rabbit_birth_rate"
     },
     "column": "value"
    },
    "min": 0.2,
    "max": 2,
    "step": 0.05,
    "unit": "",
    "note": "Start value 1."
   },
   {
    "id": "fox_death_rate",
    "label": "Foxes that die, per fox per year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "fox_death_rate"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 3,
    "step": 0.05,
    "unit": "",
    "note": "Start value 1.5. Hunters who shoot foxes make it higher."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Rabbits, foxes, rabbits, foxes\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn a field live 30 rabbits and 10 foxes. The foxes eat the rabbits. You would think: either the foxes win, or it settles down. Neither happens. The numbers go up and down for ever, and the foxes always lag behind. Nobody planned it.\n\n**What you learn here:** how two species chase each other, and why shooting the hunter can turn out differently from what you expect."
   },
   {
    "type": "chart",
    "step": "c_both"
   },
   {
    "type": "text",
    "text": "First the rabbits rise. Then the foxes, because there is plenty to eat. Then the rabbits crash, and a little later the foxes too. And then it starts again."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nFour flows, all in proportion to what is there:\n\n- rabbits are born: {{k_row.rabbit_birth_rate | decimals 0 | thousands}} per rabbit per year\n- rabbits are eaten: {{k_row.predation_rate | decimals 1 | thousands}} × rabbits × foxes\n- foxes are born: {{k_row.fox_growth_per_rabbit | decimals 3 | thousands}} × rabbits × foxes\n- foxes die: {{k_row.fox_death_rate | decimals 1 | thousands}} per fox per year\n\nThe product **rabbits × foxes** counts how often they meet. That is the whole secret. These are the equations of **Lotka and Volterra**, from about 1925. There is a point where everything stands still: {{rest.rabbits | decimals 0 | thousands}} rabbits and {{rest.foxes | decimals 0 | thousands}} foxes. If you begin somewhere else, you run round that point and never get there."
   },
   {
    "type": "text",
    "text": "## Play for nature\n\nPredict first, then move the sliders.\n\n1. Begin with 20 rabbits and 10 foxes. What happens?\n2. Shoot more foxes: set their deaths to 2.5. Who benefits, on average?\n3. Give the rabbits a better year: births to 1.5. Who benefits from that? Surprised?"
   },
   {
    "type": "sliders",
    "text": "**Rabbits, average:** {{range.mean_rabbits | decimals 0 | thousands}}, with your choices **{{range.mean_rabbits | choices | decimals 0 | thousands}}**\n\n**Foxes, average:** {{range.mean_foxes | decimals 0 | thousands}}, with your choices **{{range.mean_foxes | choices | decimals 0 | thousands}}**\n\n**Rabbits, lowest and highest:** {{range.low_rabbits | decimals 0 | thousands}} and {{range.high_rabbits | decimals 0 | thousands}}, with your choices **{{range.low_rabbits | choices | decimals 0 | thousands}} and {{range.high_rabbits | choices | decimals 0 | thousands}}**\n\n**Point of rest: rabbits:** {{rest.rabbits | decimals 0 | thousands}}, with your choices **{{rest.rabbits | choices | decimals 0 | thousands}}**\n\n**Point of rest: foxes:** {{rest.foxes | decimals 0 | thousands}}, with your choices **{{rest.foxes | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_rabbits"
   },
   {
    "type": "chart",
    "step": "c_foxes"
   },
   {
    "type": "chart",
    "step": "c_round"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nOn average the number of rabbits depends on the **foxes**, and the number of foxes on the **rabbits**. More young rabbits? The foxes eat them, and on average you only get more foxes. After the First World War Volterra explained with this why there were more predatory fish in the Adriatic Sea when people had fished less."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 20 rabbits, 10 foxes. How many rabbits are eaten per year, and how many are born? *(0.1 × 20 × 10 = 20, and also 20: it stands still.)*\n2. **By hand:** what if a disease doubles the deaths of foxes to 3? Where is the point of rest? *(40 rabbits, still 10 foxes.)*\n3. **Read it:** follow the circle with your finger. In which direction does it go round, and how do you see that the foxes lag behind?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nFractions of animals do not exist: with 0.3 rabbit left the real field would be empty. There is no grass that runs out, no hole to hide in and no other prey."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Lotka, A. J. (1925). *Elements of Physical Biology*. Williams & Wilkins.\n- Volterra, V. (1926). Fluctuations in the abundance of a species considered mathematically. *Nature*, 118, 558–560.\n\n**The theory**\n\n- LibreTexts, [The Lotka–Volterra predator–prey model](https://math.libretexts.org/Bookshelves/Applied_Mathematics/Mathematical_Biology_%28Chasnov%29/01%3A_Population_Dynamics/1.04%3A_The_Lotka-Volterra_Predator-Prey_Model). The equations step by step.\n\n**Going further**\n\n- Begon, M., & Townsend, C. R. (2021). *Ecology: From Individuals to Ecosystems* (5th ed.). Wiley. The chapters on predation.\n- The example 'The deer that ate their future' in this collection: predators that disappear."
   }
  ],
  "questions": [
   {
    "question": "Why do the foxes lag behind?",
    "answer": "They have to eat first, then have cubs. They keep growing in number as long as there is enough food, also when the rabbits are already going down."
   },
   {
    "question": "Does this happen in nature?",
    "answer": "The most famous case is the lynx and the snowshoe hare in Canada: up and down about every ten years for more than a century. But there the food of the hares also plays a part."
   },
   {
    "question": "What is not realistic?",
    "answer": "Without foxes the rabbits grow for ever. And here the circle depends on where you began. In reality it is often pulled towards one fixed circle, or it dies out."
   }
  ]
 }
}
