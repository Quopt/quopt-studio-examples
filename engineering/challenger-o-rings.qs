{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "challenger-o-rings",
 "title": "Challenger: O-ring damage and launch temperature",
 "version": 1,
 "field": "engineering",
 "description": "Before the Challenger launch of 28 January 1986, at about 31 °F, engineers debated whether cold made the O-ring seals fail. The 23 earlier flights show it: damage was far more likely on cold days. A logistic regression gives the risk at 31 °F.",
 "data": {
  "flights": {
   "title": "O-rings per flight by damage",
   "description": "Per flight before the accident: launch temperature (°F) and the number of the six O-rings with (damaged = 1) and without thermal distress.",
   "attribution": "Draper, D. (1993). Challenger USA Space Shuttle O-Ring [dataset]. UCI Machine Learning Repository, https://doi.org/10.24432/C5XW2T (CC BY 4.0)",
   "licence": "CC-BY-4.0",
   "embedded": {
    "columns": [
     "flight",
     "temperature_f",
     "damaged",
     "o_rings"
    ],
    "rows": [
     [
      1,
      66,
      1,
      0
     ],
     [
      1,
      66,
      0,
      6
     ],
     [
      2,
      70,
      1,
      1
     ],
     [
      2,
      70,
      0,
      5
     ],
     [
      3,
      69,
      1,
      0
     ],
     [
      3,
      69,
      0,
      6
     ],
     [
      4,
      68,
      1,
      0
     ],
     [
      4,
      68,
      0,
      6
     ],
     [
      5,
      67,
      1,
      0
     ],
     [
      5,
      67,
      0,
      6
     ],
     [
      6,
      72,
      1,
      0
     ],
     [
      6,
      72,
      0,
      6
     ],
     [
      7,
      73,
      1,
      0
     ],
     [
      7,
      73,
      0,
      6
     ],
     [
      8,
      70,
      1,
      0
     ],
     [
      8,
      70,
      0,
      6
     ],
     [
      9,
      57,
      1,
      1
     ],
     [
      9,
      57,
      0,
      5
     ],
     [
      10,
      63,
      1,
      1
     ],
     [
      10,
      63,
      0,
      5
     ],
     [
      11,
      70,
      1,
      1
     ],
     [
      11,
      70,
      0,
      5
     ],
     [
      12,
      78,
      1,
      0
     ],
     [
      12,
      78,
      0,
      6
     ],
     [
      13,
      67,
      1,
      0
     ],
     [
      13,
      67,
      0,
      6
     ],
     [
      14,
      53,
      1,
      2
     ],
     [
      14,
      53,
      0,
      4
     ],
     [
      15,
      67,
      1,
      0
     ],
     [
      15,
      67,
      0,
      6
     ],
     [
      16,
      75,
      1,
      0
     ],
     [
      16,
      75,
      0,
      6
     ],
     [
      17,
      70,
      1,
      0
     ],
     [
      17,
      70,
      0,
      6
     ],
     [
      18,
      81,
      1,
      0
     ],
     [
      18,
      81,
      0,
      6
     ],
     [
      19,
      76,
      1,
      0
     ],
     [
      19,
      76,
      0,
      6
     ],
     [
      20,
      79,
      1,
      0
     ],
     [
      20,
      79,
      0,
      6
     ],
     [
      21,
      75,
      1,
      2
     ],
     [
      21,
      75,
      0,
      4
     ],
     [
      22,
      76,
      1,
      0
     ],
     [
      22,
      76,
      0,
      6
     ],
     [
      23,
      58,
      1,
      1
     ],
     [
      23,
      58,
      0,
      5
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "challenger-o-rings",
  "title": "Challenger: O-ring damage and launch temperature",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "flights"
    }
   },
   {
    "id": "logit",
    "module": "stats.logistic_regression",
    "version": "1.0.0",
    "title": "Chance of O-ring damage against temperature",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "outcome": "damaged",
     "event": "1",
     "predictors": [
      "temperature_f"
     ],
     "weight": "o_rings"
    }
   },
   {
    "id": "dmg",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The damaged O-rings",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "where": [
      {
       "column": "damaged",
       "op": "==",
       "value": 1
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "O-rings damaged per flight against temperature",
    "inputs": {
     "data": "dmg.data"
    },
    "params": {
     "x": "temperature_f",
     "primary": [
      "o_rings"
     ],
     "type": "scatter"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Each shuttle had six O-rings in its solid rocket boosters. On the 23 flights before the accident, some O-rings showed thermal distress (erosion or blow-by). On the eve of the launch only the flights with damage were looked at, and they seemed to show no pattern with temperature; including the flights without damage shows a clear one.\n\nDalal, Fowlkes and Hoadley (1989) fitted a binomial logistic regression of the chance that an O-ring is damaged on the launch temperature. Extrapolated to 31 °F, far below any earlier launch, it predicts a high chance of damage. The case teaches logistic regression, the danger of selecting on the outcome, and extrapolation.\n\nReferences: Dalal, S. R., Fowlkes, E. B., & Hoadley, B. (1989). Risk analysis of the space shuttle: pre-Challenger prediction of failure. Journal of the American Statistical Association, 84(408), 945–957; Presidential Commission on the Space Shuttle Challenger Accident (1986). Report (the Rogers Commission report); Tufte, E. R. (1997). Visual Explanations, ch. 2. Graphics Press\n\nData: UCI Machine Learning Repository (CC BY 4.0), from Dalal, Fowlkes & Hoadley (1989).",
  "theory": "Each shuttle had six O-rings in its solid rocket boosters. On the 23 flights before the accident, some O-rings showed thermal distress (erosion or blow-by). On the eve of the launch only the flights with damage were looked at, and they seemed to show no pattern with temperature; including the flights without damage shows a clear one.\n\nDalal, Fowlkes and Hoadley (1989) fitted a binomial logistic regression of the chance that an O-ring is damaged on the launch temperature. Extrapolated to 31 °F, far below any earlier launch, it predicts a high chance of damage. The case teaches logistic regression, the danger of selecting on the outcome, and extrapolation.",
  "references": [
   "Dalal, S. R., Fowlkes, E. B., & Hoadley, B. (1989). Risk analysis of the space shuttle: pre-Challenger prediction of failure. Journal of the American Statistical Association, 84(408), 945–957",
   "Presidential Commission on the Space Shuttle Challenger Accident (1986). Report (the Rogers Commission report)",
   "Tufte, E. R. (1997). Visual Explanations, ch. 2. Graphics Press"
  ],
  "exercises": [
   "Is the temperature coefficient negative? What is the odds ratio per degree?",
   "Compute the predicted chance of damage per O-ring at 31 °F from the coefficients. Why is this an extrapolation?",
   "Plot only the flights with damage. Does the pattern with temperature disappear?"
  ],
  "data": "UCI Machine Learning Repository (CC BY 4.0), from Dalal, Fowlkes & Hoadley (1989)."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Challenger: O-ring damage and launch temperature: a short tour",
   "steps": [
    {
     "title": "Challenger: O-ring damage and launch temperature",
     "text": "Before the Challenger launch of 28 January 1986, at about 31 °F, engineers debated whether cold made the O-ring seals fail. The 23 earlier flights show it: damage was far more likely on cold days. A logistic regression gives the risk at 31 °F.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Each shuttle had six O-rings in its solid rocket boosters. On the 23 flights before the accident, some O-rings showed thermal distress (erosion or blow-by). On the eve of the launch only the flights with damage were looked at, and they seemed to show no pattern with temperature; including the flights without damage shows a clear one.",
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
      "id": "logit"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Is the temperature coefficient negative? What is the odds ratio per degree?\n2. Compute the predicted chance of damage per O-ring at 31 °F from the coefficients. Why is this an extrapolation?\n3. Plot only the flights with damage. Does the pattern with temperature disappear?"
    }
   ]
  }
 }
}
