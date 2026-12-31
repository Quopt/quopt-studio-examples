{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "malthus",
 "title": "Malthus: population against food",
 "version": 1,
 "field": "demography",
 "description": "Population grows geometrically, food only arithmetically, said Malthus in 1798. The model lets both grow and shows how food per person falls until hunger raises deaths and stops the growth: the Malthusian trap. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "population"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Malthus, T. R. (1798). An Essay on the Principle of Population. J. Johnson, London",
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
      "population",
      "stock",
      "5",
      "births",
      "deaths",
      "",
      "Population",
      "million",
      "Population"
     ],
     [
      "food",
      "stock",
      "6",
      "food_growth",
      "",
      "",
      "Food",
      "million rations",
      "Food produced per year"
     ],
     [
      "food_growth",
      "flow",
      "food_increment",
      "",
      "",
      "",
      "Food",
      "million rations/year",
      "Food grows arithmetically: a fixed amount each year"
     ],
     [
      "births",
      "flow",
      "birth_rate * population",
      "",
      "",
      "",
      "Population",
      "million/year",
      "Births: a fixed share of the population"
     ],
     [
      "food_per_person",
      "aux",
      "food / population",
      "",
      "",
      "",
      "Food",
      "rations",
      "Food per person (1 = what a person needs)"
     ],
     [
      "death_rate",
      "aux",
      "IF food_per_person >= 1 THEN base_death_rate ELSE base_death_rate / (food_per_person ^ 6)",
      "",
      "",
      "",
      "Population",
      "1/year",
      "Deaths rise steeply below one ration per person"
     ],
     [
      "deaths",
      "flow",
      "death_rate * population",
      "",
      "",
      "",
      "Population",
      "million/year",
      "Deaths"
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
      0.035,
      "Births per person per year"
     ],
     [
      "base_death_rate",
      0.02,
      "Deaths per person per year when food is enough"
     ],
     [
      "food_increment",
      0.05,
      "Extra food each year (million rations)"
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
  "more_food": {
   "of": "constants",
   "title": "Food grows twice as fast",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "food_increment"
     },
     "column": "value",
     "value": 0.1,
     "was": 0.05
    }
   ]
  },
  "fewer_births": {
   "of": "constants",
   "title": "Preventive check: fewer births",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "birth_rate"
     },
     "column": "value",
     "value": 0.025,
     "was": 0.035
    }
   ]
  }
 },
 "scenarios": {
  "more_food": {
   "title": "Food grows twice as fast",
   "variants": [
    "more_food"
   ]
  },
  "fewer_births": {
   "title": "Preventive check: fewer births",
   "variants": [
    "fewer_births"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "malthus",
  "title": "Malthus: population against food",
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
     "stop": 300,
     "dt": 0.25,
     "save_every": 6
    }
   },
   {
    "id": "trap_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Less than one ration a person",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "year",
     "expr": "time if food_per_person < 1 else 0 / 0"
    }
   },
   {
    "id": "trap",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Less than one ration a person: the first moment",
    "inputs": {
     "data": "trap_mark.data"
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
    "id": "rich",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The best year",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "food_per_person",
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
    "title": "Population and food",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "population",
      "food",
      "food_per_person"
     ]
    }
   },
   {
    "id": "c_p",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People, millions",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "population"
     ],
     "type": "area",
     "names": [
      {
       "column": "population",
       "name": "People, millions"
      }
     ],
     "colours": [
      {
       "name": "population",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People, millions, per year"
    }
   },
   {
    "id": "c_fp",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Food per person",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "food_per_person"
     ],
     "type": "line",
     "names": [
      {
       "column": "food_per_person",
       "name": "Food per person"
      }
     ],
     "colours": [
      {
       "name": "food_per_person",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Food per person, rations (1 is enough), per year"
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Food and people",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "food",
      "population"
     ],
     "type": "lines",
     "names": [
      {
       "column": "food",
       "name": "Food, million rations"
      },
      {
       "column": "population",
       "name": "People, million"
      }
     ],
     "colours": [
      {
       "name": "food",
       "colour": "green"
      },
      {
       "name": "population",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Million rations and million people, per year"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Malthus (1798) argued that population, when unchecked, grows geometrically (1, 2, 4, 8, …) while the means of subsistence grow at best arithmetically (1, 2, 3, 4, …). Population must therefore be held down by 'positive checks' (famine, disease) or 'preventive checks' (later marriage).\n\nIn the model, food production rises by a fixed amount each year, while births are a fixed share of the population. Deaths rise steeply when food per person falls below what is needed. Food per person falls until hunger deaths balance the births, just below what a person needs; from then on the population grows only as fast as the food. Income per person stays near subsistence however much food production grows. The industrial revolution broke this trap through technology and falling fertility, the subject of the demographic transition.\n\nReferences: Malthus, T. R. (1798). An Essay on the Principle of Population. J. Johnson, London; Clark, G. (2007). A Farewell to Alms: A Brief Economic History of the World, ch. 2–3. Princeton University Press; Galor, O. (2011). Unified Growth Theory. Princeton University Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Malthus (1798) argued that population, when unchecked, grows geometrically (1, 2, 4, 8, …) while the means of subsistence grow at best arithmetically (1, 2, 3, 4, …). Population must therefore be held down by 'positive checks' (famine, disease) or 'preventive checks' (later marriage).\n\nIn the model, food production rises by a fixed amount each year, while births are a fixed share of the population. Deaths rise steeply when food per person falls below what is needed. Food per person falls until hunger deaths balance the births, just below what a person needs; from then on the population grows only as fast as the food. Income per person stays near subsistence however much food production grows. The industrial revolution broke this trap through technology and falling fertility, the subject of the demographic transition.",
  "references": [
   "Malthus, T. R. (1798). An Essay on the Principle of Population. J. Johnson, London",
   "Clark, G. (2007). A Farewell to Alms: A Brief Economic History of the World, ch. 2–3. Princeton University Press",
   "Galor, O. (2011). Unified Growth Theory. Princeton University Press"
  ],
  "exercises": [
   "When does food per person fall to 1, and what happens to growth then?",
   "With twice the food growth, is food per person higher in the long run? Why not?",
   "With fewer births, does the population still hit the food limit?"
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
    "id": "food_increment",
    "label": "Extra food every year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "food_increment"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.3,
    "step": 0.01,
    "unit": "million rations",
    "note": "Better ploughs, the potato, fertiliser."
   },
   {
    "id": "birth_rate",
    "label": "Children per person a year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "birth_rate"
     },
     "column": "value"
    },
    "min": 0.021,
    "max": 0.05,
    "step": 0.001,
    "unit": "",
    "note": "Start value 0.035. Marrying later makes it smaller."
   },
   {
    "id": "base_death_rate",
    "label": "Deaths per person a year, with enough food",
    "cell": {
     "data": "constants",
     "row": {
      "name": "base_death_rate"
     },
     "column": "value"
    },
    "min": 0.01,
    "max": 0.03,
    "step": 0.001,
    "unit": "",
    "note": "Start value 0.02. Hygiene makes it smaller."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# More food, more people, and still hungry\n\n*This example was made with AI. It is for educational purposes only.*\n\nFarmers grow more food every year. You would think that everyone is better off. But according to Thomas Malthus, a clergyman in 1798, children come of it and not wealth. After three hundred years there is {{sim.data.food | time = last | decimals 0 | thousands}} instead of 6 million rations of food here. Per person there is less than at the start: {{sim.data.food_per_person | time = last | decimals 2 | thousands}} ration. How can that be?\n\n**What you learn here:** the difference between growing by an amount and growing by a percentage, and why progress did not make people richer for centuries."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "chart",
    "step": "c_fp"
   },
   {
    "type": "text",
    "text": "In year {{trap.year | decimals 0 | thousands}} there is no longer enough for everyone. From then on the people follow the food, line for line. Whatever is added is eaten by more mouths."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nTwo kinds of growth:\n\n- **Food** grows by a fixed **amount**: every year {{k_row.food_increment | decimals 2 | thousands}} million rations more. 6, 6.05, 6.10 …\n- **People** grow by a **percentage**: every year {{k_row.birth_rate | percent | decimals 1 | thousands}} are born and {{k_row.base_death_rate | percent | decimals 0 | thousands}} die. The more people, the more are added.\n\nA percentage always catches up with a fixed amount, whatever the start. When there is less than one ration a person, more people die. That brings the growth to a halt. It is a trap: **the Malthusian trap**."
   },
   {
    "type": "text",
    "text": "## Try to escape from the trap\n\nPredict first, then move the sliders.\n\n1. Double the extra food: 0.1. How many more people are there in the end? And how much food per person?\n2. Have fewer children: 0.025. What does that do to the food per person?\n3. Improve hygiene, so that fewer people die: 0.015. Are they better off in the end?"
   },
   {
    "type": "sliders",
    "text": "**People after 300 years:** {{sim.data.population | time = last | decimals 1 | thousands}} million, with your choices **{{sim.data.population | time = last | choices | decimals 1 | thousands}} million**\n\n**Food per person:** {{sim.data.food_per_person | time = last | decimals 2 | thousands}} rations, with your choices **{{sim.data.food_per_person | time = last | choices | decimals 2 | thousands}} rations**\n\n**Not enough for everyone from year (… means: never):** {{trap.year | decimals 0 | thousands}}, with your choices **{{trap.year | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_fp"
   },
   {
    "type": "chart",
    "step": "c_p"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nMore food gives more people, but no better life. Only fewer births help the people themselves. Malthus had a point about the time before him: for thousands of years an average person was hardly better off.\n\nBut exactly when he wrote it down, it stopped being true."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 100 plus 10 every year, or 100 plus 5% every year. Which is larger after 10, 20 and 40 years? *(200 against 163, 300 against 265, 500 against 704.)*\n2. **By hand:** births 3.5% and deaths 2%. In how many years does the population double? *(70 ÷ 1.5 = 47 years.)*\n3. **Look it up:** the number of people in the world in 1800, 1900 and 2000. Is that a fixed amount or a percentage?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo trade, no invention that comes from having more people, no difference between rich and poor. In real famines there is often enough food, but people cannot pay for it. Amartya Sen showed that."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Malthus, T. R. (1798). [An Essay on the Principle of Population](https://www.gutenberg.org/etext/4239). J. Johnson, London. Free to read.\n\n**The theory**\n\n- Clark, G. (2007). *A Farewell to Alms*, chapters 2–3. Princeton University Press.\n\n**Going further**\n\n- Our World in Data, [Population growth](https://ourworldindata.org/population-growth). What has happened since.\n- Galor, O. (2011). *Unified Growth Theory*. Princeton University Press. How the world got out of the trap."
   }
  ],
  "questions": [
   {
    "question": "What did Malthus not see coming?",
    "answer": "Two things. Food began to grow by a percentage too, thanks to fertiliser, machines and better crops. And when people became richer they had **fewer** children, not more."
   },
   {
    "question": "So was he wrong?",
    "answer": "For the last two hundred years, yes. There are eight times as many people as in 1800 and a smaller share of them is hungry. Whether it goes on like that, with a limited Earth, is a question people still argue about."
   },
   {
    "question": "Was his advice taken?",
    "answer": "Yes, with cruel results. His reasoning was used to make help for the poor less generous. During the famine in Ireland some said that nature was restoring the balance."
   }
  ],
  "tour": {
   "title": "Malthus: population against food: a short tour",
   "steps": [
    {
     "title": "Malthus: population against food",
     "text": "Population grows geometrically, food only arithmetically, said Malthus in 1798. The model lets both grow and shows how food per person falls until hunger raises deaths and stops the growth: the Malthusian trap.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Malthus (1798) argued that population, when unchecked, grows geometrically (1, 2, 4, 8, …) while the means of subsistence grow at best arithmetically (1, 2, 3, 4, …). Population must therefore be held down by 'positive checks' (famine, disease) or 'preventive checks' (later marriage).",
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
     "ask": "Why does Population [million] change like this?",
     "object": {
      "type": "chart",
      "variable": "population"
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
     "text": "Try these:\n\n1. When does food per person fall to 1, and what happens to growth then?\n2. With twice the food growth, is food per person higher in the long run? Why not?\n3. With fewer births, does the population still hit the food limit?"
    }
   ]
  }
 }
}
