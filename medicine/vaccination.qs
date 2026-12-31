{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "vaccination",
 "title": "Vaccination and herd immunity",
 "version": 1,
 "field": "medicine",
 "description": "A measles-like infection spreads through a town where part of the children are vaccinated at birth. Over fifty years: Above the herd immunity threshold the infection cannot take hold; below it, it comes back in waves. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "infectious"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 5 (vaccination)",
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
      "susceptible",
      "stock",
      "population * 0.1",
      "births_susceptible",
      "infection,deaths_s",
      "",
      "Population",
      "people",
      "Susceptible"
     ],
     [
      "exposed",
      "stock",
      "10",
      "infection",
      "onset,deaths_e",
      "",
      "Population",
      "people",
      "Exposed, not yet infectious"
     ],
     [
      "infectious",
      "stock",
      "10",
      "onset",
      "recovery,deaths_i",
      "",
      "Population",
      "people",
      "Infectious"
     ],
     [
      "immune",
      "stock",
      "population * 0.9 - 20",
      "births_vaccinated,recovery",
      "deaths_r",
      "",
      "Population",
      "people",
      "Immune by infection or vaccine"
     ],
     [
      "births_susceptible",
      "flow",
      "birth_rate * population * (1 - coverage)",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Births without vaccination"
     ],
     [
      "births_vaccinated",
      "flow",
      "birth_rate * population * coverage",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Births, vaccinated"
     ],
     [
      "infection",
      "flow",
      "r0 / infectious_days * susceptible * infectious / population",
      "",
      "",
      "",
      "Population",
      "people/day",
      "New infections"
     ],
     [
      "onset",
      "flow",
      "exposed / latent_days",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Becoming infectious"
     ],
     [
      "recovery",
      "flow",
      "infectious / infectious_days",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Recoveries"
     ],
     [
      "deaths_s",
      "flow",
      "birth_rate * susceptible",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Deaths among susceptible"
     ],
     [
      "deaths_e",
      "flow",
      "birth_rate * exposed",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Deaths among exposed"
     ],
     [
      "deaths_i",
      "flow",
      "birth_rate * infectious",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Deaths among infectious"
     ],
     [
      "deaths_r",
      "flow",
      "birth_rate * immune",
      "",
      "",
      "",
      "Population",
      "people/day",
      "Deaths among immune"
     ],
     [
      "herd_threshold",
      "aux",
      "1 - 1 / r0",
      "",
      "",
      "",
      "Parameters",
      "",
      "Herd immunity threshold 1 − 1/R₀"
     ],
     [
      "susceptible_share",
      "aux",
      "susceptible / population",
      "",
      "",
      "",
      "Population",
      "",
      "Share susceptible"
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
      "population",
      100000,
      "People in the town"
     ],
     [
      "r0",
      15,
      "Basic reproduction number (measles-like)"
     ],
     [
      "latent_days",
      8,
      "Days infected but not yet infectious"
     ],
     [
      "infectious_days",
      7,
      "Days infectious"
     ],
     [
      "birth_rate",
      8.2e-05,
      "Births (and deaths) per person per day, about 3 % a year"
     ],
     [
      "coverage",
      0.85,
      "Share of newborns vaccinated"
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
  "high_coverage": {
   "of": "constants",
   "title": "95 % coverage",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "coverage"
     },
     "column": "value",
     "value": 0.95,
     "was": 0.85
    }
   ]
  },
  "no_vaccine": {
   "of": "constants",
   "title": "No vaccination",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "coverage"
     },
     "column": "value",
     "value": 0,
     "was": 0.85
    }
   ]
  }
 },
 "scenarios": {
  "high_coverage": {
   "title": "95 % coverage",
   "variants": [
    "high_coverage"
   ]
  },
  "no_vaccine": {
   "title": "No vaccination",
   "variants": [
    "no_vaccine"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "vaccination",
  "title": "Vaccination and herd immunity",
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
     "stop": 18250,
     "dt": 0.5,
     "save_every": 182
    }
   },
   {
    "id": "late",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After the first five years",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">=",
       "value": 1825
      },
      {
       "column": "time",
       "op": "<=",
       "value": 18250
      }
     ]
    }
   },
   {
    "id": "late_mean",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Average after the first five years",
    "inputs": {
     "data": "late.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "infection",
       "name": "a_day"
      }
     ]
    }
   },
   {
    "id": "late_year",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Infections a year",
    "inputs": {
     "data": "late_mean.data"
    },
    "params": {
     "name": "a_year",
     "expr": "a_day * 365"
    }
   },
   {
    "id": "yr",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Years instead of days",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "year",
     "expr": "time / 365"
    }
   },
   {
    "id": "c_s",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Share not immune",
    "inputs": {
     "data": "yr.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "susceptible_share"
     ],
     "type": "line",
     "names": [
      {
       "column": "susceptible_share",
       "name": "Share not immune"
      }
     ],
     "colours": [
      {
       "name": "susceptible_share",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Share of the town that is not immune, per year"
    }
   },
   {
    "id": "c_i",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People with measles",
    "inputs": {
     "data": "yr.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "infectious"
     ],
     "type": "area",
     "names": [
      {
       "column": "infectious",
       "name": "People with measles"
      }
     ],
     "colours": [
      {
       "name": "infectious",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "People with measles at the same moment, per year"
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
    "title": "Infections over 50 years",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "infectious",
      "susceptible_share",
      "herd_threshold"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The SEIR model adds an Exposed stage (infected, not yet infectious) and births and deaths, so new susceptible people keep arriving and the infection can become endemic.\n\nIf a share v of newborns is immune, the infection dies out when R₀·(1 − v) < 1: the herd immunity threshold v_c = 1 − 1/R₀. For measles (R₀ about 15) that is 93 %, which is why high coverage matters. Below the threshold the infection returns in damped waves as susceptible people pile up between epidemics.\n\nReferences: Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 5 (vaccination); Fine, P., Eames, K., & Heymann, D. L. (2011). Herd immunity: a rough guide. Clinical Infectious Diseases, 52(7), 911–916; Vynnycky, E., & White, R. G. (2010). An Introduction to Infectious Disease Modelling. Oxford University Press, ch. 5\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "The SEIR model adds an Exposed stage (infected, not yet infectious) and births and deaths, so new susceptible people keep arriving and the infection can become endemic.\n\nIf a share v of newborns is immune, the infection dies out when R₀·(1 − v) < 1: the herd immunity threshold v_c = 1 − 1/R₀. For measles (R₀ about 15) that is 93 %, which is why high coverage matters. Below the threshold the infection returns in damped waves as susceptible people pile up between epidemics.",
  "references": [
   "Anderson, R. M., & May, R. M. (1991). Infectious Diseases of Humans: Dynamics and Control. Oxford University Press, ch. 5 (vaccination)",
   "Fine, P., Eames, K., & Heymann, D. L. (2011). Herd immunity: a rough guide. Clinical Infectious Diseases, 52(7), 911–916",
   "Vynnycky, E., & White, R. G. (2010). An Introduction to Infectious Disease Modelling. Oxford University Press, ch. 5"
  ],
  "exercises": [
   "With 85 % coverage, how many years lie between the epidemics?",
   "With 95 % coverage, does the infection die out? Compare with the threshold 1 − 1/R₀.",
   "Without vaccination, what share of the town is susceptible between epidemics?"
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
    "id": "coverage",
    "label": "Share of newborns vaccinated",
    "cell": {
     "data": "constants",
     "row": {
      "name": "coverage"
     },
     "column": "value"
    },
    "min": 0,
    "max": 1,
    "step": 0.01,
    "unit": "",
    "note": "0.85 is 85 in 100.",
    "min_text": "none",
    "max_text": "all"
   },
   {
    "id": "r0",
    "label": "People one patient infects (R₀)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "r0"
     },
     "column": "value"
    },
    "min": 2,
    "max": 18,
    "step": 1,
    "unit": "",
    "note": "Measles 12 to 18, polio 5 to 7, flu less than 2."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Protecting those who are not vaccinated\n\n*This example was made with AI. It is for educational purposes only.*\n\nMeasles spreads faster than almost any other disease: one patient infects {{k_row.r0 | decimals 0 | thousands}} others when nobody is immune. In this town {{k_row.coverage | percent | decimals 0 | thousands}} of the newborns are vaccinated. That sounds like plenty. Yet the disease keeps coming back. How many are enough?\n\n**What you learn here:** what herd immunity is, how to work out how many people must be vaccinated, and why diseases come in waves."
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "chart",
    "step": "c_s"
   },
   {
    "type": "text",
    "text": "Look at both charts together. The share without protection creeps up year after year. Then a wave comes, and it drops."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nPeople go through four groups: not immune, infected but not yet infectious ({{k_row.latent_days | decimals 0 | thousands}} days), infectious ({{k_row.infectious_days | decimals 0 | thousands}} days) and immune. Every day children are born. Part of them are vaccinated and are immune at once. The others join the group that can get it.\n\nA patient infects {{k_row.r0 | decimals 0 | thousands}} people if nobody is immune. If a share v is immune, only the rest can catch it: {{k_row.r0 | decimals 0 | thousands}} × (1 − v). The disease dies out when that is less than 1. So you need at least\n\n**v = 1 − 1 ÷ R₀** = {{sim.data.herd_threshold | time = last | percent | decimals 0 | thousands}}\n\nAbove that border the disease finds too few people to go on. Then babies and ill people who cannot be vaccinated are protected as well. This is called **herd immunity**."
   },
   {
    "type": "text",
    "text": "## Find the border\n\nPredict first, then move the sliders.\n\n1. Raise the share step by step. Above which value do the waves stay away?\n2. Set it to 0. How many infections a year are there now?\n3. Take a disease with R₀ = 5. How many must be vaccinated now? Work it out first, then test it."
   },
   {
    "type": "sliders",
    "text": "**Needed for herd immunity:** {{sim.data.herd_threshold | time = last | percent | decimals 0 | thousands}}, with your choices **{{sim.data.herd_threshold | time = last | choices | percent | decimals 0 | thousands}}**\n\n**Infections a year, on average after the first five years:** {{late_year.a_year | decimals 0 | thousands}}, with your choices **{{late_year.a_year | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "chart",
    "step": "c_s"
   },
   {
    "type": "text",
    "text": "The first wave is there with every choice. At the start 10% of the town is not immune, and vaccinating newborns does not change that."
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nBelow the border every step helps a little: about as many infections fewer as there are extra children vaccinated. The disease becomes rarer but it stays. Above the border it disappears, also for those who are not vaccinated. That is why health services worry when the share drops from 95% to 90%."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the border for polio, with R₀ = 6. *(1 − 1 ÷ 6 = 83%.)*\n2. **By hand:** the vaccine works in 97 out of 100 children. Which share must be vaccinated to reach 93% immune? *(0.93 ÷ 0.97 = 96%.)*\n3. **Look it up:** what is the measles vaccination rate where you live? Is it above the border?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEveryone meets everyone here, whatever their age. The vaccine always works and for ever. In the model a fraction of a patient can also exist, so that the disease can smoulder and return; in a real town it would die out and have to be brought in again. The number of births is also high, about 3% a year."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Anderson, R. M., & May, R. M. (1985). Vaccination and herd immunity to infectious diseases. *Nature*, [318, 323–329](https://www.doi.org/10.1038/318323A0).\n\n**The theory**\n\n- Fine, P., Eames, K., & Heymann, D. L. (2011). [Herd immunity: a rough guide](https://pubmed.ncbi.nlm.nih.gov/21427399/). *Clinical Infectious Diseases*, 52(7), 911–916.\n\n**Going further**\n\n- Our World in Data, [Vaccination](https://ourworldindata.org/vaccination). The figures per country.\n- Our World in Data, [Measles vaccines save lives](https://ourworldindata.org/measles-vaccines-save-lives)."
   }
  ],
  "questions": [
   {
    "question": "Why does measles come in waves?",
    "answer": "After a wave almost everybody is immune. Then children are born who are not. Only when there are enough of them can the disease spread again. Before there was a vaccine, big cities had a measles year every other year."
   },
   {
    "question": "If the others are vaccinated, does my child need it?",
    "answer": "If everyone thinks so, the share drops and the disease comes back. The protection exists only as long as enough people take part."
   },
   {
    "question": "Does the border hold everywhere?",
    "answer": "No. People who are not vaccinated often live close together or go to the same school. There the share is much lower than the average, and that is where outbreaks start."
   }
  ],
  "tour": {
   "title": "Vaccination and herd immunity: a short tour",
   "steps": [
    {
     "title": "Vaccination and herd immunity",
     "text": "A measles-like infection spreads through a town where part of the children are vaccinated at birth. Over fifty years: Above the herd immunity threshold the infection cannot take hold; below it, it comes back in waves.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The SEIR model adds an Exposed stage (infected, not yet infectious) and births and deaths, so new susceptible people keep arriving and the infection can become endemic.",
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
     "ask": "Why does Infectious [people] change like this?",
     "object": {
      "type": "chart",
      "variable": "infectious"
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
     "text": "Try these:\n\n1. With 85 % coverage, how many years lie between the epidemics?\n2. With 95 % coverage, does the infection die out? Compare with the threshold 1 − 1/R₀.\n3. Without vaccination, what share of the town is susceptible between epidemics?"
    }
   ]
  }
 }
}
