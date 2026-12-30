{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "student-flow",
 "title": "Student flow through secondary school",
 "version": 1,
 "field": "psychology",
 "description": "1,000 pupils enter year 1 of a five-year school. Each year some move up, some repeat the year and some leave. The Markov chain shows how many graduate, how long it takes, and where pupils drop out.",
 "data": {
  "transitions": {
   "title": "Yearly flows",
   "description": "Promotion and dropout per year; the rest repeats the year. Illustrative rates.",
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
      "year_1",
      "year_2",
      0.85
     ],
     [
      "year_1",
      "left",
      0.03
     ],
     [
      "year_2",
      "year_3",
      0.82
     ],
     [
      "year_2",
      "left",
      0.04
     ],
     [
      "year_3",
      "year_4",
      0.8
     ],
     [
      "year_3",
      "left",
      0.06
     ],
     [
      "year_4",
      "year_5",
      0.84
     ],
     [
      "year_4",
      "left",
      0.05
     ],
     [
      "year_5",
      "graduated",
      0.88
     ],
     [
      "year_5",
      "left",
      0.03
     ]
    ]
   }
  },
  "start": {
   "title": "Start",
   "description": "1,000 pupils enter year 1.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "year_1",
      1000
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "student-flow",
  "title": "Student flow through secondary school",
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
     "periods": 12
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pupils by state",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "graduated",
      "left",
      "year_1",
      "year_5"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Education planners follow cohorts with flow rates: promotion, repetition and dropout per grade (UNESCO's reconstructed cohort method). Written as a Markov chain, graduation and dropout are absorbing states.\n\nThe absorption analysis gives the share that graduates, the expected years until leaving, and so the efficiency of the system: the pupil-years spent per graduate against the minimum of five. Lowering repetition in one grade has effects all along the chain.\n\nReferences: UNESCO Institute for Statistics (2009). Education Indicators: Technical Guidelines (promotion, repetition and dropout rates; reconstructed cohort). UNESCO; Bartholomew, D. J. (1982). Stochastic Models for Social Processes (3rd ed.), ch. 2–3. Wiley\n\nData: Illustrative flow rates of a realistic order.",
  "theory": "Education planners follow cohorts with flow rates: promotion, repetition and dropout per grade (UNESCO's reconstructed cohort method). Written as a Markov chain, graduation and dropout are absorbing states.\n\nThe absorption analysis gives the share that graduates, the expected years until leaving, and so the efficiency of the system: the pupil-years spent per graduate against the minimum of five. Lowering repetition in one grade has effects all along the chain.",
  "references": [
   "UNESCO Institute for Statistics (2009). Education Indicators: Technical Guidelines (promotion, repetition and dropout rates; reconstructed cohort). UNESCO",
   "Bartholomew, D. J. (1982). Stochastic Models for Social Processes (3rd ed.), ch. 2–3. Wiley"
  ],
  "exercises": [
   "What share of the cohort graduates (absorption output)?",
   "How many pupil-years does the school spend per graduate? Compare with 5.",
   "Halve the repetition in year 3 (raise promotion to 0.87). How many more pupils graduate?"
  ],
  "data": "Illustrative flow rates of a realistic order."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Student flow through secondary school: a short tour",
   "steps": [
    {
     "title": "Student flow through secondary school",
     "text": "1,000 pupils enter year 1 of a five-year school. Each year some move up, some repeat the year and some leave. The Markov chain shows how many graduate, how long it takes, and where pupils drop out.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Education planners follow cohorts with flow rates: promotion, repetition and dropout per grade (UNESCO's reconstructed cohort method). Written as a Markov chain, graduation and dropout are absorbing states.",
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
     "text": "Try these:\n\n1. What share of the cohort graduates (absorption output)?\n2. How many pupil-years does the school spend per graduate? Compare with 5.\n3. Halve the repetition in year 3 (raise promotion to 0.87). How many more pupils graduate?"
    }
   ]
  }
 }
}
