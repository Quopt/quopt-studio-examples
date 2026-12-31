{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "health-markov",
 "title": "Health states over a lifetime: a Markov cohort",
 "version": 1,
 "field": "medicine",
 "description": "A cohort of 1,000 healthy 60-year-olds moves each year between healthy, ill and dead. The Markov model counts life years and years in good health, the basis of cost-effectiveness studies. This example was made with AI. It is for educational purposes only.",
 "data": {
  "transitions": {
   "title": "Yearly transitions",
   "description": "Chance per year to move between states; what does not move stays. Illustrative values.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability"
    ],
    "rows": [
     [
      "healthy",
      "ill",
      0.05
     ],
     [
      "healthy",
      "dead",
      0.02
     ],
     [
      "ill",
      "healthy",
      0.1
     ],
     [
      "ill",
      "dead",
      0.15
     ]
    ]
   }
  },
  "start": {
   "title": "Start",
   "description": "1,000 healthy 60-year-olds.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "healthy",
      1000
     ],
     [
      "ill",
      0
     ],
     [
      "dead",
      0
     ]
    ]
   }
  },
  "quality": {
   "title": "Worth of a year",
   "description": "How much a year of illness counts, against 1 for a healthy year.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "ill_worth",
      0.6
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
  "id": "health-markov",
  "title": "Health states over a lifetime: a Markov cohort",
  "steps": [
   {
    "id": "tr",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "transitions"
    }
   },
   {
    "id": "st",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "start"
    }
   },
   {
    "id": "chain",
    "module": "sim.markov",
    "version": "1.0.0",
    "title": "The cohort year by year",
    "inputs": {
     "transitions": "tr.data",
     "start": "st.data"
    },
    "params": {
     "periods": 40,
     "start_period": 60
    }
   },
   {
    "id": "c_i",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Ill",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "ill"
     ],
     "type": "line",
     "names": [
      {
       "column": "ill",
       "name": "Ill"
      }
     ],
     "colours": [
      {
       "name": "ill",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "People who are ill, by age"
    }
   },
   {
    "id": "c_h",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Healthy",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "healthy"
     ],
     "type": "line",
     "names": [
      {
       "column": "healthy",
       "name": "Healthy"
      }
     ],
     "colours": [
      {
       "name": "healthy",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Healthy people, by age"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The three boxes",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "healthy",
      "ill",
      "dead"
     ],
     "type": "lines",
     "names": [
      {
       "column": "healthy",
       "name": "Healthy"
      },
      {
       "column": "ill",
       "name": "Ill"
      },
      {
       "column": "dead",
       "name": "Died"
      }
     ],
     "colours": [
      {
       "name": "healthy",
       "colour": "green"
      },
      {
       "name": "ill",
       "colour": "orange"
      },
      {
       "name": "dead",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "People, by age"
    }
   },
   {
    "id": "quality",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Worth of a year",
    "params": {
     "data": "quality"
    }
   },
   {
    "id": "quality_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The worth in one row",
    "inputs": {
     "data": "quality.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "years",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every year with the worth of a year",
    "inputs": {
     "left": "chain.series",
     "right": "quality_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "good_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Years of life, healthy years and QALYs",
    "inputs": {
     "data": "years.data"
    },
    "params": {
     "name": "alive",
     "expr": "(healthy + ill) / 1000"
    }
   },
   {
    "id": "good_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Years of life, healthy years and QALYs",
    "inputs": {
     "data": "good_1.data"
    },
    "params": {
     "name": "well",
     "expr": "healthy / 1000"
    }
   },
   {
    "id": "good",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Years of life, healthy years and QALYs",
    "inputs": {
     "data": "good_2.data"
    },
    "params": {
     "name": "qaly",
     "expr": "(healthy + ill * ill_worth) / 1000"
    }
   },
   {
    "id": "total",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Added up over 40 years",
    "inputs": {
     "data": "good.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "alive",
       "name": "alive"
      },
      {
       "fn": "sum",
       "column": "well",
       "name": "well"
      },
      {
       "fn": "sum",
       "column": "qaly",
       "name": "qaly"
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Cohort by age",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "healthy",
      "ill",
      "dead"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In a Markov cohort model a group of patients moves between health states with fixed probabilities per cycle (here a year). Death is absorbing. Summing the cohort over the cycles gives life expectancy; weighting the years by quality (1 for healthy, 0.6 for ill) gives quality-adjusted life years (QALYs).\n\nHealth economists compare two treatments by running the model with each set of probabilities and dividing the extra costs by the extra QALYs. Sonnenberg and Beck (1993) is the classic introduction; the absorption output gives the expected years until death directly.\n\nReferences: Sonnenberg, F. A., & Beck, J. R. (1993). Markov models in medical decision making: a practical guide. Medical Decision Making, 13(4), 322–338; Briggs, A., Claxton, K., & Sculpher, M. (2006). Decision Modelling for Health Economic Evaluation, ch. 2–3. Oxford University Press\n\nData: Illustrative transition probabilities of a realistic order, not from a specific study.",
  "theory": "In a Markov cohort model a group of patients moves between health states with fixed probabilities per cycle (here a year). Death is absorbing. Summing the cohort over the cycles gives life expectancy; weighting the years by quality (1 for healthy, 0.6 for ill) gives quality-adjusted life years (QALYs).\n\nHealth economists compare two treatments by running the model with each set of probabilities and dividing the extra costs by the extra QALYs. Sonnenberg and Beck (1993) is the classic introduction; the absorption output gives the expected years until death directly.",
  "references": [
   "Sonnenberg, F. A., & Beck, J. R. (1993). Markov models in medical decision making: a practical guide. Medical Decision Making, 13(4), 322–338",
   "Briggs, A., Claxton, K., & Sculpher, M. (2006). Decision Modelling for Health Economic Evaluation, ch. 2–3. Oxford University Press"
  ],
  "exercises": [
   "Use the absorption output: how many years does a healthy 60-year-old live on average?",
   "A new treatment halves the yearly chance of dying when ill. Change the transition and compare the life expectancy.",
   "Count the QALYs: years healthy plus 0.6 times years ill."
  ],
  "data": "Illustrative transition probabilities of a realistic order, not from a specific study."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "ill",
    "label": "Chance to fall ill",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "healthy",
      "to": "ill"
     },
     "column": "probability"
    },
    "min": 0,
    "max": 0.2,
    "step": 0.01,
    "unit": "a year",
    "note": "Prevention lowers this one. Start value 0.05."
   },
   {
    "id": "cure",
    "label": "Chance to recover",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "ill",
      "to": "healthy"
     },
     "column": "probability"
    },
    "min": 0,
    "max": 0.6,
    "step": 0.05,
    "unit": "a year",
    "note": "A cure raises this one. Start value 0.10."
   },
   {
    "id": "die",
    "label": "Chance to die when ill",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "ill",
      "to": "dead"
     },
     "column": "probability"
    },
    "min": 0,
    "max": 0.4,
    "step": 0.01,
    "unit": "a year",
    "note": "A medicine that keeps people alive lowers this one. Start value 0.15."
   },
   {
    "id": "ill_worth",
    "label": "Worth of a year of illness",
    "cell": {
     "data": "quality",
     "row": {
      "name": "ill_worth"
     },
     "column": "value"
    },
    "min": 0,
    "max": 1,
    "step": 0.05,
    "unit": "",
    "note": "1 is as good as healthy, 0 as bad as dead."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# A life in three boxes\n\n*This example was made with AI. It is for educational purposes only.*\n\nA thousand healthy people of sixty. Each year some fall ill, some recover, some die. How many years do they still have, and how many of those are good years? With this kind of model, countries decide which treatments they pay for.\n\n**What you learn here:** how a Markov model works, what a quality-adjusted life year is, and why curing and preventing are not the same."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEveryone is in one of three boxes: **healthy**, **ill** or **dead**. Once a year everyone may move, each with a fixed chance:\n\n- healthy to ill: 5%\n- healthy to dead: 2%\n- ill to healthy again: 10%\n- ill to dead: 15%\n\nWhoever does not move stays where they are. Nobody leaves the last box.\n\nThen you add up. Every person who is alive counts for one year of life. If you count a year of illness as {{quality_row.ill_worth | decimals 1 | thousands}} of a good year, you get the **quality-adjusted life year**, the **QALY**. A treatment that costs 20,000 and gives half a QALY costs 40,000 per QALY. So you can compare very different treatments."
   },
   {
    "type": "text",
    "text": "## Which treatment would you pay for?\n\nPredict first, then move the sliders.\n\n1. Treatment A lowers the chance to die when ill to 0.07. Treatment B doubles the chance to recover, to 0.20. Which gives more years, and which more QALYs?\n2. Prevention brings the chance to fall ill from 0.05 to 0.03. Does that beat both treatments?\n3. Set the worth of a year of illness to 0.2. Which of your answers changes?"
   },
   {
    "type": "sliders",
    "text": "**Years of life per person, until 100:** {{total.alive | decimals 1 | thousands}}, with your choices **{{total.alive | choices | decimals 1 | thousands}}**\n\n**Of which healthy:** {{total.well | decimals 1 | thousands}}, with your choices **{{total.well | choices | decimals 1 | thousands}}**\n\n**QALYs per person:** {{total.qaly | decimals 1 | thousands}}, with your choices **{{total.qaly | choices | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_h"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA treatment that keeps ill people alive also makes the group of ill people larger. The years of life go up faster than the healthy years. Whether that is worth the money is not something a model can say. It can only show what you are choosing between."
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
    "text": "## Work it out yourself\n\n1. **By hand:** how many healthy people are left after one year? *(1,000 × 0.93 = 930.)*\n2. **By hand:** and after two years? Do not forget those who recover. *(930 × 0.93 + 50 × 0.10 = 870.)*\n3. **Work it out:** treatment A costs 40,000 per person, treatment B 20,000. Which has the lower cost per extra QALY? *(A about 14,500, B about 11,300. A does more, B is cheaper for what it does.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe chances do not go up with age here, and that is of course wrong for people between 60 and 100. Real studies use life tables, and also count later years a little less heavily. The numbers are invented."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Sonnenberg, F. A., & Beck, J. R. (1993). [Markov models in medical decision making: a practical guide](https://ideas.repec.org/a/sae/medema/v13y1993i4p322-338.html). *Medical Decision Making*, 13(4), 322–338.\n\n**The theory**\n\n- York Health Economics Consortium, [Markov model](https://yhec.co.uk/glossary/markov-model/). A short explanation.\n- NICE, [Glossary](https://www.nice.org.uk/article/pmg20/chapter/glossary). The words that health economists use.\n\n**Going further**\n\n- Briggs, A., Claxton, K., & Sculpher, M. (2006). *Decision Modelling for Health Economic Evaluation*, chapters 2–3. Oxford University Press."
   }
  ],
  "questions": [
   {
    "question": "Does a Markov model remember anything?",
    "answer": "No, and that is its weak spot. Someone who has been ill for ten years has the same chances here as someone who fell ill yesterday. If that matters, you need more boxes, such as 'first year ill' and 'later'."
   },
   {
    "question": "Who decides what a year of illness is worth?",
    "answer": "People are asked how many healthy years they would trade for more years with an illness. That gives an average, and it is disputed: is a year in a wheelchair worth less? Many patients say no."
   },
   {
    "question": "Do they really decide on treatments with this?",
    "answer": "Yes. In England for example NICE looks at the cost per QALY, next to other reasons."
   }
  ],
  "tour": {
   "title": "Health states over a lifetime: a Markov cohort: a short tour",
   "steps": [
    {
     "title": "Health states over a lifetime: a Markov cohort",
     "text": "A cohort of 1,000 healthy 60-year-olds moves each year between healthy, ill and dead. The Markov model counts life years and years in good health, the basis of cost-effectiveness studies.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In a Markov cohort model a group of patients moves between health states with fixed probabilities per cycle (here a year). Death is absorbing. Summing the cohort over the cycles gives life expectancy; weighting the years by quality (1 for healthy, 0.6 for ill) gives quality-adjusted life years (QALYs).",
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
      "id": "chain"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Use the absorption output: how many years does a healthy 60-year-old live on average?\n2. A new treatment halves the yearly chance of dying when ill. Change the transition and compare the life expectancy.\n3. Count the QALYs: years healthy plus 0.6 times years ill."
    }
   ]
  }
 }
}
