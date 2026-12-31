{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "snow-cholera",
 "title": "John Snow's Grand Experiment: cholera and drinking water",
 "version": 1,
 "field": "medicine",
 "description": "In 1854 two water companies supplied the same London streets: one drew water from the Thames below the sewage outlets, the other upstream. Snow counted cholera deaths per 10,000 houses: 315 against 37. It was a founding study of epidemiology. This example was made with AI. It is for educational purposes only.",
 "data": {
  "houses": {
   "title": "Houses and cholera deaths by water supply",
   "description": "Houses supplied and cholera deaths in the first seven weeks of the 1854 epidemic, by water company (Snow 1855, table IX).",
   "attribution": "Snow (1855), On the Mode of Communication of Cholera (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "supply",
     "houses",
     "deaths"
    ],
    "rows": [
     [
      "Southwark & Vauxhall",
      40046,
      1263
     ],
     [
      "Lambeth",
      26107,
      98
     ],
     [
      "Rest of London",
      256423,
      1422
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choice",
   "description": "The share of the Southwark & Vauxhall houses that get the cleaner water.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "switched",
      0
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "snow-cholera",
  "title": "John Snow's Grand Experiment: cholera and drinking water",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "houses"
    }
   },
   {
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choice",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choice in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "with_choice",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The houses with your choice",
    "inputs": {
     "left": "src.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "whatif",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Deaths after your choice",
    "inputs": {
     "data": "with_choice.data"
    },
    "params": {
     "name": "deaths_then",
     "expr": "deaths * (1 - switched / 100) + houses * switched / 100 * 98 / 26107 if supply == 'Southwark & Vauxhall' else deaths"
    }
   },
   {
    "id": "both",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Only the two companies",
    "inputs": {
     "data": "whatif.data"
    },
    "params": {
     "where": [
      {
       "column": "supply",
       "op": "!=",
       "value": "Rest of London"
      }
     ]
    }
   },
   {
    "id": "sum",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Deaths with both companies",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "deaths_then",
       "name": "deaths"
      }
     ]
    }
   },
   {
    "id": "rate",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Deaths per 10,000 houses",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "deaths_per_10000",
     "expr": "round(10000 * deaths / houses)"
    }
   },
   {
    "id": "rr",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Risk relative to Lambeth",
    "inputs": {
     "data": "rate.data"
    },
    "params": {
     "name": "relative_risk",
     "expr": "round(deaths_per_10000 / 37.5, 1)"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Cholera deaths per 10,000 houses",
    "inputs": {
     "data": "rr.data"
    },
    "params": {
     "x": "supply",
     "primary": [
      "deaths_per_10000"
     ],
     "type": "bar"
    }
   },
   {
    "id": "c_deaths",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Deaths",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "x": "supply",
     "primary": [
      "deaths_then"
     ],
     "type": "bar",
     "names": [
      {
       "column": "deaths_then",
       "name": "Deaths"
      }
     ],
     "colours": [
      {
       "name": "deaths_then",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Deaths per company"
    }
   },
   {
    "id": "c_rate",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Deaths per 10,000 houses",
    "inputs": {
     "data": "rr.data"
    },
    "params": {
     "x": "supply",
     "primary": [
      "deaths_per_10000"
     ],
     "type": "bar",
     "names": [
      {
       "column": "deaths_per_10000",
       "name": "Deaths per 10,000 houses"
      }
     ],
     "colours": [
      {
       "name": "deaths_per_10000",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Deaths from cholera per 10,000 houses, first seven weeks of the epidemic"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Most physicians of the time believed cholera spread through bad air (miasma). Snow (1855) argued it spread through water contaminated with sewage. In south London the Southwark & Vauxhall company and the Lambeth company served houses mixed in the same streets, so the people were alike in everything but their water: a 'natural experiment'.\n\nLambeth had moved its intake upstream in 1852. In the first seven weeks of the 1854 epidemic, houses on Southwark & Vauxhall water had about 8.5 times the death rate of houses on Lambeth water. The relative risk, and the design of comparing otherwise similar groups, are still the core of epidemiology.\n\nReferences: Snow, J. (1855). On the Mode of Communication of Cholera (2nd ed.), table IX. John Churchill, London; Freedman, D. A. (1991). Statistical models and shoe leather. Sociological Methodology, 21, 291–313; Rothman, K. J. (2012). Epidemiology: An Introduction (2nd ed.), ch. 1. Oxford University Press\n\nData: Snow (1855), table IX; public domain.",
  "theory": "Most physicians of the time believed cholera spread through bad air (miasma). Snow (1855) argued it spread through water contaminated with sewage. In south London the Southwark & Vauxhall company and the Lambeth company served houses mixed in the same streets, so the people were alike in everything but their water: a 'natural experiment'.\n\nLambeth had moved its intake upstream in 1852. In the first seven weeks of the 1854 epidemic, houses on Southwark & Vauxhall water had about 8.5 times the death rate of houses on Lambeth water. The relative risk, and the design of comparing otherwise similar groups, are still the core of epidemiology.",
  "references": [
   "Snow, J. (1855). On the Mode of Communication of Cholera (2nd ed.), table IX. John Churchill, London",
   "Freedman, D. A. (1991). Statistical models and shoe leather. Sociological Methodology, 21, 291–313",
   "Rothman, K. J. (2012). Epidemiology: An Introduction (2nd ed.), ch. 1. Oxford University Press"
  ],
  "exercises": [
   "Compute the relative risk of Southwark & Vauxhall against Lambeth.",
   "Why was it important that both companies supplied houses in the same streets?",
   "What other explanation could a believer in miasma have offered, and how does the design rule it out?"
  ],
  "data": "Snow (1855), table IX; public domain."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "switched",
    "label": "Houses that change to the cleaner water",
    "cell": {
     "data": "choices",
     "row": {
      "name": "switched"
     },
     "column": "value"
    },
    "min": 0,
    "max": 100,
    "step": 5,
    "unit": "%",
    "note": "Of the houses of Southwark & Vauxhall. We assume that they then get the death rate of the Lambeth houses."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The doctor who followed the water\n\n*This example was made with AI. It is for educational purposes only.*\n\nLondon, 1854. Cholera kills hundreds of people a week. Bad air, say the doctors. John Snow does not believe it. He thinks it is in the water. In the south of the city two companies supply the same streets, sometimes house by house. One takes its water from the Thames where the sewers empty, the other from further upstream. Snow goes from door to door to ask who has which water.\n\n**What you learn here:** how you find a cause without doing an experiment, and why you must compare rates and not numbers."
   },
   {
    "type": "chart",
    "step": "c_rate"
   },
   {
    "type": "text",
    "text": "In houses with water from **Southwark & Vauxhall** {{c_rate.series.deaths_per_10000 | supply = Southwark & Vauxhall | decimals 0 | thousands}} people died per 10,000 houses. With **Lambeth** water {{c_rate.series.deaths_per_10000 | supply = Lambeth | decimals 0 | thousands}}. That is about {{c_rate.series.relative_risk | supply = Southwark & Vauxhall | decimals 1 | thousands}} times as many."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nSnow counted {{whatif.data.deaths | supply = Southwark & Vauxhall | decimals 0 | thousands}} deaths with one company and {{whatif.data.deaths | supply = Lambeth | decimals 0 | thousands}} with the other. You may not compare those numbers just like that, because one company supplied more houses. So you divide:\n\n**rate = deaths ÷ houses × 10,000**\n\nDivide one rate by the other and you have the **relative risk**: how many times larger the danger is.\n\nThe strength is in the comparison. Rich and poor, large and small houses, the same streets and the same air: it was all mixed. Only the water was different. Nobody had planned that. This is called a **natural experiment**."
   },
   {
    "type": "text",
    "text": "## What if London had acted?\n\nPredict first, then move the sliders.\n\n1. How many people would still have died if half of the houses had changed?\n2. And if all had changed? Do any deaths remain?\n3. Which assumption do you make here? What could go wrong with it?"
   },
   {
    "type": "sliders",
    "text": "**Deaths with both companies together:** {{sum.deaths | decimals 0 | thousands}}, with your choices **{{sum.deaths | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_deaths"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith cleaner water for all houses about nine in ten of the deaths would not have happened. The model does assume that the water is the only cause of the difference. Snow's comparison makes that likely, but it is no proof."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the rate of the rest of London. *(1,422 ÷ 256,423 × 10,000 = 55.)*\n2. **By hand:** 1,263 deaths. How many would you expect at the rate of Lambeth? *(40,046 × 98 ÷ 26,107 = 150.)*\n3. **Think:** the rest of London had 1,422 deaths, more than Southwark & Vauxhall. Why is that not a reason to worry more about the rest?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThese are counts per house and not per person, and nobody knows exactly how many people lived in each. Snow also had to rely on what people told him, or on a test of the salt in their water."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Snow, J. (1855). *On the Mode of Communication of Cholera* (2nd ed.), table IX. John Churchill, London.\n\n**The theory**\n\n- UCLA, [The grand experiment](https://epi-snow.ph.ucla.edu/Stream3_GrandExperiment_a.html). The whole story, with maps.\n- UCLA, [The Broad Street pump](https://epi-snow.ph.ucla.edu/Stream2_BSPoutbreak_a.html).\n\n**Going further**\n\n- Freedman, D. A. (1991). Statistical models and shoe leather. *Sociological Methodology*, 21, 291–313. Why walking from door to door beats clever formulas.\n- Rothman, K. J. (2012). *Epidemiology: An Introduction* (2nd ed.). Oxford University Press."
   }
  ],
  "questions": [
   {
    "question": "Was Snow believed?",
    "answer": "Hardly, at first. The germ that causes cholera was seen in the same year by Filippo Pacini in Florence, but became known only thirty years later through Robert Koch. London did get new sewers, partly because of the stench."
   },
   {
    "question": "And the famous pump in Broad Street?",
    "answer": "That is the other story, of the same summer. Snow found that most of the dead lived near one pump and had its handle removed. By then the outbreak was already going down."
   },
   {
    "question": "Why not simply an experiment?",
    "answer": "You may not give people dirty water to see what happens. Much of what we know about health comes from comparisons like this one: smoking, air pollution, asbestos."
   }
  ],
  "tour": {
   "title": "John Snow's Grand Experiment: cholera and drinking water: a short tour",
   "steps": [
    {
     "title": "John Snow's Grand Experiment: cholera and drinking water",
     "text": "In 1854 two water companies supplied the same London streets: one drew water from the Thames below the sewage outlets, the other upstream. Snow counted cholera deaths per 10,000 houses: 315 against 37. It was a founding study of epidemiology.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Most physicians of the time believed cholera spread through bad air (miasma). Snow (1855) argued it spread through water contaminated with sewage. In south London the Southwark & Vauxhall company and the Lambeth company served houses mixed in the same streets, so the people were alike in everything but their water: a 'natural experiment'.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "rr"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Compute the relative risk of Southwark & Vauxhall against Lambeth.\n2. Why was it important that both companies supplied houses in the same streets?\n3. What other explanation could a believer in miasma have offered, and how does the design rule it out?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "rr.data"
 }
}
