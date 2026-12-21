{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "labour_market",
 "title": "The labour market as a Markov chain",
 "version": 1,
 "assistant": {
  "main_result": "chain.steady_state"
 },
 "data": {
  "flows": {
   "title": "Monthly transition chances (illustrative)",
   "description": "The chance per month to move between employed, unemployed and inactive (not looking for work). Illustrative values of a realistic order of magnitude, not published figures. Columns: from, to, probability; what does not move stays.",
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
      "employed",
      "unemployed",
      0.01
     ],
     [
      "employed",
      "inactive",
      0.012
     ],
     [
      "unemployed",
      "employed",
      0.2
     ],
     [
      "unemployed",
      "inactive",
      0.08
     ],
     [
      "inactive",
      "employed",
      0.015
     ],
     [
      "inactive",
      "unemployed",
      0.01
     ]
    ]
   }
  },
  "start": {
   "title": "People per state at the start, thousands (illustrative)",
   "description": "state, value: thousands of people aged 15-74.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "employed",
      9200
     ],
     [
      "unemployed",
      400
     ],
     [
      "inactive",
      3400
     ]
    ]
   }
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "labour_market",
  "title": "Flows on the labour market",
  "steps": [
   {
    "id": "tr",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "flows"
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
    "title": "People moving between states, month by month",
    "inputs": {
     "transitions": "tr.data",
     "start": "st.data"
    },
    "params": {
     "periods": 120,
     "start_period": 0
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "unemployed"
     ],
     "title": "Unemployed (thousands) over 10 years"
    }
   }
  ]
 },
 "provenance": {
  "notes": "Phase 1 simulation example (ROADMAP A18): a three-state Markov chain reaches its steady state; the unemployment rate in the long run follows from the flows alone, not from where the chain starts."
 }
}
