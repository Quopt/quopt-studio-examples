{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "horse-kicks",
 "title": "Deaths by horse kicks in the Prussian army",
 "version": 1,
 "field": "statistics",
 "description": "Bortkiewicz counted soldiers killed by a horse kick in 10 Prussian army corps over 20 years: 200 corps-years. Most years had no death, a few had several. The counts follow the Poisson distribution almost exactly.",
 "data": {
  "kicks": {
   "title": "Horse-kick deaths per corps-year",
   "description": "Number of corps-years (10 corps × 20 years, 1875–1894) with 0 to 4 deaths by a horse kick.",
   "attribution": "Bortkiewicz (1898), Das Gesetz der kleinen Zahlen (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "deaths",
     "corps_years",
     "factorial"
    ],
    "rows": [
     [
      0,
      109,
      1
     ],
     [
      1,
      65,
      1
     ],
     [
      2,
      22,
      2
     ],
     [
      3,
      3,
      6
     ],
     [
      4,
      1,
      24
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "horse-kicks",
  "title": "Deaths by horse kicks in the Prussian army",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "kicks"
    }
   },
   {
    "id": "total",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Deaths in each class",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "deaths_total",
     "expr": "deaths * corps_years"
    }
   },
   {
    "id": "expected",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Poisson expectation with λ = 0.61",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "name": "expected",
     "expr": "round(200 * exp(-0.61) * 0.61 ** deaths / factorial, 1)"
    }
   },
   {
    "id": "chi",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Contribution to chi-square",
    "inputs": {
     "data": "expected.data"
    },
    "params": {
     "name": "chi_part",
     "expr": "(corps_years - expected) ** 2 / expected"
    }
   },
   {
    "id": "fit",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Total deaths and chi-square",
    "inputs": {
     "data": "chi.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "deaths_total",
       "name": "deaths"
      },
      {
       "fn": "sum",
       "column": "corps_years",
       "name": "corps_years"
      },
      {
       "fn": "sum",
       "column": "chi_part",
       "name": "chi_square"
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Observed and Poisson-expected corps-years",
    "inputs": {
     "data": "expected.data"
    },
    "params": {
     "x": "deaths",
     "primary": [
      "corps_years",
      "expected"
     ],
     "type": "bar"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The Poisson distribution describes counts of rare, independent events in a fixed time or space: P(k) = e^−λ λ^k / k!. Its mean and variance are both λ.\n\nBortkiewicz (1898) used the horse-kick deaths to show his 'law of small numbers'. With 122 deaths in 200 corps-years, λ = 0.61, and the expected numbers of corps-years with 0, 1, 2, 3 and 4 deaths are 108.7, 66.3, 20.2, 4.1 and 0.6, against 109, 65, 22, 3 and 1 observed. The same law fits calls to a call centre, radioactive decays and typing errors.\n\nReferences: Bortkiewicz, L. von (1898). Das Gesetz der kleinen Zahlen. Teubner, Leipzig; Preece, D. A., Ross, G. J. S., & Kirby, S. P. J. (1988). Bortkewitsch's horse-kicks and the generalised linear model. The Statistician, 37(3), 313–318; Rice, J. A. (2007). Mathematical Statistics and Data Analysis (3rd ed.), ch. 2.1. Duxbury\n\nData: Bortkiewicz (1898), counts of corps-years; public domain.",
  "theory": "The Poisson distribution describes counts of rare, independent events in a fixed time or space: P(k) = e^−λ λ^k / k!. Its mean and variance are both λ.\n\nBortkiewicz (1898) used the horse-kick deaths to show his 'law of small numbers'. With 122 deaths in 200 corps-years, λ = 0.61, and the expected numbers of corps-years with 0, 1, 2, 3 and 4 deaths are 108.7, 66.3, 20.2, 4.1 and 0.6, against 109, 65, 22, 3 and 1 observed. The same law fits calls to a call centre, radioactive decays and typing errors.",
  "references": [
   "Bortkiewicz, L. von (1898). Das Gesetz der kleinen Zahlen. Teubner, Leipzig",
   "Preece, D. A., Ross, G. J. S., & Kirby, S. P. J. (1988). Bortkewitsch's horse-kicks and the generalised linear model. The Statistician, 37(3), 313–318",
   "Rice, J. A. (2007). Mathematical Statistics and Data Analysis (3rd ed.), ch. 2.1. Duxbury"
  ],
  "exercises": [
   "Check that λ = 122/200 = 0.61. How close are observed and expected counts?",
   "Is the chi-square (5 classes, 3 degrees of freedom after estimating λ) small enough to accept the Poisson model?",
   "Compute the variance of the deaths per corps-year. Is it close to the mean, as the Poisson model says?"
  ],
  "data": "Bortkiewicz (1898), counts of corps-years; public domain."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Deaths by horse kicks in the Prussian army: a short tour",
   "steps": [
    {
     "title": "Deaths by horse kicks in the Prussian army",
     "text": "Bortkiewicz counted soldiers killed by a horse kick in 10 Prussian army corps over 20 years: 200 corps-years. Most years had no death, a few had several. The counts follow the Poisson distribution almost exactly.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The Poisson distribution describes counts of rare, independent events in a fixed time or space: P(k) = e^−λ λ^k / k!. Its mean and variance are both λ.",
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
      "id": "expected"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Check that λ = 122/200 = 0.61. How close are observed and expected counts?\n2. Is the chi-square (5 classes, 3 degrees of freedom after estimating λ) small enough to accept the Poisson model?\n3. Compute the variance of the deaths per corps-year. Is it close to the mean, as the Poisson model says?"
    }
   ]
  }
 }
}
