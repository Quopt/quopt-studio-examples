{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "life-table",
 "title": "A life table from Gompertz's law of mortality",
 "version": 1,
 "field": "demography",
 "description": "Follow 100,000 newborns as they age. The death rate rises exponentially with age, as Gompertz found in 1825. The model builds the survivors column of a life table and computes life expectancy at birth. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "survivors"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Gompertz, B. (1825). On the nature of the function expressive of the law of human mortality. Philosophical Transactions of the Royal Society, 115, 513–583",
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
      "survivors",
      "stock",
      "100000",
      "",
      "deaths",
      "",
      "Life table",
      "persons",
      "l(x): survivors at age x out of 100,000 born"
     ],
     [
      "person_years",
      "stock",
      "0",
      "living",
      "",
      "",
      "Life table",
      "person-years",
      "Person-years lived up to age x"
     ],
     [
      "force_of_mortality",
      "aux",
      "makeham + gompertz_a * EXP(gompertz_b * TIME)",
      "",
      "",
      "",
      "Life table",
      "1/year",
      "μ(x) = c + a·e^(b·x)"
     ],
     [
      "deaths",
      "flow",
      "force_of_mortality * survivors",
      "",
      "",
      "",
      "Life table",
      "persons/year",
      "d(x): deaths at age x"
     ],
     [
      "living",
      "flow",
      "survivors",
      "",
      "",
      "",
      "Life table",
      "person-years/year",
      "Everyone alive adds a year of life"
     ],
     [
      "life_expectancy_at_birth",
      "aux",
      "person_years / 100000",
      "",
      "",
      "",
      "Life table",
      "years",
      "Person-years so far per newborn: e₀ at the end"
     ],
     [
      "survival",
      "aux",
      "survivors / 100000",
      "",
      "",
      "",
      "Life table",
      "",
      "Chance to survive to age x"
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
      "gompertz_a",
      2e-05,
      "Gompertz a: mortality level at age 0"
     ],
     [
      "gompertz_b",
      0.1,
      "Gompertz b: rise per year of age (doubling every ln2/b years)"
     ],
     [
      "makeham",
      5e-05,
      "Makeham c: deaths unrelated to age"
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
  "1900": {
   "of": "constants",
   "title": "Mortality of around 1900",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "gompertz_a"
     },
     "column": "value",
     "value": 0.0002,
     "was": 2e-05
    },
    {
     "match": {
      "name": "makeham"
     },
     "column": "value",
     "value": 0.006,
     "was": 5e-05
    }
   ]
  },
  "slower_ageing": {
   "of": "constants",
   "title": "Slower ageing (b = 0.09)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "gompertz_b"
     },
     "column": "value",
     "value": 0.09,
     "was": 0.1
    }
   ]
  }
 },
 "scenarios": {
  "1900": {
   "title": "Mortality of around 1900",
   "variants": [
    "1900"
   ]
  },
  "slower_ageing": {
   "title": "Slower ageing (b = 0.09)",
   "variants": [
    "slower_ageing"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "life-table",
  "title": "A life table from Gompertz's law of mortality",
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
     "stop": 110,
     "dt": 0.1,
     "save_every": 6
    }
   },
   {
    "id": "c_l",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Still alive",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "survivors"
     ],
     "type": "area",
     "names": [
      {
       "column": "survivors",
       "name": "Still alive"
      }
     ],
     "colours": [
      {
       "name": "survivors",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Still alive, out of 100,000, by age"
    }
   },
   {
    "id": "halfway_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Half are still alive until",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "age",
     "expr": "time if survivors < 50000 else 0 / 0"
    }
   },
   {
    "id": "halfway",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Half are still alive until: the first moment",
    "inputs": {
     "data": "halfway_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "age",
       "name": "age"
      }
     ]
    }
   },
   {
    "id": "per_age",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Deaths in per cent of all born",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "deaths_pct",
     "expr": "deaths / 1000"
    }
   },
   {
    "id": "c_d",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Die at this age, %",
    "inputs": {
     "data": "per_age.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "deaths_pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "deaths_pct",
       "name": "Die at this age, %"
      }
     ],
     "colours": [
      {
       "name": "deaths_pct",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Share of all people who die at this age, %"
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The age at which most people die",
    "inputs": {
     "data": "per_age.data"
    },
    "params": {
     "order_by": "deaths",
     "n": 1
    }
   },
   {
    "id": "risk",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Risk of dying within a year, per cent",
    "inputs": {
     "data": "per_age.data"
    },
    "params": {
     "name": "risk_pct",
     "expr": "100 * force_of_mortality"
    }
   },
   {
    "id": "to90",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Up to 90 years",
    "inputs": {
     "data": "risk.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": "<=",
       "value": 90
      }
     ]
    }
   },
   {
    "id": "c_r",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Risk of dying within a year, %",
    "inputs": {
     "data": "to90.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "risk_pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "risk_pct",
       "name": "Risk of dying within a year, %"
      }
     ],
     "colours": [
      {
       "name": "risk_pct",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Risk of dying within a year, %, by age (up to 90)"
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
    "title": "Survivors by age",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "survival",
      "force_of_mortality"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Gompertz (1825) found that adult mortality rises exponentially with age: the force of mortality μ(x) = a·e^(b·x), doubling about every seven years (b ≈ 0.1). Makeham (1860) added a constant c for deaths unrelated to age: μ(x) = c + a·e^(b·x).\n\nA life table follows a cohort: l(x) survivors at age x, d(x) deaths, and the person-years lived. Life expectancy at birth e₀ is the total person-years divided by the starting cohort. With a = 0.00002, b = 0.1 and c = 0.00005 the model gives a life expectancy of around 80, close to Western Europe today. Infant mortality is left out. Time in the model is age.\n\nReferences: Gompertz, B. (1825). On the nature of the function expressive of the law of human mortality. Philosophical Transactions of the Royal Society, 115, 513–583; Makeham, W. M. (1860). On the law of mortality and the construction of annuity tables. Journal of the Institute of Actuaries, 8, 301–310; Preston, S. H., Heuveline, P., & Guillot, M. (2001). Demography: Measuring and Modeling Population Processes, ch. 3. Blackwell\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Gompertz (1825) found that adult mortality rises exponentially with age: the force of mortality μ(x) = a·e^(b·x), doubling about every seven years (b ≈ 0.1). Makeham (1860) added a constant c for deaths unrelated to age: μ(x) = c + a·e^(b·x).\n\nA life table follows a cohort: l(x) survivors at age x, d(x) deaths, and the person-years lived. Life expectancy at birth e₀ is the total person-years divided by the starting cohort. With a = 0.00002, b = 0.1 and c = 0.00005 the model gives a life expectancy of around 80, close to Western Europe today. Infant mortality is left out. Time in the model is age.",
  "references": [
   "Gompertz, B. (1825). On the nature of the function expressive of the law of human mortality. Philosophical Transactions of the Royal Society, 115, 513–583",
   "Makeham, W. M. (1860). On the law of mortality and the construction of annuity tables. Journal of the Institute of Actuaries, 8, 301–310",
   "Preston, S. H., Heuveline, P., & Guillot, M. (2001). Demography: Measuring and Modeling Population Processes, ch. 3. Blackwell"
  ],
  "exercises": [
   "What is the life expectancy at birth (life_expectancy_at_birth at age 110)?",
   "At which age are half the newborns still alive (the median age at death)?",
   "With mortality of around 1900, how much lower is the life expectancy?"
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
    "id": "gompertz_a",
    "label": "Level of the ageing risk",
    "cell": {
     "data": "constants",
     "row": {
      "name": "gompertz_a"
     },
     "column": "value"
    },
    "min": 5e-06,
    "max": 0.0002,
    "step": 5e-06,
    "unit": "",
    "note": "Start value 0.00002. Half of it is about seven years younger in body."
   },
   {
    "id": "gompertz_b",
    "label": "How fast ageing goes",
    "cell": {
     "data": "constants",
     "row": {
      "name": "gompertz_b"
     },
     "column": "value"
    },
    "min": 0.08,
    "max": 0.12,
    "step": 0.002,
    "unit": "a year",
    "note": "Start value 0.1. Smaller: the risk doubles less often."
   },
   {
    "id": "makeham",
    "label": "Fixed risk, whatever your age",
    "cell": {
     "data": "constants",
     "row": {
      "name": "makeham"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.01,
    "step": 5e-05,
    "unit": "a year",
    "note": "Start value 0.00005. In a time of war or epidemics much larger."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How old will you get?\n\n*This example was made with AI. It is for educational purposes only.*\n\nTake a hundred thousand babies and follow them until the last one has died. On average they live to be {{sim.data.life_expectancy_at_birth | time = last | decimals 0 | thousands}}. But most of them do not die around that age: half of them live beyond {{halfway.age | decimals 0 | thousands}}. In 1825 Benjamin Gompertz, who worked for an insurance company, found a law in this that still holds.\n\n**What you learn here:** what life expectancy really says, how fast the risk of dying rises with age, and why curing one disease helps so little."
   },
   {
    "type": "chart",
    "step": "c_l"
   },
   {
    "type": "chart",
    "step": "c_d"
   },
   {
    "type": "text",
    "text": "Look at the second chart. Most people die around {{top.time | decimals 0 | thousands}}, later than the average. Those who die young pull the average down."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe risk of dying has two parts:\n\n- **A small fixed risk** at every age, such as an accident.\n- **Ageing.** That risk grows by the same percentage every year. It starts tiny but doubles about every seven years. At 80 it is a hundred times larger than at 34.\n\nThis is Gompertz's law. The model goes through life from 0 to 110 and takes away each time those who die. If you add up all the years everyone lived and divide by the number of babies, you have the **life expectancy**."
   },
   {
    "type": "text",
    "text": "## Make people live longer\n\nPredict first, then move the sliders.\n\n1. Halve the ageing risk at every age: 0.00001. That is as if you could cure half of all diseases. How many years do you gain?\n2. Take away all accidents: 0. How much does that give?\n3. Slow ageing itself down by a tenth: 0.09. Compare that with the first question."
   },
   {
    "type": "sliders",
    "text": "**Life expectancy at birth:** {{sim.data.life_expectancy_at_birth | time = last | decimals 1 | thousands}} years, with your choices **{{sim.data.life_expectancy_at_birth | time = last | choices | decimals 1 | thousands}} years**\n\n**Half reach at least:** {{halfway.age | decimals 0 | thousands}} years, with your choices **{{halfway.age | choices | decimals 0 | thousands}} years**\n\n**Most deaths at age:** {{top.time | decimals 0 | thousands}}, with your choices **{{top.time | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_l"
   },
   {
    "type": "chart",
    "step": "c_d"
   },
   {
    "type": "chart",
    "step": "c_r"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nHalving all diseases gives only about seven years. That is because the risk doubles every seven years: you reach the same risk seven years later. Whoever cures one disease dies of another a little later. Slowing down ageing by only a tenth yields more than that."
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
    "text": "## Work it out yourself\n\n1. **By hand:** in how many years does a risk that grows by 10% a year double? *(0.693 ÷ 0.1 = 6.9 years.)*\n2. **By hand:** four people die at 2, 75, 83 and 90. What is the average? And the middle? *(62.5 and 79.)*\n3. **Look it up:** what is the life expectancy in your country for someone who is already 65?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nBabies have a higher risk than children of ten, and young men a higher one than young women. That is missing here. The model has one kind of people, while rich and poor often differ by more than five years."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Gompertz, B. (1825). On the nature of the function expressive of the law of human mortality. *Philosophical Transactions of the Royal Society*, 115, 513–583.\n- Makeham, W. M. (1860). On the law of mortality and the construction of annuity tables. *Journal of the Institute of Actuaries*, 8, 301–310. He added the fixed risk.\n\n**The theory**\n\n- Our World in Data, [Life expectancy: how is it calculated and how should it be interpreted?](https://ourworldindata.org/life-expectancy-how-is-it-calculated-and-how-should-it-be-interpreted).\n\n**Going further**\n\n- Preston, S. H., Heuveline, P., & Guillot, M. (2001). *Demography: Measuring and Modeling Population Processes*, chapter 3. Blackwell."
   }
  ],
  "questions": [
   {
    "question": "A baby born now is expected to reach 81. Is that so?",
    "answer": "No, that is a common mistake. The figure uses the risks of **this** year for a whole life. If health care keeps improving, that baby will live longer. If things get worse, shorter."
   },
   {
    "question": "In 1850 the life expectancy was 40. Were people old at 40?",
    "answer": "No. Very many children died before their fifth birthday, and that pulls the average down. Whoever reached 20 usually lived to be about 60."
   },
   {
    "question": "Is there a maximum age?",
    "answer": "Nobody knows. The oldest person whose age is certain is Jeanne Calment: 122 years. At very high ages the risk seems to rise more slowly, but there are few data."
   }
  ],
  "tour": {
   "title": "A life table from Gompertz's law of mortality: a short tour",
   "steps": [
    {
     "title": "A life table from Gompertz's law of mortality",
     "text": "Follow 100,000 newborns as they age. The death rate rises exponentially with age, as Gompertz found in 1825. The model builds the survivors column of a life table and computes life expectancy at birth.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Gompertz (1825) found that adult mortality rises exponentially with age: the force of mortality μ(x) = a·e^(b·x), doubling about every seven years (b ≈ 0.1). Makeham (1860) added a constant c for deaths unrelated to age: μ(x) = c + a·e^(b·x).",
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
     "ask": "Why does l(x): survivors at age x out of 100,000 born [persons] change like this?",
     "object": {
      "type": "chart",
      "variable": "survivors"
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
     "text": "Try these:\n\n1. What is the life expectancy at birth (life_expectancy_at_birth at age 110)?\n2. At which age are half the newborns still alive (the median age at death)?\n3. With mortality of around 1900, how much lower is the life expectancy?"
    }
   ]
  }
 }
}
