{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "berkeley-admissions",
 "title": "Berkeley admissions 1973: Simpson's paradox",
 "version": 1,
 "field": "statistics",
 "description": "In 1973 the University of California, Berkeley admitted 45 % of male and 30 % of female applicants to its six largest departments. Was it biased against women? Department by department, women did about as well or better. Women applied more to the departments that admitted few.",
 "data": {
  "applicants": {
   "title": "Applicants to the six largest departments",
   "description": "Applicants to the six largest departments of UC Berkeley, autumn 1973, by department, sex and decision (Bickel et al. 1975, as tabulated by Freedman et al.).",
   "attribution": "Bickel, Hammel & O'Connell (1975), Science 187: 398–404",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "department",
     "sex",
     "decision",
     "applicants"
    ],
    "rows": [
     [
      "A",
      "men",
      "admitted",
      512
     ],
     [
      "A",
      "men",
      "rejected",
      313
     ],
     [
      "A",
      "women",
      "admitted",
      89
     ],
     [
      "A",
      "women",
      "rejected",
      19
     ],
     [
      "B",
      "men",
      "admitted",
      353
     ],
     [
      "B",
      "men",
      "rejected",
      207
     ],
     [
      "B",
      "women",
      "admitted",
      17
     ],
     [
      "B",
      "women",
      "rejected",
      8
     ],
     [
      "C",
      "men",
      "admitted",
      120
     ],
     [
      "C",
      "men",
      "rejected",
      205
     ],
     [
      "C",
      "women",
      "admitted",
      202
     ],
     [
      "C",
      "women",
      "rejected",
      391
     ],
     [
      "D",
      "men",
      "admitted",
      138
     ],
     [
      "D",
      "men",
      "rejected",
      279
     ],
     [
      "D",
      "women",
      "admitted",
      131
     ],
     [
      "D",
      "women",
      "rejected",
      244
     ],
     [
      "E",
      "men",
      "admitted",
      53
     ],
     [
      "E",
      "men",
      "rejected",
      138
     ],
     [
      "E",
      "women",
      "admitted",
      94
     ],
     [
      "E",
      "women",
      "rejected",
      299
     ],
     [
      "F",
      "men",
      "admitted",
      22
     ],
     [
      "F",
      "men",
      "rejected",
      351
     ],
     [
      "F",
      "women",
      "admitted",
      24
     ],
     [
      "F",
      "women",
      "rejected",
      317
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "berkeley-admissions",
  "title": "Berkeley admissions 1973: Simpson's paradox",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "applicants"
    }
   },
   {
    "id": "overall",
    "module": "stats.crosstab",
    "version": "1.0.0",
    "title": "All departments together: admitted by sex",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "rows": "sex",
     "columns": "decision",
     "show": "row_percent",
     "weight": "applicants",
     "test": true
    }
   },
   {
    "id": "logit",
    "module": "stats.logistic_regression",
    "version": "1.0.0",
    "title": "Admission by sex, within departments",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "outcome": "decision",
     "event": "admitted",
     "predictors": [
      "sex",
      "department"
     ],
     "categorical": [
      "sex",
      "department"
     ],
     "weight": "applicants"
    }
   },
   {
    "id": "by_dept",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Applicants per department",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "rows": [
      "department",
      "sex"
     ],
     "key": "decision",
     "values": "applicants",
     "fn": "sum"
    }
   },
   {
    "id": "rate",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Admission rate",
    "inputs": {
     "data": "by_dept.data"
    },
    "params": {
     "name": "admitted_percent",
     "expr": "round(100 * admitted / (admitted + rejected), 1)"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Admission rate per department (men and women)",
    "inputs": {
     "data": "rate.data"
    },
    "params": {
     "x": "department",
     "primary": [
      "admitted_percent"
     ],
     "type": "bar"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Simpson's paradox: a relation in the totals can reverse within every group, when the groups differ in size and in the outcome. At Berkeley women applied mostly to competitive departments (C to F), men to departments with high admission rates (A and B).\n\nBickel, Hammel and O'Connell (1975) concluded that the overall difference came from the choice of department, not from bias in admission. A logistic regression with department as a predictor shows the effect of sex within departments: it is small and, if anything, slightly favours women. The lesson: control for the variable that drives both, and think about the causal structure.\n\nReferences: Bickel, P. J., Hammel, E. A., & O'Connell, J. W. (1975). Sex bias in graduate admissions: data from Berkeley. Science, 187(4175), 398–404; Freedman, D., Pisani, R., & Purves, R. (2007). Statistics (4th ed.), ch. 2. W. W. Norton; Pearl, J., & Mackenzie, D. (2018). The Book of Why, ch. 6. Basic Books\n\nData: Bickel, Hammel & O'Connell (1975), facts from a published table.",
  "theory": "Simpson's paradox: a relation in the totals can reverse within every group, when the groups differ in size and in the outcome. At Berkeley women applied mostly to competitive departments (C to F), men to departments with high admission rates (A and B).\n\nBickel, Hammel and O'Connell (1975) concluded that the overall difference came from the choice of department, not from bias in admission. A logistic regression with department as a predictor shows the effect of sex within departments: it is small and, if anything, slightly favours women. The lesson: control for the variable that drives both, and think about the causal structure.",
  "references": [
   "Bickel, P. J., Hammel, E. A., & O'Connell, J. W. (1975). Sex bias in graduate admissions: data from Berkeley. Science, 187(4175), 398–404",
   "Freedman, D., Pisani, R., & Purves, R. (2007). Statistics (4th ed.), ch. 2. W. W. Norton",
   "Pearl, J., & Mackenzie, D. (2018). The Book of Why, ch. 6. Basic Books"
  ],
  "exercises": [
   "What are the overall admission rates of men and women?",
   "In how many departments did women have the higher rate?",
   "Read the odds ratio for sex in the logistic regression. What does it mean?"
  ],
  "data": "Bickel, Hammel & O'Connell (1975), facts from a published table."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Berkeley admissions 1973: Simpson's paradox: a short tour",
   "steps": [
    {
     "title": "Berkeley admissions 1973: Simpson's paradox",
     "text": "In 1973 the University of California, Berkeley admitted 45 % of male and 30 % of female applicants to its six largest departments. Was it biased against women? Department by department, women did about as well or better. Women applied more to the departments that admitted few.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Simpson's paradox: a relation in the totals can reverse within every group, when the groups differ in size and in the outcome. At Berkeley women applied mostly to competitive departments (C to F), men to departments with high admission rates (A and B).",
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
     "text": "Try these:\n\n1. What are the overall admission rates of men and women?\n2. In how many departments did women have the higher rate?\n3. Read the odds ratio for sex in the logistic regression. What does it mean?"
    }
   ]
  }
 }
}
