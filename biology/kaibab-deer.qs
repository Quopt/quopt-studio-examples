{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "kaibab-deer",
 "title": "Kaibab deer: overshoot and collapse",
 "version": 1,
 "field": "biology",
 "description": "When the predators on the Kaibab plateau were hunted away after 1907, the deer multiplied, ate the plateau bare and then starved. The model is the classic system dynamics teaching case of overshoot and collapse. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "deer"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Goodman, M. R. (1974). Study Notes in System Dynamics, the Kaibab plateau exercise. Wright-Allen Press",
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
      "deer",
      "stock",
      "4000",
      "births",
      "deaths",
      "",
      "Deer",
      "deer",
      "Deer on the plateau"
     ],
     [
      "predators",
      "stock",
      "500",
      "",
      "hunting",
      "",
      "Predators",
      "predators",
      "Wolves and pumas"
     ],
     [
      "vegetation",
      "stock",
      "355000",
      "regrowth",
      "grazing",
      "",
      "Vegetation",
      "tonnes",
      "Food on the plateau"
     ],
     [
      "births",
      "flow",
      "birth_rate * deer",
      "",
      "",
      "",
      "Deer",
      "deer/year",
      "Fawns born"
     ],
     [
      "food_per_deer",
      "aux",
      "vegetation / MAX(deer, 1) / (need_per_deer * reserve_years)",
      "",
      "",
      "",
      "Deer",
      "",
      "Standing food per deer, against what a deer needs to browse comfortably"
     ],
     [
      "hunger_death_rate",
      "aux",
      "normal_death_rate / MAX(food_effect(food_per_deer), 0.05)",
      "",
      "",
      "",
      "Deer",
      "1/year",
      "Deaths rise steeply when food is short"
     ],
     [
      "kills",
      "aux",
      "kill_per_predator * predators * deer / (deer + 5000)",
      "",
      "",
      "",
      "Predators",
      "deer/year",
      "Deer killed by predators"
     ],
     [
      "deaths",
      "flow",
      "hunger_death_rate * deer + kills",
      "",
      "",
      "",
      "Deer",
      "deer/year",
      "Deaths from hunger and predators"
     ],
     [
      "hunting",
      "flow",
      "IF TIME >= 1907 THEN bounty_rate * predators ELSE 0",
      "",
      "",
      "",
      "Predators",
      "predators/year",
      "Bounty hunting of predators from 1907"
     ],
     [
      "regrowth",
      "flow",
      "regrowth_rate * vegetation * (1 - vegetation / max_vegetation)",
      "",
      "",
      "",
      "Vegetation",
      "tonnes/year",
      "Vegetation grows back"
     ],
     [
      "grazing",
      "flow",
      "MIN(vegetation, deer * need_per_deer * MIN(food_effect(food_per_deer), 1))",
      "",
      "",
      "",
      "Vegetation",
      "tonnes/year",
      "Vegetation eaten"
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
      "birth_rate",
      0.5,
      "Fawns per deer per year"
     ],
     [
      "normal_death_rate",
      0.1,
      "Deaths per deer per year with enough food"
     ],
     [
      "need_per_deer",
      1.5,
      "Food a deer needs per year (tonnes)"
     ],
     [
      "kill_per_predator",
      7.4,
      "Deer one predator kills per year when deer are plentiful"
     ],
     [
      "bounty_rate",
      0.5,
      "Share of the predators shot per year after 1907"
     ],
     [
      "regrowth_rate",
      0.15,
      "Regrowth rate of the vegetation per year"
     ],
     [
      "max_vegetation",
      400000,
      "Most vegetation the plateau holds (tonnes)"
     ],
     [
      "reserve_years",
      10,
      "Years of food a deer needs within reach to browse comfortably"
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
    "rows": [
     [
      "food_effect",
      0,
      0
     ],
     [
      "food_effect",
      0.25,
      0.3
     ],
     [
      "food_effect",
      0.5,
      0.6
     ],
     [
      "food_effect",
      0.75,
      0.85
     ],
     [
      "food_effect",
      1,
      1
     ],
     [
      "food_effect",
      1.5,
      1.1
     ],
     [
      "food_effect",
      2,
      1.15
     ]
    ]
   }
  }
 },
 "variants": {
  "no_bounty": {
   "of": "constants",
   "title": "No bounty hunting",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "bounty_rate"
     },
     "column": "value",
     "value": 0,
     "was": 0.5
    }
   ]
  },
  "hunters": {
   "of": "constants",
   "title": "Bounty, and deer hunting allowed",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "normal_death_rate"
     },
     "column": "value",
     "value": 0.3,
     "was": 0.1
    }
   ]
  }
 },
 "scenarios": {
  "no_bounty": {
   "title": "No bounty hunting",
   "variants": [
    "no_bounty"
   ]
  },
  "hunters": {
   "title": "Bounty, and deer hunting allowed",
   "variants": [
    "hunters"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "kaibab-deer",
  "title": "Kaibab deer: overshoot and collapse",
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
     "start": 1900,
     "stop": 1950,
     "dt": 0.02,
     "save_every": 12
    }
   },
   {
    "id": "most",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The most deer in one year",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "deer",
       "name": "deer"
      }
     ]
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The year with the most deer",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "deer",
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
    "id": "food_left",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Food left, % of the start",
    "inputs": {
     "data": "at_end.data"
    },
    "params": {
     "name": "left",
     "expr": "100 * vegetation / 355000"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Deer, vegetation and predators",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "deer",
      "vegetation",
      "predators"
     ]
    }
   },
   {
    "id": "c_pred",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Wolves and pumas",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "predators"
     ],
     "type": "line",
     "names": [
      {
       "column": "predators",
       "name": "Wolves and pumas"
      }
     ],
     "colours": [
      {
       "name": "predators",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Wolves and pumas"
    }
   },
   {
    "id": "c_food",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Food, tonnes",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "vegetation"
     ],
     "type": "area",
     "names": [
      {
       "column": "vegetation",
       "name": "Food, tonnes"
      }
     ],
     "colours": [
      {
       "name": "vegetation",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Food on the plateau, tonnes"
    }
   },
   {
    "id": "c_deer",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Deer",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "deer"
     ],
     "type": "line",
     "names": [
      {
       "column": "deer",
       "name": "Deer"
      }
     ],
     "colours": [
      {
       "name": "deer",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Deer on the plateau"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Deer grow by births and die of predators and hunger. Removing the predators takes away a balancing loop, so the herd grows far above what the vegetation can feed. The vegetation regrows slowly and is eaten faster than it recovers, so when food runs short the herd falls back on a plateau with far less vegetation than before.\n\nThe historical numbers (from 4,000 to perhaps 100,000 deer and back) are disputed (Caughley 1970), but the structure, a renewable resource eaten by a population that lost its control, is a standard lesson. The numbers here are illustrative.\n\nReferences: Goodman, M. R. (1974). Study Notes in System Dynamics, the Kaibab plateau exercise. Wright-Allen Press; Leopold, A. (1943). Deer irruptions. Wisconsin Conservation Bulletin, 8(8), 1–11; Caughley, G. (1970). Eruption of ungulate populations, with emphasis on Himalayan thar in New Zealand. Ecology, 51(1), 53–72\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Deer grow by births and die of predators and hunger. Removing the predators takes away a balancing loop, so the herd grows far above what the vegetation can feed. The vegetation regrows slowly and is eaten faster than it recovers, so when food runs short the herd falls back on a plateau with far less vegetation than before.\n\nThe historical numbers (from 4,000 to perhaps 100,000 deer and back) are disputed (Caughley 1970), but the structure, a renewable resource eaten by a population that lost its control, is a standard lesson. The numbers here are illustrative.",
  "references": [
   "Goodman, M. R. (1974). Study Notes in System Dynamics, the Kaibab plateau exercise. Wright-Allen Press",
   "Leopold, A. (1943). Deer irruptions. Wisconsin Conservation Bulletin, 8(8), 1–11",
   "Caughley, G. (1970). Eruption of ungulate populations, with emphasis on Himalayan thar in New Zealand. Ecology, 51(1), 53–72"
  ],
  "exercises": [
   "When does the herd peak, and how many deer does the plateau feed in 1950 compared with 1900?",
   "Without bounty hunting, does the herd stay stable?",
   "Which loop takes over when the vegetation runs out? Ask the app why the deer change."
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
    "id": "bounty_rate",
    "label": "Predators shot each year after 1907",
    "cell": {
     "data": "constants",
     "row": {
      "name": "bounty_rate"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.8,
    "step": 0.05,
    "unit": "",
    "note": "The share of the wolves and pumas that hunters kill each year. 0 means that they are left alone.",
    "min_text": "none",
    "max_text": "80%"
   },
   {
    "id": "birth_rate",
    "label": "Fawns per deer per year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "birth_rate"
     },
     "column": "value"
    },
    "min": 0.3,
    "max": 0.7,
    "step": 0.05,
    "unit": "",
    "note": "In good years more fawns survive."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The deer that ate their future\n\n*This example was made with AI. It is for educational purposes only.*\n\nOn the Kaibab plateau in Arizona lived about 4,000 deer, with wolves and pumas. From 1907 hunters shot the predators to protect the deer. In this model the herd grows to {{top.deer | decimals 0 | thousands}} deer in {{top.time | decimals 0}} and falls back to {{sim.data.deer | time = last | decimals 0 | thousands}} in 1950. The food on the plateau is by then {{food_left.left | decimals 0 | thousands}}% of what it was.\n\n**What you learn here:** what overshoot and collapse is, and why removing an enemy can harm the ones you want to protect."
   },
   {
    "type": "chart",
    "step": "c_deer"
   },
   {
    "type": "chart",
    "step": "c_food"
   },
   {
    "type": "chart",
    "step": "c_pred"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThree things hang together.\n\n- **Deer** are born, and they die of hunger or in the jaws of a predator. With enough food only one in ten dies in a year.\n- **Food** grows back slowly, at most {{k_row.regrowth_rate | percent | decimals 0 | thousands}} a year, and every deer eats {{k_row.need_per_deer | decimals 1 | thousands}} tonnes a year.\n- **Predators** disappear from 1907, when hunters get a reward for each one they shoot.\n\nAs long as there is a stock of food, the deer do not feel that they eat more than grows back. They feel it when the stock is gone, and then there are far too many of them."
   },
   {
    "type": "text",
    "text": "## You decide about the hunt\n\nPredict first, then move the sliders.\n\n1. Set the hunt to 0. Does the herd stay small, or does the peak only come later?\n2. Leave the hunt at 0 and take fewer fawns, 0.45. What do the predators do to the herd now?\n3. Bring the hunt back with fewer fawns. Does the collapse stay away?"
   },
   {
    "type": "sliders",
    "text": "**Most deer in one year:** {{most.deer | decimals 0 | thousands}}, with your choices **{{most.deer | choices | decimals 0 | thousands}}**\n\n**Deer in 1950:** {{sim.data.deer | time = last | decimals 0 | thousands}}, with your choices **{{sim.data.deer | time = last | choices | decimals 0 | thousands}}**\n\n**Food in 1950, tonnes:** {{sim.data.vegetation | time = last | decimals 0 | thousands}}, with your choices **{{sim.data.vegetation | time = last | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_deer"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe predators slow the herd down. Without the hunt the peak comes some sixteen years later and is lower. But they cannot stop it: one predator eats only so many deer a year, however many deer there are. With slightly fewer fawns the predators win, and the herd dies out. So the balance of 1900 stood on a knife's edge.\n\nWhat stops the herd in the end is hunger, and that is a late brake: it works only when the food is already eaten."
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
    "text": "## Work it out yourself\n\n1. **Draw:** make a drawing with arrows between deer, food and predators. Put a plus or a minus at each arrow. Which circles slow the growth down?\n2. **Compare:** open the example about fishery. What are the deer there, and what is the food?\n3. **Discuss:** wolves are coming back to parts of Europe. What does this model add to that discussion, and what does it not tell you?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe numbers are chosen to show the pattern. They are not a reconstruction. Cattle, weather, disease and the hunt on deer from 1924 are not in the model."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Leopold, A. (1943). Deer irruptions. *Wisconsin Conservation Bulletin*, 8(8), 1–11.\n- Goodman, M. R. (1974). *Study Notes in System Dynamics*, the Kaibab plateau exercise. Wright-Allen Press.\n\n**The theory**\n\n- OpenStax Biology 2e, [Population dynamics and regulation](https://openstax.org/books/biology-2e/pages/45-4-population-dynamics-and-regulation). What keeps a population in check.\n\n**Going further**\n\n- Binkley, D., Moore, M. M., Romme, W. H., & Brown, P. M. (2006). [Was Aldo Leopold right about the Kaibab deer herd?](https://link.springer.com/doi/10.1007/s10021-005-0100-z) *Ecosystems*, 9, 227–241.\n- Caughley, G. (1970). Eruption of ungulate populations, with emphasis on Himalayan thar in New Zealand. *Ecology*, 51(1), 53–72. The doubt about the numbers."
   }
  ],
  "questions": [
   {
    "question": "Which loop takes over?",
    "answer": "First the births drive the growth: more deer, more fawns. The predators were the loop that held it back. When they are gone, the only one left is food: more deer, less food, more deaths."
   },
   {
    "question": "Did it really happen like this?",
    "answer": "Not for certain. The counts of the deer were rough, and Caughley showed in 1970 how the story was retold with ever higher numbers. Cattle and sheep left the plateau at the same time. Binkley and others looked at the age of the aspen trees and found that very few young trees survived in the 1920s, which does point to very many deer."
   },
   {
    "question": "Why does the food not come back?",
    "answer": "Because plants grow back from plants. When most are gone there is little left to grow from, and the deer that remain eat the new shoots."
   }
  ],
  "tour": {
   "title": "Kaibab deer: overshoot and collapse: a short tour",
   "steps": [
    {
     "title": "Kaibab deer: overshoot and collapse",
     "text": "When the predators on the Kaibab plateau were hunted away after 1907, the deer multiplied, ate the plateau bare and then starved. The model is the classic system dynamics teaching case of overshoot and collapse.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Deer grow by births and die of predators and hunger. Removing the predators takes away a balancing loop, so the herd grows far above what the vegetation can feed. The vegetation regrows slowly and is eaten faster than it recovers, so when food runs short the herd falls back on a plateau with far less vegetation than before.",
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
     "ask": "Why does Deer on the plateau [deer] change like this?",
     "object": {
      "type": "chart",
      "variable": "deer"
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
     "text": "Try these:\n\n1. When does the herd peak, and how many deer does the plateau feed in 1950 compared with 1900?\n2. Without bounty hunting, does the herd stay stable?\n3. Which loop takes over when the vegetation runs out? Ask the app why the deer change."
    }
   ]
  }
 }
}
