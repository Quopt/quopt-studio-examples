{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "student-sleep",
 "title": "Student's sleep data: the first t-test",
 "version": 1,
 "field": "statistics",
 "description": "Ten patients took two sleeping drugs on different nights; the extra hours of sleep were recorded. Gosset, writing as 'Student', used these numbers in 1908 to introduce the t-distribution for small samples.",
 "data": {
  "sleep": {
   "title": "Extra hours of sleep",
   "description": "Extra hours of sleep per patient compared with no drug, for two drugs (Cushny & Peebles 1905, as used by Student 1908).",
   "attribution": "Cushny & Peebles (1905); Student (1908) (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "patient",
     "drug_1",
     "drug_2"
    ],
    "rows": [
     [
      1,
      0.7,
      1.9
     ],
     [
      2,
      -1.6,
      0.8
     ],
     [
      3,
      -0.2,
      1.1
     ],
     [
      4,
      -1.2,
      0.1
     ],
     [
      5,
      -0.1,
      -0.1
     ],
     [
      6,
      3.4,
      4.4
     ],
     [
      7,
      3.7,
      5.5
     ],
     [
      8,
      0.8,
      1.6
     ],
     [
      9,
      0.0,
      4.6
     ],
     [
      10,
      2.0,
      3.4
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "student-sleep",
  "title": "Student's sleep data: the first t-test",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "sleep"
    }
   },
   {
    "id": "paired",
    "module": "stats.t_test",
    "version": "1.0.0",
    "title": "Paired t-test",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "type": "paired",
     "value": "drug_2",
     "second": "drug_1"
    }
   },
   {
    "id": "wilcoxon",
    "module": "stats.nonparametric",
    "version": "1.0.0",
    "title": "Wilcoxon signed-rank test",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "type": "wilcoxon",
     "value": "drug_2",
     "second": "drug_1"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Extra sleep per patient",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "x": "patient",
     "primary": [
      "drug_1",
      "drug_2"
     ],
     "type": "bar"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "With few observations the sample standard deviation is itself uncertain, so the normal distribution understates the spread of the mean. Student (1908) derived the distribution of t = (mean − μ)/(s/√n), with n − 1 degrees of freedom.\n\nBecause the same ten patients took both drugs, the right test is the paired t-test on the differences: the mean extra sleep with drug 2 is 1.58 hours more than with drug 1, t = 4.06 with 9 degrees of freedom, p = 0.003. An independent-samples test on the same numbers ignores the pairing and is far weaker (p ≈ 0.08): a lesson in design.\n\nReferences: Student (1908). The probable error of a mean. Biometrika, 6(1), 1–25; Cushny, A. R., & Peebles, A. R. (1905). The action of optical isomers II: Hyoscines. Journal of Physiology, 32(5–6), 501–510; Senn, S., & Richardson, W. (1994). The first t-test. Statistics in Medicine, 13(8), 785–803\n\nData: Cushny & Peebles (1905), as published by Student (1908); public domain.",
  "theory": "With few observations the sample standard deviation is itself uncertain, so the normal distribution understates the spread of the mean. Student (1908) derived the distribution of t = (mean − μ)/(s/√n), with n − 1 degrees of freedom.\n\nBecause the same ten patients took both drugs, the right test is the paired t-test on the differences: the mean extra sleep with drug 2 is 1.58 hours more than with drug 1, t = 4.06 with 9 degrees of freedom, p = 0.003. An independent-samples test on the same numbers ignores the pairing and is far weaker (p ≈ 0.08): a lesson in design.",
  "references": [
   "Student (1908). The probable error of a mean. Biometrika, 6(1), 1–25",
   "Cushny, A. R., & Peebles, A. R. (1905). The action of optical isomers II: Hyoscines. Journal of Physiology, 32(5–6), 501–510",
   "Senn, S., & Richardson, W. (1994). The first t-test. Statistics in Medicine, 13(8), 785–803"
  ],
  "exercises": [
   "What is the mean difference between the drugs, and its 95 % confidence interval?",
   "Does the Wilcoxon test agree with the t-test?",
   "Why would an independent-samples t-test be wrong here?"
  ],
  "data": "Cushny & Peebles (1905), as published by Student (1908); public domain."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Student's sleep data: the first t-test: a short tour",
   "steps": [
    {
     "title": "Student's sleep data: the first t-test",
     "text": "Ten patients took two sleeping drugs on different nights; the extra hours of sleep were recorded. Gosset, writing as 'Student', used these numbers in 1908 to introduce the t-distribution for small samples.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "With few observations the sample standard deviation is itself uncertain, so the normal distribution understates the spread of the mean. Student (1908) derived the distribution of t = (mean − μ)/(s/√n), with n − 1 degrees of freedom.",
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
      "id": "paired"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What is the mean difference between the drugs, and its 95 % confidence interval?\n2. Does the Wilcoxon test agree with the t-test?\n3. Why would an independent-samples t-test be wrong here?"
    }
   ]
  }
 }
}
