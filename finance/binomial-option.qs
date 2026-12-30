{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "binomial-option",
 "title": "Binomial tree: a share price and an option",
 "version": 1,
 "field": "finance",
 "description": "A share of €100 moves up 10 % or down 9.1 % every month. The Markov chain computes the chance of every price after a year, and the steps after it compute the value of a call option the textbook way.",
 "data": {
  "transitions": {
   "title": "Up-moves",
   "description": "Each month the number of up-moves rises by one with the risk-neutral probability; otherwise the price went down. Illustrative values: u = 1.1, d = 1/1.1, monthly rate 0.5 %, so q = (1.005 − 1/1.1)/(1.1 − 1/1.1) ≈ 0.502.",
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
      "0",
      "1",
      0.5024
     ],
     [
      "1",
      "2",
      0.5024
     ],
     [
      "2",
      "3",
      0.5024
     ],
     [
      "3",
      "4",
      0.5024
     ],
     [
      "4",
      "5",
      0.5024
     ],
     [
      "5",
      "6",
      0.5024
     ],
     [
      "6",
      "7",
      0.5024
     ],
     [
      "7",
      "8",
      0.5024
     ],
     [
      "8",
      "9",
      0.5024
     ],
     [
      "9",
      "10",
      0.5024
     ],
     [
      "10",
      "11",
      0.5024
     ],
     [
      "11",
      "12",
      0.5024
     ]
    ]
   }
  },
  "start": {
   "title": "Start",
   "description": "No up-moves yet.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed, no observed data)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "0",
      1
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "binomial-option",
  "title": "Binomial tree: a share price and an option",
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
    "title": "Chance of every number of up-moves, month by month",
    "inputs": {
     "transitions": "tr.data",
     "start": "st.data"
    },
    "params": {
     "periods": 12
    }
   },
   {
    "id": "final",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After 12 months",
    "inputs": {
     "data": "chain.states"
    },
    "params": {
     "where": [
      {
       "column": "period",
       "op": "==",
       "value": 12
      }
     ]
    }
   },
   {
    "id": "price",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Share price per number of up-moves",
    "inputs": {
     "data": "final.data"
    },
    "params": {
     "name": "price",
     "expr": "100 * 1.1 ** number(state) * (1 / 1.1) ** (12 - number(state))"
    }
   },
   {
    "id": "payoff",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Payoff of a call with strike €100",
    "inputs": {
     "data": "price.data"
    },
    "params": {
     "name": "payoff",
     "expr": "max(price - 100, 0)"
    }
   },
   {
    "id": "weighted",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Payoff times its chance",
    "inputs": {
     "data": "payoff.data"
    },
    "params": {
     "name": "weighted_payoff",
     "expr": "payoff * share"
    }
   },
   {
    "id": "value",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Expected payoff and option value",
    "inputs": {
     "data": "weighted.data"
    },
    "params": {
     "group_by": [],
     "aggregates": [
      {
       "fn": "sum",
       "column": "weighted_payoff",
       "name": "expected_payoff"
      },
      {
       "fn": "sum",
       "column": "share",
       "name": "total_probability"
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Price distribution after a year and the call's payoff",
    "inputs": {
     "data": "payoff.data"
    },
    "params": {
     "x": "price",
     "type": "bar",
     "primary": [
      "share",
      "payoff"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Cox, Ross and Rubinstein (1979) model a share price that moves up by a factor u or down by d = 1/u each period. After n periods with j up-moves the price is S₀·u^j·d^(n−j), and j is binomial: the tree recombines, so n + 1 prices remain.\n\nA call option pays max(S − K, 0) at expiry. Under the risk-neutral probability q = (1 + r − d)/(u − d) its value today is the discounted expected payoff. With q the chain gives the price distribution; the next steps compute each price, its payoff, and the expected payoff. As n grows the tree converges to the Black–Scholes formula. Here the chain counts up-moves, so every state moves up with chance q or stays (a down-move) each month. This is a teaching model of a mechanism, not financial advice.\n\nReferences: Cox, J. C., Ross, S. A., & Rubinstein, M. (1979). Option pricing: a simplified approach. Journal of Financial Economics, 7(3), 229–263; Black, F., & Scholes, M. (1973). The pricing of options and corporate liabilities. Journal of Political Economy, 81(3), 637–654; Hull, J. C. (2017). Options, Futures, and Other Derivatives (10th ed.), ch. 13. Pearson\n\nData: The up-probability follows from the chosen up and down factors and interest rate; no observed prices.",
  "theory": "Cox, Ross and Rubinstein (1979) model a share price that moves up by a factor u or down by d = 1/u each period. After n periods with j up-moves the price is S₀·u^j·d^(n−j), and j is binomial: the tree recombines, so n + 1 prices remain.\n\nA call option pays max(S − K, 0) at expiry. Under the risk-neutral probability q = (1 + r − d)/(u − d) its value today is the discounted expected payoff. With q the chain gives the price distribution; the next steps compute each price, its payoff, and the expected payoff. As n grows the tree converges to the Black–Scholes formula. Here the chain counts up-moves, so every state moves up with chance q or stays (a down-move) each month. This is a teaching model of a mechanism, not financial advice.",
  "references": [
   "Cox, J. C., Ross, S. A., & Rubinstein, M. (1979). Option pricing: a simplified approach. Journal of Financial Economics, 7(3), 229–263",
   "Black, F., & Scholes, M. (1973). The pricing of options and corporate liabilities. Journal of Political Economy, 81(3), 637–654",
   "Hull, J. C. (2017). Options, Futures, and Other Derivatives (10th ed.), ch. 13. Pearson"
  ],
  "exercises": [
   "Discount the expected payoff by 12 months at 0.5 %: what is the option worth today?",
   "Change the strike to €120 in the payoff step. How much is the option worth now?",
   "Which price is most likely after a year, and how likely is it?"
  ],
  "data": "The up-probability follows from the chosen up and down factors and interest rate; no observed prices."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Binomial tree: a share price and an option: a short tour",
   "steps": [
    {
     "title": "Binomial tree: a share price and an option",
     "text": "A share of €100 moves up 10 % or down 9.1 % every month. The Markov chain computes the chance of every price after a year, and the steps after it compute the value of a call option the textbook way.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Cox, Ross and Rubinstein (1979) model a share price that moves up by a factor u or down by d = 1/u each period. After n periods with j up-moves the price is S₀·u^j·d^(n−j), and j is binomial: the tree recombines, so n + 1 prices remain.",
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
     "text": "Try these:\n\n1. Discount the expected payoff by 12 months at 0.5 %: what is the option worth today?\n2. Change the strike to €120 in the payoff step. How much is the option worth now?\n3. Which price is most likely after a year, and how likely is it?"
    }
   ]
  }
 }
}
