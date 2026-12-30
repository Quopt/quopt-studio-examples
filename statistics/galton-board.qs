{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "galton-board",
 "title": "Galton's bean machine",
 "version": 1,
 "field": "statistics",
 "description": "Balls fall through twelve rows of pins and bounce left or right at each pin with equal chance. They pile up in a bell shape at the bottom. The Markov chain gives the exact binomial distribution.",
 "data": {
  "transitions": {
   "title": "Bounces",
   "description": "After each row a ball has made one more right bounce with chance 1/2; else the count stays.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed, no observed data)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability"
    ],
    "rows": [
     [
      "right_00",
      "right_01",
      0.5
     ],
     [
      "right_01",
      "right_02",
      0.5
     ],
     [
      "right_02",
      "right_03",
      0.5
     ],
     [
      "right_03",
      "right_04",
      0.5
     ],
     [
      "right_04",
      "right_05",
      0.5
     ],
     [
      "right_05",
      "right_06",
      0.5
     ],
     [
      "right_06",
      "right_07",
      0.5
     ],
     [
      "right_07",
      "right_08",
      0.5
     ],
     [
      "right_08",
      "right_09",
      0.5
     ],
     [
      "right_09",
      "right_10",
      0.5
     ],
     [
      "right_10",
      "right_11",
      0.5
     ],
     [
      "right_11",
      "right_12",
      0.5
     ]
    ]
   }
  },
  "start": {
   "title": "Start",
   "description": "4,096 balls start at the top.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed, no observed data)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "right_00",
      4096
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "galton-board",
  "title": "Galton's bean machine",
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
    "title": "Twelve rows of pins",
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
    "title": "Balls by number of right bounces, row by row",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "right_06",
      "right_04",
      "right_08",
      "right_00",
      "right_12"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Galton (1889) built the quincunx to show how many small random effects add up to the normal curve. Each ball makes twelve independent left-or-right bounces; the number of right bounces is binomial(12, ½). The chance to end in slot k is C(12, k)/4096: 1/4096 at the edges, 924/4096 = 22.6 % in the middle.\n\nWith many rows the binomial approaches the normal distribution (de Moivre–Laplace), a special case of the central limit theorem. The model writes the board as a Markov chain: the state is the number of right bounces so far, and the chain runs for twelve rows.\n\nReferences: Galton, F. (1889). Natural Inheritance. Macmillan; Stigler, S. M. (1986). The History of Statistics, ch. 8. Harvard University Press\n\nData: The board is built from the bounce probabilities; no observed data.",
  "theory": "Galton (1889) built the quincunx to show how many small random effects add up to the normal curve. Each ball makes twelve independent left-or-right bounces; the number of right bounces is binomial(12, ½). The chance to end in slot k is C(12, k)/4096: 1/4096 at the edges, 924/4096 = 22.6 % in the middle.\n\nWith many rows the binomial approaches the normal distribution (de Moivre–Laplace), a special case of the central limit theorem. The model writes the board as a Markov chain: the state is the number of right bounces so far, and the chain runs for twelve rows.",
  "references": [
   "Galton, F. (1889). Natural Inheritance. Macmillan",
   "Stigler, S. M. (1986). The History of Statistics, ch. 8. Harvard University Press"
  ],
  "exercises": [
   "How many of the 4,096 balls end in the middle slot (6 right bounces)? Compare with C(12, 6) = 924.",
   "Which slots hold about 95 % of the balls?",
   "Make the pins lean: right with chance 0.6. Where is the peak now?"
  ],
  "data": "The board is built from the bounce probabilities; no observed data."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Galton's bean machine: a short tour",
   "steps": [
    {
     "title": "Galton's bean machine",
     "text": "Balls fall through twelve rows of pins and bounce left or right at each pin with equal chance. They pile up in a bell shape at the bottom. The Markov chain gives the exact binomial distribution.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Galton (1889) built the quincunx to show how many small random effects add up to the normal curve. Each ball makes twelve independent left-or-right bounces; the number of right bounces is binomial(12, ½). The chance to end in slot k is C(12, k)/4096: 1/4096 at the edges, 924/4096 = 22.6 % in the middle.",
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
     "text": "Try these:\n\n1. How many of the 4,096 balls end in the middle slot (6 right bounces)? Compare with C(12, 6) = 924.\n2. Which slots hold about 95 % of the balls?\n3. Make the pins lean: right with chance 0.6. Where is the peak now?"
    }
   ]
  }
 }
}
