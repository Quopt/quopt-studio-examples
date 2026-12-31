{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "demographic-transition",
 "title": "The demographic transition",
 "version": 1,
 "field": "demography",
 "description": "First death rates fall, thanks to food, hygiene and medicine; birth rates fall a few decades later, as children survive and families choose to have fewer. In between the population booms. The model follows a country through the four stages. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "population"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Notestein, F. W. (1945). Population: the long view. In T. W. Schultz (Ed.), Food for the World (pp. 36–57). University of Chicago Press",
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
      "10",
      "births",
      "deaths",
      "",
      "Population",
      "million",
      "Population"
     ],
     [
      "development",
      "stock",
      "0.01",
      "progress",
      "",
      "",
      "Development",
      "",
      "Development level from 0 to 1 (hygiene, medicine, schooling)"
     ],
     [
      "progress",
      "flow",
      "progress_rate * development * (1 - development)",
      "",
      "",
      "",
      "Development",
      "1/year",
      "Development spreads in an S-curve"
     ],
     [
      "death_rate",
      "aux",
      "high_death - (high_death - low_death) * development",
      "",
      "",
      "",
      "Rates",
      "1/1000/year",
      "Crude death rate"
     ],
     [
      "wanted_birth_rate",
      "aux",
      "low_birth + (high_birth - low_birth) * (death_rate - low_death) / (high_death - low_death)",
      "",
      "",
      "",
      "Rates",
      "1/1000/year",
      "Birth rate that fits current child survival"
     ],
     [
      "birth_rate",
      "aux",
      "DELAY3(wanted_birth_rate, adjustment_time)",
      "",
      "",
      "",
      "Rates",
      "1/1000/year",
      "Crude birth rate: follows survival with a delay"
     ],
     [
      "births",
      "flow",
      "birth_rate / 1000 * population",
      "",
      "",
      "",
      "Population",
      "million/year",
      "Births"
     ],
     [
      "deaths",
      "flow",
      "death_rate / 1000 * population",
      "",
      "",
      "",
      "Population",
      "million/year",
      "Deaths"
     ],
     [
      "natural_growth",
      "aux",
      "(birth_rate - death_rate) / 10",
      "",
      "",
      "",
      "Rates",
      "%/year",
      "Natural growth in % per year"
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
      "high_death",
      35,
      "Death rate before the transition (per 1,000)"
     ],
     [
      "low_death",
      9,
      "Death rate after (per 1,000)"
     ],
     [
      "high_birth",
      38,
      "Birth rate before the transition (per 1,000)"
     ],
     [
      "low_birth",
      10,
      "Birth rate after (per 1,000)"
     ],
     [
      "progress_rate",
      0.05,
      "Speed of development"
     ],
     [
      "adjustment_time",
      40,
      "Years before birth rates follow survival"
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
  "fast_fertility": {
   "of": "constants",
   "title": "Births follow fast (15 years)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "adjustment_time"
     },
     "column": "value",
     "value": 15,
     "was": 40
    }
   ]
  },
  "fast_development": {
   "of": "constants",
   "title": "Fast development",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "progress_rate"
     },
     "column": "value",
     "value": 0.1,
     "was": 0.05
    }
   ]
  }
 },
 "scenarios": {
  "fast_fertility": {
   "title": "Births follow fast (15 years)",
   "variants": [
    "fast_fertility"
   ]
  },
  "fast_development": {
   "title": "Fast development",
   "variants": [
    "fast_development"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "demographic-transition",
  "title": "The demographic transition",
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
     "start": 1750,
     "stop": 2050,
     "dt": 0.25,
     "save_every": 6
    }
   },
   {
    "id": "deathk",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Births minus deaths",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "gap",
     "expr": "birth_rate - death_rate"
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The fastest growth",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "natural_growth",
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
    "title": "Birth and death rates through the transition",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "birth_rate",
      "death_rate",
      "natural_growth"
     ]
    }
   },
   {
    "id": "c_b",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Births per 1,000",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "birth_rate"
     ],
     "type": "line",
     "names": [
      {
       "column": "birth_rate",
       "name": "Births per 1,000"
      }
     ],
     "colours": [
      {
       "name": "birth_rate",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Births a year per 1,000 people"
    }
   },
   {
    "id": "c_g",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Growth, % a year",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "natural_growth"
     ],
     "type": "line",
     "names": [
      {
       "column": "natural_growth",
       "name": "Growth, % a year"
      }
     ],
     "colours": [
      {
       "name": "natural_growth",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Growth of the population, % a year"
    }
   },
   {
    "id": "c_pop",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Inhabitants, millions",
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
       "name": "Inhabitants, millions"
      }
     ],
     "colours": [
      {
       "name": "population",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Inhabitants, millions, per year"
    }
   },
   {
    "id": "c_rates",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Births and deaths",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "birth_rate",
      "death_rate"
     ],
     "type": "lines",
     "names": [
      {
       "column": "birth_rate",
       "name": "Births"
      },
      {
       "column": "death_rate",
       "name": "Deaths"
      }
     ],
     "colours": [
      {
       "name": "birth_rate",
       "colour": "green"
      },
      {
       "name": "death_rate",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Births and deaths a year, per 1,000 people"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The demographic transition (Thompson 1929, Notestein 1945) describes how countries move from high birth and death rates to low ones. Stage 1: both high, slow growth. Stage 2: deaths fall, births stay high, fast growth. Stage 3: births fall too. Stage 4: both low, slow growth again.\n\nIn the model the death rate falls with development, and the birth rate follows the death rate with a delay of a generation, because parents adjust to the survival of their children slowly. The gap between the two drives a population boom that triples or quadruples the population, as in Europe in the 19th century and in Asia and Africa in the 20th.\n\nReferences: Notestein, F. W. (1945). Population: the long view. In T. W. Schultz (Ed.), Food for the World (pp. 36–57). University of Chicago Press; Kirk, D. (1996). Demographic transition theory. Population Studies, 50(3), 361–387; Lee, R. (2003). The demographic transition: three centuries of fundamental change. Journal of Economic Perspectives, 17(4), 167–190\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The demographic transition (Thompson 1929, Notestein 1945) describes how countries move from high birth and death rates to low ones. Stage 1: both high, slow growth. Stage 2: deaths fall, births stay high, fast growth. Stage 3: births fall too. Stage 4: both low, slow growth again.\n\nIn the model the death rate falls with development, and the birth rate follows the death rate with a delay of a generation, because parents adjust to the survival of their children slowly. The gap between the two drives a population boom that triples or quadruples the population, as in Europe in the 19th century and in Asia and Africa in the 20th.",
  "references": [
   "Notestein, F. W. (1945). Population: the long view. In T. W. Schultz (Ed.), Food for the World (pp. 36–57). University of Chicago Press",
   "Kirk, D. (1996). Demographic transition theory. Population Studies, 50(3), 361–387",
   "Lee, R. (2003). The demographic transition: three centuries of fundamental change. Journal of Economic Perspectives, 17(4), 167–190"
  ],
  "exercises": [
   "In which years is natural growth highest? Which stage is that?",
   "By how much does the population grow during the transition?",
   "If birth rates follow in 15 years instead of 40, how much smaller is the final population?"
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
    "id": "adjustment_time",
    "label": "Years until parents have fewer children",
    "cell": {
     "data": "constants",
     "row": {
      "name": "adjustment_time"
     },
     "column": "value"
    },
    "min": 10,
    "max": 80,
    "step": 5,
    "unit": "years",
    "note": "Shorter when girls go to school longer and contraception is available."
   },
   {
    "id": "progress_rate",
    "label": "Speed of the development",
    "cell": {
     "data": "constants",
     "row": {
      "name": "progress_rate"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 0.1,
    "step": 0.005,
    "unit": "",
    "note": "Europe took a century and a half, South Korea forty years. Start value 0.05."
   },
   {
    "id": "low_birth",
    "label": "Births in the end, per 1,000 people",
    "cell": {
     "data": "constants",
     "row": {
      "name": "low_birth"
     },
     "column": "value"
    },
    "min": 6,
    "max": 20,
    "step": 1,
    "unit": "",
    "note": "10 is about a stable population. Start value 10."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why the world is filling up, and why that will end\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn 1750 this country has {{sim.data.population | time = 1750 | decimals 0 | thousands}} million inhabitants. Children die often and parents have many. Then come clean water, better food and vaccines. Fewer children die, but for a long time parents go on having as many. By 2050 there are {{sim.data.population | time = last | decimals 0 | thousands}} million people. Hardly anyone had more children than before.\n\n**What you learn here:** how a population can explode without more births, why that stops by itself, and what decides how large it becomes."
   },
   {
    "type": "chart",
    "step": "c_rates"
   },
   {
    "type": "chart",
    "step": "c_pop"
   },
   {
    "type": "text",
    "text": "The space between the two lines is the growth. First the deaths fall, decades later the births. In between the population multiplies."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe country develops along an S: slowly at first, then fast, and then there is not much left to gain. Two things follow from that:\n\n- **Deaths** fall at once, from {{k_row.high_death | decimals 0 | thousands}} to {{k_row.low_death | decimals 0 | thousands}} per 1,000 people a year.\n- **Births** fall too, but later. Parents only have fewer children when they trust that their children will live. In the model that takes about {{k_row.adjustment_time | decimals 0 | thousands}} years.\n\nEvery year births are added and deaths taken off. That is all. Demographers see four stages: both high, only deaths falling, births falling too, both low."
   },
   {
    "type": "text",
    "text": "## Steer the country through it\n\nPredict first, then move the sliders.\n\n1. Let the parents follow sooner: 10 years. How many people are there in 2050?\n2. Let the development go twice as fast, but leave the parents as they are. Is the growth higher? And the final number?\n3. Set the births in the end to 6, as in Japan or Italy now. What happens to the country after 2000?"
   },
   {
    "type": "sliders",
    "text": "**Inhabitants in 2050:** {{sim.data.population | time = last | decimals 0 | thousands}} million, with your choices **{{sim.data.population | time = last | choices | decimals 0 | thousands}} million**\n\n**Fastest growth, % a year:** {{top.natural_growth | decimals 1 | thousands}}, with your choices **{{top.natural_growth | choices | decimals 1 | thousands}}**\n\n**In the year:** {{top.time | decimals 0}}, with your choices **{{top.time | choices | decimals 0}}**"
   },
   {
    "type": "chart",
    "step": "c_pop"
   },
   {
    "type": "chart",
    "step": "c_g"
   },
   {
    "type": "chart",
    "step": "c_b"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe delay decides. If parents follow within ten years, the population doubles; if it takes seventy years, it becomes eleven times as large. That is why schooling for girls is seen as one of the strongest ways to slow population growth."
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
    "text": "## Work it out yourself\n\n1. **By hand:** births 38 and deaths 20 per 1,000. By how much does the population grow? *(18 per 1,000, 1.8% a year.)*\n2. **By hand:** in how many years does it double then? Divide 70 by the percentage. *(39 years.)*\n3. **Look it up:** births and deaths in Niger, India and Germany. In which stage is each of them?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNobody moves in or out here. The model counts people but not their ages. So population momentum is missing, and in a real country with many old people the deaths would rise again. The numbers are invented."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Notestein, F. W. (1945). Population: the long view. In T. W. Schultz (Ed.), *Food for the World* (pp. 36–57). University of Chicago Press.\n\n**The theory**\n\n- Our World in Data, [Demographic transition](https://ourworldindata.org/demographic-transition). With the curves of real countries.\n\n**Going further**\n\n- Our World in Data, [Population momentum](https://ourworldindata.org/population-momentum).\n- Lee, R. (2003). The demographic transition: three centuries of fundamental change. *Journal of Economic Perspectives*, 17(4), 167–190."
   }
  ],
  "questions": [
   {
    "question": "Where in this story is the world now?",
    "answer": "In stages three and four. The average number of children per woman has gone from five in 1960 to about 2.3 now. The growth was fastest around 1965, at more than 2% a year, and is now below 1%."
   },
   {
    "question": "Then why are there still more people every year?",
    "answer": "Because there are many young people. Even if every couple has only two children, the population goes on growing until those large groups are old. That is called **population momentum**."
   },
   {
    "question": "Does the birth rate stop falling at two children?",
    "answer": "No. In many countries it is now well below that, in South Korea below one. The theory of the four stages did not foresee that."
   }
  ],
  "tour": {
   "title": "The demographic transition: a short tour",
   "steps": [
    {
     "title": "The demographic transition",
     "text": "First death rates fall, thanks to food, hygiene and medicine; birth rates fall a few decades later, as children survive and families choose to have fewer. In between the population booms. The model follows a country through the four stages.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The demographic transition (Thompson 1929, Notestein 1945) describes how countries move from high birth and death rates to low ones. Stage 1: both high, slow growth. Stage 2: deaths fall, births stay high, fast growth. Stage 3: births fall too. Stage 4: both low, slow growth again.",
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
     "text": "Try these:\n\n1. In which years is natural growth highest? Which stage is that?\n2. By how much does the population grow during the transition?\n3. If birth rates follow in 15 years instead of 40, how much smaller is the final population?"
    }
   ]
  }
 }
}
