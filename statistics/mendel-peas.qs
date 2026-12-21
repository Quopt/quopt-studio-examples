{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "mendel-peas",
 "title": "Mendel's peas: the 3 : 1 ratio",
 "version": 1,
 "field": "statistics",
 "description": "Mendel crossed pea plants and counted the second generation for seven traits: about three dominant to one recessive every time. A chi-square test checks the fit to 3 : 1, and Fisher's famous question was whether the fit is too good.",
 "data": {
  "counts": {
   "title": "Second-generation counts",
   "description": "Counts of the dominant and recessive forms in the second generation for Mendel's seven traits (Mendel 1866), with the share expected under 3 : 1.",
   "attribution": "Mendel (1866) (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "trait",
     "form",
     "count",
     "expected_share"
    ],
    "rows": [
     [
      "seed shape",
      "round",
      5474,
      0.75
     ],
     [
      "seed shape",
      "wrinkled",
      1850,
      0.25
     ],
     [
      "seed colour",
      "yellow",
      6022,
      0.75
     ],
     [
      "seed colour",
      "green",
      2001,
      0.25
     ],
     [
      "flower colour",
      "purple",
      705,
      0.75
     ],
     [
      "flower colour",
      "white",
      224,
      0.25
     ],
     [
      "pod shape",
      "inflated",
      882,
      0.75
     ],
     [
      "pod shape",
      "constricted",
      299,
      0.25
     ],
     [
      "pod colour",
      "green",
      428,
      0.75
     ],
     [
      "pod colour",
      "yellow",
      152,
      0.25
     ],
     [
      "flower position",
      "axial",
      651,
      0.75
     ],
     [
      "flower position",
      "terminal",
      207,
      0.25
     ],
     [
      "stem length",
      "long",
      787,
      0.75
     ],
     [
      "stem length",
      "short",
      277,
      0.25
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "mendel-peas",
  "title": "Mendel's peas: the 3 : 1 ratio",
  "steps": [
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "counts"
    }
   },
   {
    "id": "tot",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Plants per trait",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "group_by": [
      "trait"
     ],
     "aggregates": [
      {
       "fn": "sum",
       "column": "count",
       "name": "plants"
      }
     ]
    }
   },
   {
    "id": "join",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Add the totals",
    "inputs": {
     "left": "src.data",
     "right": "tot.data"
    },
    "params": {
     "on": [
      "trait"
     ]
    }
   },
   {
    "id": "exp",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Expected count under 3 : 1",
    "inputs": {
     "data": "join.data"
    },
    "params": {
     "name": "expected",
     "expr": "plants * expected_share"
    }
   },
   {
    "id": "chi",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Contribution to chi-square",
    "inputs": {
     "data": "exp.data"
    },
    "params": {
     "name": "chi_part",
     "expr": "(count - expected) ** 2 / expected"
    }
   },
   {
    "id": "per_trait",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Chi-square per trait (1 degree of freedom each)",
    "inputs": {
     "data": "chi.data"
    },
    "params": {
     "group_by": [
      "trait"
     ],
     "aggregates": [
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
    "title": "Chi-square per trait (5 % critical value: 3.84)",
    "inputs": {
     "data": "per_trait.data"
    },
    "params": {
     "x": "trait",
     "primary": [
      "chi_square"
     ],
     "type": "bar"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Mendel (1866) explained the 3 : 1 ratio with paired hereditary factors, one from each parent, the dominant one hiding the recessive. Each of seven traits gave a second-generation ratio near 3 : 1.\n\nThe chi-square statistic Σ(observed − expected)²/expected measures the fit; for each trait it has 1 degree of freedom. Fisher (1936) added up the evidence of all of Mendel's experiments and found the agreement closer than chance would usually allow, starting a long debate about whether the data were 'cleaned'. Most historians now think there was no fraud but perhaps unconscious selection.\n\nReferences: Mendel, G. (1866). Versuche über Pflanzen-Hybriden. Verhandlungen des naturforschenden Vereines in Brünn, 4, 3–47; Fisher, R. A. (1936). Has Mendel's work been rediscovered? Annals of Science, 1(2), 115–137; Franklin, A., Edwards, A. W. F., Fairbanks, D. J., Hartl, D. L., & Seidenfeld, T. (2008). Ending the Mendel-Fisher Controversy. University of Pittsburgh Press\n\nData: Mendel (1866), public domain.",
  "theory": "Mendel (1866) explained the 3 : 1 ratio with paired hereditary factors, one from each parent, the dominant one hiding the recessive. Each of seven traits gave a second-generation ratio near 3 : 1.\n\nThe chi-square statistic Σ(observed − expected)²/expected measures the fit; for each trait it has 1 degree of freedom. Fisher (1936) added up the evidence of all of Mendel's experiments and found the agreement closer than chance would usually allow, starting a long debate about whether the data were 'cleaned'. Most historians now think there was no fraud but perhaps unconscious selection.",
  "references": [
   "Mendel, G. (1866). Versuche über Pflanzen-Hybriden. Verhandlungen des naturforschenden Vereines in Brünn, 4, 3–47",
   "Fisher, R. A. (1936). Has Mendel's work been rediscovered? Annals of Science, 1(2), 115–137",
   "Franklin, A., Edwards, A. W. F., Fairbanks, D. J., Hartl, D. L., & Seidenfeld, T. (2008). Ending the Mendel-Fisher Controversy. University of Pittsburgh Press"
  ],
  "exercises": [
   "Which trait fits 3 : 1 best, and which worst? Are any above the critical value 3.84?",
   "Add the seven chi-squares: with 7 degrees of freedom, is the total suspiciously small? (The expected value is 7.)",
   "What ratio would you expect in a cross of two traits at once (9 : 3 : 3 : 1)?"
  ],
  "data": "Mendel (1866), public domain."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Mendel's peas: the 3 : 1 ratio: a short tour",
   "steps": [
    {
     "title": "Mendel's peas: the 3 : 1 ratio",
     "text": "Mendel crossed pea plants and counted the second generation for seven traits: about three dominant to one recessive every time. A chi-square test checks the fit to 3 : 1, and Fisher's famous question was whether the fit is too good.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Mendel (1866) explained the 3 : 1 ratio with paired hereditary factors, one from each parent, the dominant one hiding the recessive. Each of seven traits gave a second-generation ratio near 3 : 1.",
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
      "id": "per_trait"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which trait fits 3 : 1 best, and which worst? Are any above the critical value 3.84?\n2. Add the seven chi-squares: with 7 degrees of freedom, is the total suspiciously small? (The expected value is 7.)\n3. What ratio would you expect in a cross of two traits at once (9 : 3 : 3 : 1)?"
    }
   ]
  }
 }
}
