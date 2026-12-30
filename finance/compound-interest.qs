{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "compound-interest",
 "title": "Compound interest and inflation",
 "version": 1,
 "field": "finance",
 "description": "Two savers each put €100 a month aside for 40 years. One earns 2 %, the other 6 %. The model shows how interest on interest makes the difference, and what inflation leaves of it.",
 "assistant": {
  "main_variable": "balance_high"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Brealey, R. A., Myers, S. C., & Allen, F. (2020). Principles of Corporate Finance (13th ed.). McGraw-Hill, ch. 2 (present value)",
   "embedded": {
    "columns": [
     "name",
     "kind",
     "equation",
     "inflows",
     "outflows",
     "table",
     "group",
     "units",
     "doc"
    ],
    "rows": [
     [
      "balance_low",
      "stock",
      "0",
      "growth_low",
      "",
      "",
      "Savings",
      "€",
      "Balance at the low rate"
     ],
     [
      "balance_high",
      "stock",
      "0",
      "growth_high",
      "",
      "",
      "Savings",
      "€",
      "Balance at the high rate"
     ],
     [
      "deposited",
      "stock",
      "0",
      "deposit",
      "",
      "",
      "Savings",
      "€",
      "Money deposited"
     ],
     [
      "deposit",
      "flow",
      "monthly_deposit * 12",
      "",
      "",
      "",
      "Savings",
      "€/year",
      "Deposits per year"
     ],
     [
      "growth_low",
      "flow",
      "rate_low * balance_low + monthly_deposit * 12",
      "",
      "",
      "",
      "Savings",
      "€/year",
      "Interest plus deposits, low rate"
     ],
     [
      "growth_high",
      "flow",
      "rate_high * balance_high + monthly_deposit * 12",
      "",
      "",
      "",
      "Savings",
      "€/year",
      "Interest plus deposits, high rate"
     ],
     [
      "price_level",
      "stock",
      "1",
      "inflation_flow",
      "",
      "",
      "Prices",
      "",
      "Price level (1 at the start)"
     ],
     [
      "inflation_flow",
      "flow",
      "inflation * price_level",
      "",
      "",
      "",
      "Prices",
      "1/year",
      "Prices rise by the inflation rate"
     ],
     [
      "real_high",
      "aux",
      "balance_high / price_level",
      "",
      "",
      "",
      "Prices",
      "€ of today",
      "High balance in today's money"
     ],
     [
      "doubling_years_high",
      "aux",
      "72 / (rate_high * 100)",
      "",
      "",
      "",
      "Theory",
      "years",
      "Rule of 72 at the high rate"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "monthly_deposit",
      100,
      "Deposit per month (€)"
     ],
     [
      "rate_low",
      0.02,
      "Low interest rate per year"
     ],
     [
      "rate_high",
      0.06,
      "High interest rate per year"
     ],
     [
      "inflation",
      0.02,
      "Inflation per year"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": []
   }
  }
 },
 "variants": {
  "high_inflation": {
   "of": "constants",
   "title": "Inflation 5 %",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "inflation"
     },
     "column": "value",
     "value": 0.05,
     "was": 0.02
    }
   ]
  }
 },
 "scenarios": {
  "high_inflation": {
   "title": "Inflation 5 %",
   "variants": [
    "high_inflation"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "compound-interest",
  "title": "Compound interest and inflation",
  "steps": [
   {
    "id": "eq",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "equations"
    }
   },
   {
    "id": "k",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constants"
    }
   },
   {
    "id": "lk",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "tables"
    }
   },
   {
    "id": "sim",
    "module": "sim.system_dynamics",
    "version": "1.1.0",
    "inputs": {
     "equations": "eq.data",
     "constants": "k.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 0,
     "stop": 40,
     "dt": 0.08333333333333333,
     "save_every": 2
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Savings over 40 years",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "balance_high",
      "balance_low",
      "deposited",
      "real_high"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "With compound interest the balance B grows by r·B plus the deposits: dB/dt = r·B + d. Without deposits money doubles in about 72/r years (the rule of 72; r in percent). Over decades the interest on interest dwarfs the deposits.\n\nInflation i erodes what the money buys. The real value is the balance discounted by the price level, which grows by i per year; the real return is about r − i. Continuous compounding is used here; the yearly-compounded figures differ slightly. This is a teaching model of a mechanism, not financial advice.\n\nReferences: Brealey, R. A., Myers, S. C., & Allen, F. (2020). Principles of Corporate Finance (13th ed.). McGraw-Hill, ch. 2 (present value); Bodie, Z., Kane, A., & Marcus, A. J. (2021). Investments (12th ed.), ch. 5. McGraw-Hill\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "With compound interest the balance B grows by r·B plus the deposits: dB/dt = r·B + d. Without deposits money doubles in about 72/r years (the rule of 72; r in percent). Over decades the interest on interest dwarfs the deposits.\n\nInflation i erodes what the money buys. The real value is the balance discounted by the price level, which grows by i per year; the real return is about r − i. Continuous compounding is used here; the yearly-compounded figures differ slightly. This is a teaching model of a mechanism, not financial advice.",
  "references": [
   "Brealey, R. A., Myers, S. C., & Allen, F. (2020). Principles of Corporate Finance (13th ed.). McGraw-Hill, ch. 2 (present value)",
   "Bodie, Z., Kane, A., & Marcus, A. J. (2021). Investments (12th ed.), ch. 5. McGraw-Hill"
  ],
  "exercises": [
   "After 40 years, how much of the high balance is interest?",
   "Check the rule of 72: in how many years does a single sum double at 6 %?",
   "What is the real value of the high balance with 5 % inflation?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Compound interest and inflation: a short tour",
   "steps": [
    {
     "title": "Compound interest and inflation",
     "text": "Two savers each put €100 a month aside for 40 years. One earns 2 %, the other 6 %. The model shows how interest on interest makes the difference, and what inflation leaves of it.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "With compound interest the balance B grows by r·B plus the deposits: dB/dt = r·B + d. Without deposits money doubles in about 72/r years (the rule of 72; r in percent). Over decades the interest on interest dwarfs the deposits.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "Read the result",
     "text": "The app traces why the main variable moves as it does, back through the equations; it does not guess.",
     "action": "ask",
     "ask": "Why does Balance at the high rate [€] change like this?",
     "object": {
      "type": "chart",
      "variable": "balance_high"
     },
     "needs_run": true
    },
    {
     "title": "Compare the scenarios",
     "text": "Running the model runs the base and every scenario. Compare them with the base.",
     "action": "ask",
     "ask": "Compare the scenarios with the base",
     "object": {
      "type": "scenarios"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. After 40 years, how much of the high balance is interest?\n2. Check the rule of 72: in how many years does a single sum double at 6 %?\n3. What is the real value of the high balance with 5 % inflation?"
    }
   ]
  }
 }
}
