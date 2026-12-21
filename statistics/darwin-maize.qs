{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "darwin-maize",
 "title": "Darwin's maize: crossed against self-fertilised plants",
 "version": 1,
 "field": "statistics",
 "description": "Darwin grew 15 pairs of maize plants in the same pots, one cross-fertilised and one self-fertilised, and measured their heights. Fisher reanalysed the numbers in The Design of Experiments: are crossed plants taller?",
 "data": {
  "heights": {
   "title": "Plant heights (eighths of an inch)",
   "description": "Heights of 15 pairs of maize plants, in eighths of an inch, as tabulated by Fisher (1935) from Darwin (1876).",
   "attribution": "Darwin (1876); Fisher (1935) (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "pot_pair",
     "crossed",
     "self_fertilised"
    ],
    "rows": [
     [
      1,
      188,
      139
     ],
     [
      2,
      96,
      163
     ],
     [
      3,
      168,
      160
     ],
     [
      4,
      176,
      160
     ],
     [
      5,
      153,
      147
     ],
     [
      6,
      172,
      149
     ],
     [
      7,
      177,
      149
     ],
     [
      8,
      163,
      122
     ],
     [
      9,
      146,
      132
     ],
     [
      10,
      173,
      144
     ],
     [
      11,
      186,
      130
     ],
     [
      12,
      168,
      144
     ],
     [
      13,
      177,
      102
     ],
     [
      14,
      184,
      124
     ],
     [
      15,
      96,
      144
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "darwin-maize",
  "title": "Darwin's maize: crossed against self-fertilised plants",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "heights"
    }
   },
   {
    "id": "diff",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Difference per pair",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "difference",
     "expr": "crossed - self_fertilised"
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
     "value": "crossed",
     "second": "self_fertilised"
    }
   },
   {
    "id": "sign",
    "module": "stats.nonparametric",
    "version": "1.0.0",
    "title": "Sign test",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "type": "sign",
     "value": "crossed",
     "second": "self_fertilised"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Crossed minus self-fertilised, per pair",
    "inputs": {
     "data": "diff.data"
    },
    "params": {
     "x": "pot_pair",
     "primary": [
      "difference"
     ],
     "type": "bar"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Darwin (1876) asked Galton for statistical advice, and Fisher (1935) used the data to show the paired t-test and the randomisation (permutation) test: under the null hypothesis the sign of each pair's difference is a coin toss.\n\nThe mean difference is 20.9 eighths of an inch (about 2.6 inches); the paired t-test gives t = 2.15 with 14 degrees of freedom, p ≈ 0.05. Two pairs have the self-fertilised plant much taller, which makes the result borderline. A sign test, robust to these outliers, can be compared.\n\nReferences: Darwin, C. (1876). The Effects of Cross and Self Fertilisation in the Vegetable Kingdom. John Murray, London; Fisher, R. A. (1935). The Design of Experiments, ch. 3. Oliver & Boyd\n\nData: Darwin (1876) as tabulated by Fisher (1935); public domain.",
  "theory": "Darwin (1876) asked Galton for statistical advice, and Fisher (1935) used the data to show the paired t-test and the randomisation (permutation) test: under the null hypothesis the sign of each pair's difference is a coin toss.\n\nThe mean difference is 20.9 eighths of an inch (about 2.6 inches); the paired t-test gives t = 2.15 with 14 degrees of freedom, p ≈ 0.05. Two pairs have the self-fertilised plant much taller, which makes the result borderline. A sign test, robust to these outliers, can be compared.",
  "references": [
   "Darwin, C. (1876). The Effects of Cross and Self Fertilisation in the Vegetable Kingdom. John Murray, London",
   "Fisher, R. A. (1935). The Design of Experiments, ch. 3. Oliver & Boyd"
  ],
  "exercises": [
   "How many of the 15 differences are positive? What does the sign test conclude?",
   "Remove the two pairs with large negative differences. How does the t-test change?",
   "Why did Darwin plant the pairs in the same pots?"
  ],
  "data": "Darwin (1876) as tabulated by Fisher (1935); public domain."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Darwin's maize: crossed against self-fertilised plants: a short tour",
   "steps": [
    {
     "title": "Darwin's maize: crossed against self-fertilised plants",
     "text": "Darwin grew 15 pairs of maize plants in the same pots, one cross-fertilised and one self-fertilised, and measured their heights. Fisher reanalysed the numbers in The Design of Experiments: are crossed plants taller?\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Darwin (1876) asked Galton for statistical advice, and Fisher (1935) used the data to show the paired t-test and the randomisation (permutation) test: under the null hypothesis the sign of each pair's difference is a coin toss.",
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
     "text": "Try these:\n\n1. How many of the 15 differences are positive? What does the sign test conclude?\n2. Remove the two pairs with large negative differences. How does the t-test change?\n3. Why did Darwin plant the pairs in the same pots?"
    }
   ]
  }
 }
}
