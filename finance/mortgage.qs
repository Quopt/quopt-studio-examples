{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "mortgage",
 "title": "Mortgage: annuity or linear repayment",
 "version": 1,
 "field": "finance",
 "description": "Two €300,000 mortgages over 30 years at 4 %: an annuity with a fixed monthly payment, and a linear loan that repays the same amount every month. The model shows the payments and the interest paid. This example was made with AI. It is for educational purposes only.",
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
    "id": "k_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The constants in one row",
    "inputs": {
     "data": "k.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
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
    "id": "c_ia",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Interest paid so far, €",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "interest_annuity_total"
     ],
     "type": "line",
     "names": [
      {
       "column": "interest_annuity_total",
       "name": "Interest paid so far, €"
      }
     ],
     "colours": [
      {
       "name": "interest_annuity_total",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Interest paid so far with the same payment every month, euros"
    }
   },
   {
    "id": "c_dl",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Debt, same repayment, €",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "debt_linear"
     ],
     "type": "line",
     "names": [
      {
       "column": "debt_linear",
       "name": "Debt, same repayment, €"
      }
     ],
     "colours": [
      {
       "name": "debt_linear",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Debt left with the same repayment every month, euros"
    }
   },
   {
    "id": "c_da",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Debt, same payment, €",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "debt_annuity"
     ],
     "type": "line",
     "names": [
      {
       "column": "debt_annuity",
       "name": "Debt, same payment, €"
      }
     ],
     "colours": [
      {
       "name": "debt_annuity",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Debt left with the same payment every month, euros"
    }
   },
   {
    "id": "pay_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Per month",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "interest_part",
     "expr": "interest_annuity / 12"
    }
   },
   {
    "id": "pay_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Per month",
    "inputs": {
     "data": "pay_1.data"
    },
    "params": {
     "name": "repay_part",
     "expr": "repay_annuity / 12"
    }
   },
   {
    "id": "pay",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Per month",
    "inputs": {
     "data": "pay_2.data"
    },
    "params": {
     "name": "annuity_month",
     "expr": "interest_part + repay_part"
    }
   },
   {
    "id": "c_parts",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Where the fixed payment goes",
    "inputs": {
     "data": "pay.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "interest_part",
      "repay_part"
     ],
     "type": "area",
     "names": [
      {
       "column": "interest_part",
       "name": "Interest"
      },
      {
       "column": "repay_part",
       "name": "Repayment"
      }
     ],
     "colours": [
      {
       "name": "interest_part",
       "colour": "grey"
      },
      {
       "name": "repay_part",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "The fixed payment split in two, euros a month, per year"
    }
   },
   {
    "id": "c_pay",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "What you pay each month",
    "inputs": {
     "data": "pay.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "annuity_month",
      "payment_linear"
     ],
     "type": "lines",
     "names": [
      {
       "column": "annuity_month",
       "name": "Same payment every month"
      },
      {
       "column": "payment_linear",
       "name": "Same repayment every month"
      }
     ],
     "colours": [
      {
       "name": "annuity_month",
       "colour": "blue"
      },
      {
       "name": "payment_linear",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "What you pay each month, euros, per year"
    }
   },
   {
    "id": "running",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "As long as there is a debt",
    "inputs": {
     "data": "pay.data"
    },
    "params": {
     "where": [
      {
       "column": "debt_annuity",
       "op": ">",
       "value": 1
      }
     ]
    }
   },
   {
    "id": "first",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The first month",
    "inputs": {
     "data": "pay.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": "==",
       "value": 0
      }
     ]
    }
   },
   {
    "id": "at_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last moment",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "extra",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Extra interest with a fixed payment",
    "inputs": {
     "data": "at_end.data"
    },
    "params": {
     "name": "more",
     "expr": "interest_annuity_total - interest_linear_total"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "rate",
    "label": "Interest a year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "rate"
     },
     "column": "value"
    },
    "min": 0.005,
    "max": 0.12,
    "step": 0.0025,
    "unit": "",
    "note": "0.04 is 4%. In 1981 it was above 0.12 in many countries, in 2021 around 0.015."
   },
   {
    "id": "years",
    "label": "Term",
    "cell": {
     "data": "constants",
     "row": {
      "name": "years"
     },
     "column": "value"
    },
    "min": 5,
    "max": 30,
    "step": 1,
    "unit": "years",
    "note": "Start value 30."
   },
   {
    "id": "loan",
    "label": "Loan",
    "cell": {
     "data": "constants",
     "row": {
      "name": "loan"
     },
     "column": "value"
    },
    "min": 50000,
    "max": 800000,
    "step": 10000,
    "unit": "euros",
    "note": "Start value 300,000."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The same loan, thousands of euros difference\n\n*This example was made with AI. It is for educational purposes only.*\n\nYou borrow {{k_row.loan | decimals 0 | thousands}} euros for a house, for {{k_row.years | decimals 0 | thousands}} years at {{k_row.rate | percent | decimals 0 | thousands}}. The bank lets you choose: pay the same amount every month, or repay the same amount every month. That sounds almost the same. But with one you pay {{sim.data.interest_annuity_total | time = last | decimals 0 | thousands}} euros in interest and with the other {{sim.data.interest_linear_total | time = last | decimals 0 | thousands}}.\n\n**What you learn here:** what the two kinds of mortgage are, where your monthly payment goes, and what the term and the interest do."
   },
   {
    "type": "chart",
    "step": "c_pay"
   },
   {
    "type": "chart",
    "step": "c_parts"
   },
   {
    "type": "text",
    "text": "Look at the second chart. In the first month {{first.interest_part | decimals 0 | thousands}} of the {{first.annuity_month | decimals 0 | thousands}} euros go to interest. Only later does the repayment take over. After ten years you still owe {{sim.data.debt_annuity | time = 10 | decimals 0 | thousands}} of the {{k_row.loan | decimals 0 | thousands}} euros."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nYou always pay interest on what you **still owe**. The faster you repay, the less interest.\n\n- **Same payment every month** (an annuity). In the beginning the debt is large, so most of it is interest. As the debt shrinks, there is more room to repay.\n- **Same repayment every month** (linear). You repay loan ÷ months, plus the interest on what is left. That starts high and gets lower all the time.\n\nThe fixed payment comes from a formula: loan × i ÷ (1 − (1 + i)^−n), with i the interest per month and n the number of months."
   },
   {
    "type": "text",
    "text": "## At the bank\n\nPredict first, then move the sliders.\n\n1. Raise the interest from 4 to 6%. How much more do you pay each month, and how much in total?\n2. Take 20 years instead of 30. How much more a month, and how much less interest?\n3. At which interest do you pay back twice the loan with a fixed payment over thirty years?"
   },
   {
    "type": "sliders",
    "text": "**Fixed payment a month:** {{first.annuity_month | decimals 0 | thousands}} euros, with your choices **{{first.annuity_month | choices | decimals 0 | thousands}} euros**\n\n**The other one, first month:** {{first.payment_linear | decimals 0 | thousands}} euros, with your choices **{{first.payment_linear | choices | decimals 0 | thousands}} euros**\n\n**Interest in total, same payment:** {{sim.data.interest_annuity_total | time = last | decimals 0 | thousands}} euros, with your choices **{{sim.data.interest_annuity_total | time = last | choices | decimals 0 | thousands}} euros**\n\n**Interest in total, same repayment:** {{sim.data.interest_linear_total | time = last | decimals 0 | thousands}} euros, with your choices **{{sim.data.interest_linear_total | time = last | choices | decimals 0 | thousands}} euros**"
   },
   {
    "type": "chart",
    "step": "c_da"
   },
   {
    "type": "chart",
    "step": "c_dl"
   },
   {
    "type": "chart",
    "step": "c_ia"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith the same repayment you pay {{extra.more | decimals 0 | thousands}} euros less in interest, but in the first years several hundred euros a month more. Most people choose the fixed payment, because they earn least when they are young. A shorter term saves much more than people think."
   },
   {
    "type": "text",
    "text": "## Questions\n\nThink of your own answer first. Then open the question."
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Work it out yourself\n\n1. **By hand:** the interest in the first month: 300,000 × 4% ÷ 12. *(1,000 euros.)*\n2. **By hand:** the first payment with the same repayment: 300,000 ÷ 360 + 1,000. *(1,833 euros.)*\n3. **Look it up:** the mortgage rate today. How large a loan fits a payment of 1,200 euros a month?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe interest is fixed for the whole term. Taxes, insurance and the value of the house are left out. This is a model to learn from. **It is not financial advice.**"
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Stevin, S. (1582). *Tafelen van interest*. Plantijn, Antwerp. The first printed interest tables. Until then bankers kept them secret.\n\n**The theory**\n\n- OpenStax Contemporary Mathematics, [Methods of savings](https://openstax.org/books/contemporary-mathematics/pages/6-6-methods-of-savings). The same formula, the other way round.\n\n**Going further**\n\n- Brealey, R. A., Myers, S. C., & Allen, F. (2020). *Principles of Corporate Finance* (13th ed.), chapter 2. McGraw-Hill."
   }
  ],
  "questions": [
   {
    "question": "So is the fixed payment a bad deal?",
    "answer": "No. You pay more interest because you use the bank's money for longer. If you do something useful with the difference, it can be worth it."
   },
   {
    "question": "What does extra repayment do?",
    "answer": "In the first years a lot. Every euro you repay early saves interest for the whole rest of the term. In the last years it hardly matters any more."
   },
   {
    "question": "Is tax in here?",
    "answer": "No. In some countries, such as the Netherlands, you may deduct the interest under conditions. That makes the difference between the two smaller."
   }
  ],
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
