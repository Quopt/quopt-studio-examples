{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "ebbinghaus-forgetting",
 "title": "Ebbinghaus's forgetting curve (1885)",
 "version": 1,
 "field": "psychology",
 "description": "Ebbinghaus learned lists of nonsense syllables and measured how much effort he saved when relearning them after 20 minutes up to 31 days. The savings fall fast at first and then slowly: the forgetting curve.",
 "data": {
  "savings": {
   "title": "Ebbinghaus's savings",
   "description": "Savings in relearning (% of the original learning time) after each interval; Ebbinghaus (1885), ch. 7.",
   "attribution": "Ebbinghaus, H. (1885). Über das Gedächtnis, ch. 7 (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "hours",
     "interval",
     "savings_percent"
    ],
    "rows": [
     [
      0.33,
      "20 minutes",
      58.2
     ],
     [
      1,
      "1 hour",
      44.2
     ],
     [
      8.8,
      "8.8 hours",
      35.8
     ],
     [
      24,
      "1 day",
      33.7
     ],
     [
      48,
      "2 days",
      27.8
     ],
     [
      144,
      "6 days",
      25.4
     ],
     [
      744,
      "31 days",
      21.1
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "ebbinghaus-forgetting",
  "title": "Ebbinghaus's forgetting curve (1885)",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "savings"
    }
   },
   {
    "id": "logt",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Log of the time",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "log_hours",
     "expr": "log(hours)"
    }
   },
   {
    "id": "fit",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "Savings against log time",
    "inputs": {
     "data": "logt.data"
    },
    "params": {
     "dependent": "savings_percent",
     "predictors": [
      "log_hours"
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Savings against ln(hours)",
    "inputs": {
     "data": "logt.data"
    },
    "params": {
     "x": "log_hours",
     "type": "scatter",
     "primary": [
      "savings_percent"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Ebbinghaus (1885) was the first to measure memory experimentally. He learned lists of nonsense syllables until he could recite them, and later measured the savings: the share of the original learning time he no longer needed when relearning.\n\nSavings fell from 58 % after 20 minutes to 21 % after a month. The curve is close to a straight line against the logarithm of time: forgetting is fast at first and slows down, roughly a power law. Later work (Murre & Dros 2015) replicated it closely. The model fits savings against ln(hours) with a regression.\n\nReferences: Ebbinghaus, H. (1885). Über das Gedächtnis. Duncker & Humblot (English: Memory, 1913, Teachers College); Murre, J. M. J., & Dros, J. (2015). Replication and analysis of Ebbinghaus' forgetting curve. PLoS ONE, 10(7), e0120644; Wixted, J. T., & Ebbesen, E. B. (1991). On the form of forgetting. Psychological Science, 2(6), 409–415\n\nData: Ebbinghaus's published savings percentages (1885), public domain facts.",
  "theory": "Ebbinghaus (1885) was the first to measure memory experimentally. He learned lists of nonsense syllables until he could recite them, and later measured the savings: the share of the original learning time he no longer needed when relearning.\n\nSavings fell from 58 % after 20 minutes to 21 % after a month. The curve is close to a straight line against the logarithm of time: forgetting is fast at first and slows down, roughly a power law. Later work (Murre & Dros 2015) replicated it closely. The model fits savings against ln(hours) with a regression.",
  "references": [
   "Ebbinghaus, H. (1885). Über das Gedächtnis. Duncker & Humblot (English: Memory, 1913, Teachers College)",
   "Murre, J. M. J., & Dros, J. (2015). Replication and analysis of Ebbinghaus' forgetting curve. PLoS ONE, 10(7), e0120644",
   "Wixted, J. T., & Ebbesen, E. B. (1991). On the form of forgetting. Psychological Science, 2(6), 409–415"
  ],
  "exercises": [
   "How many percentage points of savings are lost per tenfold increase in time? (slope × ln 10)",
   "Predict the savings after a year (8,760 hours). Is that plausible?",
   "Plot savings against hours instead of log hours. Which plot is straighter?"
  ],
  "data": "Ebbinghaus's published savings percentages (1885), public domain facts."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Ebbinghaus's forgetting curve (1885): a short tour",
   "steps": [
    {
     "title": "Ebbinghaus's forgetting curve (1885)",
     "text": "Ebbinghaus learned lists of nonsense syllables and measured how much effort he saved when relearning them after 20 minutes up to 31 days. The savings fall fast at first and then slowly: the forgetting curve.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Ebbinghaus (1885) was the first to measure memory experimentally. He learned lists of nonsense syllables until he could recite them, and later measured the savings: the share of the original learning time he no longer needed when relearning.",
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
      "id": "fit"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. How many percentage points of savings are lost per tenfold increase in time? (slope × ln 10)\n2. Predict the savings after a year (8,760 hours). Is that plausible?\n3. Plot savings against hours instead of log hours. Which plot is straighter?"
    }
   ]
  }
 }
}
