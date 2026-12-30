{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "lady-tasting-tea",
 "title": "The lady tasting tea",
 "version": 1,
 "field": "statistics",
 "description": "A lady claimed she could taste whether the milk or the tea was poured first. Fisher gave her eight cups, four of each, in random order. She got all eight right. How likely is that by pure guessing? By guessing, one chance in 70.",
 "data": {
  "cups": {
   "title": "Eight cups",
   "description": "The eight cups in random order, what was poured first, and the lady's guess (the perfect result of Fisher's story).",
   "licence": "LicenseRef-Facts",
   "attribution": "Fisher, R. A. (1935). The Design of Experiments, ch. 2",
   "embedded": {
    "columns": [
     "cup",
     "poured_first",
     "her_guess"
    ],
    "rows": [
     [
      1,
      "milk",
      "milk"
     ],
     [
      2,
      "tea",
      "tea"
     ],
     [
      3,
      "tea",
      "tea"
     ],
     [
      4,
      "milk",
      "milk"
     ],
     [
      5,
      "milk",
      "milk"
     ],
     [
      6,
      "tea",
      "tea"
     ],
     [
      7,
      "milk",
      "milk"
     ],
     [
      8,
      "tea",
      "tea"
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "lady-tasting-tea",
  "title": "The lady tasting tea",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "cups"
    }
   },
   {
    "id": "table",
    "module": "stats.crosstab",
    "version": "1.0.0",
    "title": "Guesses against truth with Fisher's exact test",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "rows": "poured_first",
     "columns": "her_guess",
     "test": true,
     "exact": true
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Fisher (1935) used this story to explain the design of experiments: randomise, fix the null hypothesis (she cannot tell the difference) and work out the chance of the result under it.\n\nShe knows there are four of each, so she picks 4 cups out of 8 as 'milk first'. There are C(8, 4) = 70 ways; only one is entirely right, so p = 1/70 = 0.014. With three right the one-sided p-value is 17/70 = 0.24, not convincing. Fisher's exact test computes these hypergeometric chances for any 2×2 table. The table here holds the eight cups of the perfect outcome.\n\nReferences: Fisher, R. A. (1935). The Design of Experiments, ch. 2. Oliver & Boyd; Salsburg, D. (2001). The Lady Tasting Tea: How Statistics Revolutionized Science in the Twentieth Century. W. H. Freeman; Agresti, A. (2013). Categorical Data Analysis (3rd ed.), ch. 3.5. Wiley\n\nData: The eight cups of Fisher's thought experiment.",
  "theory": "Fisher (1935) used this story to explain the design of experiments: randomise, fix the null hypothesis (she cannot tell the difference) and work out the chance of the result under it.\n\nShe knows there are four of each, so she picks 4 cups out of 8 as 'milk first'. There are C(8, 4) = 70 ways; only one is entirely right, so p = 1/70 = 0.014. With three right the one-sided p-value is 17/70 = 0.24, not convincing. Fisher's exact test computes these hypergeometric chances for any 2×2 table. The table here holds the eight cups of the perfect outcome.",
  "references": [
   "Fisher, R. A. (1935). The Design of Experiments, ch. 2. Oliver & Boyd",
   "Salsburg, D. (2001). The Lady Tasting Tea: How Statistics Revolutionized Science in the Twentieth Century. W. H. Freeman",
   "Agresti, A. (2013). Categorical Data Analysis (3rd ed.), ch. 3.5. Wiley"
  ],
  "exercises": [
   "What is the two-sided p-value of Fisher's exact test? Why is it 2/70?",
   "Change the guesses of cups 1 and 2 (three right). Is the result still significant?",
   "Why would the chi-square test be unreliable here?"
  ],
  "data": "The eight cups of Fisher's thought experiment."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "The lady tasting tea: a short tour",
   "steps": [
    {
     "title": "The lady tasting tea",
     "text": "A lady claimed she could taste whether the milk or the tea was poured first. Fisher gave her eight cups, four of each, in random order. She got all eight right. How likely is that by pure guessing? By guessing, one chance in 70.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Fisher (1935) used this story to explain the design of experiments: randomise, fix the null hypothesis (she cannot tell the difference) and work out the chance of the result under it.",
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
      "id": "table"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What is the two-sided p-value of Fisher's exact test? Why is it 2/70?\n2. Change the guesses of cups 1 and 2 (three right). Is the result still significant?\n3. Why would the chi-square test be unreliable here?"
    }
   ]
  }
 }
}
