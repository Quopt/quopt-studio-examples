{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "health-markov",
 "title": "Health states over a lifetime: a Markov cohort",
 "version": 1,
 "field": "medicine",
 "description": "A cohort of 1,000 healthy 60-year-olds moves each year between healthy, ill and dead. The Markov model counts life years and years in good health, the basis of cost-effectiveness studies.",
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
