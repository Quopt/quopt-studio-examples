{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "mortgage",
 "title": "Mortgage: annuity or linear repayment",
 "version": 1,
 "field": "finance",
 "description": "Two €300,000 mortgages over 30 years at 4 %: an annuity with a fixed monthly payment, and a linear loan that repays the same amount every month. The model shows the payments and the interest paid.",
 "assistant": {
  "main_variable": "debt_annuity"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Brealey, R. A., Myers, S. C., & Allen, F. (2020). Principles of Corporate Finance (13th ed.). McGraw-Hill, ch. 2.4 (annuities)",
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
      "debt_annuity",
      "stock",
      "loan",
      "",
      "repay_annuity",
      "",
      "Annuity",
      "€",
      "Debt left, annuity"
     ],
     [
      "interest_annuity_total",
      "stock",
      "0",
      "interest_annuity",
      "",
      "",
      "Annuity",
      "€",
      "Interest paid so far, annuity"
     ],
     [
      "monthly_rate",
      "aux",
      "rate / 12",
      "",
      "",
      "",
      "Terms",
      "1/month",
      "Interest per month"
     ],
     [
      "annuity_payment",
      "aux",
      "loan * monthly_rate / (1 - (1 + monthly_rate) ^ (-12 * years))",
      "",
      "",
      "",
      "Annuity",
      "€/month",
      "Fixed monthly payment of the annuity"
     ],
     [
      "interest_annuity",
      "flow",
      "IF debt_annuity > 1 THEN rate * debt_annuity ELSE 0",
      "",
      "",
      "",
      "Annuity",
      "€/year",
      "Interest on the annuity debt"
     ],
     [
      "repay_annuity",
      "flow",
      "IF debt_annuity > 1 THEN annuity_payment * 12 - rate * debt_annuity ELSE 0",
      "",
      "",
      "",
      "Annuity",
      "€/year",
      "Repayment: payment minus interest"
     ],
     [
      "debt_linear",
      "stock",
      "loan",
      "",
      "repay_linear",
      "",
      "Linear",
      "€",
      "Debt left, linear"
     ],
     [
      "interest_linear_total",
      "stock",
      "0",
      "interest_linear",
      "",
      "",
      "Linear",
      "€",
      "Interest paid so far, linear"
     ],
     [
      "interest_linear",
      "flow",
      "IF debt_linear > 1 THEN rate * debt_linear ELSE 0",
      "",
      "",
      "",
      "Linear",
      "€/year",
      "Interest on the linear debt"
     ],
     [
      "repay_linear",
      "flow",
      "IF debt_linear > 1 THEN loan / years ELSE 0",
      "",
      "",
      "",
      "Linear",
      "€/year",
      "The same repayment every month"
     ],
     [
      "payment_linear",
      "aux",
      "(repay_linear + interest_linear) / 12",
      "",
      "",
      "",
      "Linear",
      "€/month",
      "Monthly payment of the linear loan"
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
      "loan",
      300000,
      "Amount borrowed (€)"
     ],
     [
      "rate",
      0.04,
      "Interest rate per year"
     ],
     [
      "years",
      30,
      "Term (years)"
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
  "high_rate": {
   "of": "constants",
   "title": "Interest 6 %",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "rate"
     },
     "column": "value",
     "value": 0.06,
     "was": 0.04
    }
   ]
  },
  "short": {
   "of": "constants",
   "title": "20 years",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "years"
     },
     "column": "value",
     "value": 20,
     "was": 30
    }
   ]
  }
 },
 "scenarios": {
  "high_rate": {
   "title": "Interest 6 %",
   "variants": [
    "high_rate"
   ]
  },
  "short": {
   "title": "20 years",
   "variants": [
    "short"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "mortgage",
  "title": "Mortgage: annuity or linear repayment",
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
     "stop": 30,
     "dt": 0.08333333333333333,
     "save_every": 2
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two mortgages over 30 years",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "annuity_payment",
      "payment_linear",
      "debt_annuity",
      "debt_linear",
      "interest_annuity_total",
      "interest_linear_total"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "An annuity pays the same amount A every period; the share of interest falls and the share of repayment rises over time. A = L·i/(1 − (1 + i)^(−n)), with L the loan, i the interest per period and n the number of periods.\n\nA linear loan repays L/n every period plus interest on what is left, so the payments start higher and fall. It pays less interest in total because the debt falls faster. Both are common in the Netherlands; the choice trades a lower start for more interest. The model works per month (dt = 1/12 year). This is a teaching model of a mechanism, not financial advice.\n\nReferences: Brealey, R. A., Myers, S. C., & Allen, F. (2020). Principles of Corporate Finance (13th ed.). McGraw-Hill, ch. 2.4 (annuities); Hull, J. C. (2017). Options, Futures, and Other Derivatives (10th ed.), ch. 4 (interest rates). Pearson\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "An annuity pays the same amount A every period; the share of interest falls and the share of repayment rises over time. A = L·i/(1 − (1 + i)^(−n)), with L the loan, i the interest per period and n the number of periods.\n\nA linear loan repays L/n every period plus interest on what is left, so the payments start higher and fall. It pays less interest in total because the debt falls faster. Both are common in the Netherlands; the choice trades a lower start for more interest. The model works per month (dt = 1/12 year). This is a teaching model of a mechanism, not financial advice.",
  "references": [
   "Brealey, R. A., Myers, S. C., & Allen, F. (2020). Principles of Corporate Finance (13th ed.). McGraw-Hill, ch. 2.4 (annuities)",
   "Hull, J. C. (2017). Options, Futures, and Other Derivatives (10th ed.), ch. 4 (interest rates). Pearson"
  ],
  "exercises": [
   "Which mortgage pays more interest in total, and how much more?",
   "In which year does the linear payment drop below the annuity payment?",
   "At 6 %, how much higher is the annuity payment than at 4 %?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Mortgage: annuity or linear repayment: a short tour",
   "steps": [
    {
     "title": "Mortgage: annuity or linear repayment",
     "text": "Two €300,000 mortgages over 30 years at 4 %: an annuity with a fixed monthly payment, and a linear loan that repays the same amount every month. The model shows the payments and the interest paid.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "An annuity pays the same amount A every period; the share of interest falls and the share of repayment rises over time. A = L·i/(1 − (1 + i)^(−n)), with L the loan, i the interest per period and n the number of periods.",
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
     "ask": "Why does Debt left, annuity [€] change like this?",
     "object": {
      "type": "chart",
      "variable": "debt_annuity"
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
     "text": "Try these:\n\n1. Which mortgage pays more interest in total, and how much more?\n2. In which year does the linear payment drop below the annuity payment?\n3. At 6 %, how much higher is the annuity payment than at 4 %?"
    }
   ]
  }
 }
}
