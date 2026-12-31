{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "compound-interest",
 "title": "Compound interest and inflation",
 "version": 1,
 "field": "finance",
 "description": "Two savers each put €100 a month aside for 40 years. One earns 2 %, the other 6 %. The model shows how interest on interest makes the difference, and what inflation leaves of it. This example was made with AI. It is for educational purposes only.",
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
     "stop": 40,
     "dt": 0.08333333333333333,
     "save_every": 2
    }
   },
   {
    "id": "late",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Ten years later",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": "<=",
       "value": 30.01
      }
     ]
    }
   },
   {
    "id": "late_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Whoever starts ten years later",
    "inputs": {
     "data": "late.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "c_real",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "In money of today, €",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "real_high"
     ],
     "type": "line",
     "names": [
      {
       "column": "real_high",
       "name": "In money of today, €"
      }
     ],
     "colours": [
      {
       "name": "real_high",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Savings with the high interest, in money of today"
    }
   },
   {
    "id": "c_l",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Low interest, €",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "balance_low"
     ],
     "type": "line",
     "names": [
      {
       "column": "balance_low",
       "name": "Low interest, €"
      }
     ],
     "colours": [
      {
       "name": "balance_low",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Savings with the low interest, euros, per year"
    }
   },
   {
    "id": "c_h",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "High interest, €",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "balance_high"
     ],
     "type": "line",
     "names": [
      {
       "column": "balance_high",
       "name": "High interest, €"
      }
     ],
     "colours": [
      {
       "name": "balance_high",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Savings with the high interest, euros, per year"
    }
   },
   {
    "id": "c_all",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two savings accounts",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "balance_high",
      "balance_low",
      "deposited"
     ],
     "type": "lines",
     "names": [
      {
       "column": "balance_high",
       "name": "High interest"
      },
      {
       "column": "balance_low",
       "name": "Low interest"
      },
      {
       "column": "deposited",
       "name": "Paid in"
      }
     ],
     "colours": [
      {
       "name": "balance_high",
       "colour": "green"
      },
      {
       "name": "balance_low",
       "colour": "blue"
      },
      {
       "name": "deposited",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Euros, per year"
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
    "id": "two",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Early and late",
    "inputs": {
     "left": "at_end.data",
     "right": "late_end.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_late"
    }
   },
   {
    "id": "loss",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What starting ten years later costs",
    "inputs": {
     "data": "two.data"
    },
    "params": {
     "name": "share",
     "expr": "1 - balance_high_late / balance_high"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "monthly_deposit",
    "label": "Deposit a month",
    "cell": {
     "data": "constants",
     "row": {
      "name": "monthly_deposit"
     },
     "column": "value"
    },
    "min": 10,
    "max": 1000,
    "step": 10,
    "unit": "euros",
    "note": "Start value 100."
   },
   {
    "id": "rate_high",
    "label": "High interest",
    "cell": {
     "data": "constants",
     "row": {
      "name": "rate_high"
     },
     "column": "value"
    },
    "min": 0.005,
    "max": 0.12,
    "step": 0.005,
    "unit": "a year",
    "note": "0.06 is 6%. World shares yielded about that much on average, with large ups and downs."
   },
   {
    "id": "rate_low",
    "label": "Low interest",
    "cell": {
     "data": "constants",
     "row": {
      "name": "rate_low"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.12,
    "step": 0.005,
    "unit": "a year",
    "note": "0.02 is 2%."
   },
   {
    "id": "inflation",
    "label": "Inflation",
    "cell": {
     "data": "constants",
     "row": {
      "name": "inflation"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.1,
    "step": 0.005,
    "unit": "a year",
    "note": "Start value 0.02."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Interest on interest\n\n*This example was made with AI. It is for educational purposes only.*\n\nTwo friends each put aside {{k_row.monthly_deposit | decimals 0 | thousands}} euros a month for forty years. One gets {{k_row.rate_low | percent | decimals 0 | thousands}} interest, the other {{k_row.rate_high | percent | decimals 0 | thousands}}. They pay in exactly the same: {{sim.data.deposited | time = last | decimals 0 | thousands}} euros. In the end one has {{sim.data.balance_low | time = last | decimals 0 | thousands}} euros and the other {{sim.data.balance_high | time = last | decimals 0 | thousands}}.\n\n**What you learn here:** why a small difference in interest becomes so large, why starting early counts so much, and what inflation takes away."
   },
   {
    "type": "chart",
    "step": "c_all"
   },
   {
    "type": "text",
    "text": "In the first ten years you hardly see a difference. After that the lines drift apart, and faster all the time. In the end the high account grows more in one year from interest than from what is paid in."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEvery month two things are added:\n\n- **your deposit**, always the same\n- **interest**, a percentage of everything that is already there\n\nAnd that includes the interest from before. So you get **interest on interest**. A percentage of something that grows is itself growing.\n\nA handy rule: divide 72 by the interest and you know in how many years your money doubles. At 6% that is {{sim.data.doubling_years_high | time = last | decimals 0 | thousands}} years, at 2% it is 36.\n\nMeanwhile everything gets more expensive. With an inflation of {{k_row.inflation | percent | decimals 0 | thousands}} the {{sim.data.balance_high | time = last | decimals 0 | thousands}} euros buy as much as {{sim.data.real_high | time = last | decimals 0 | thousands}} euros do now."
   },
   {
    "type": "text",
    "text": "## Your own savings plan\n\nPredict first, then move the sliders.\n\n1. Set the high interest to 0.07. How much difference does one per cent make after forty years?\n2. Set the inflation to 0.06, just as high as the interest. What have you gained in money of today?\n3. Which helps more: twice the deposit, or twice the interest (0.12)?"
   },
   {
    "type": "sliders",
    "text": "**High interest, after 40 years:** {{sim.data.balance_high | time = last | decimals 0 | thousands}} euros, with your choices **{{sim.data.balance_high | time = last | choices | decimals 0 | thousands}} euros**\n\n**Low interest:** {{sim.data.balance_low | time = last | decimals 0 | thousands}} euros, with your choices **{{sim.data.balance_low | time = last | choices | decimals 0 | thousands}} euros**\n\n**The high one in money of today:** {{sim.data.real_high | time = last | decimals 0 | thousands}} euros, with your choices **{{sim.data.real_high | time = last | choices | decimals 0 | thousands}} euros**\n\n**What you miss by starting ten years later:** {{loss.share | percent | decimals 0 | thousands}}, with your choices **{{loss.share | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_h"
   },
   {
    "type": "chart",
    "step": "c_l"
   },
   {
    "type": "chart",
    "step": "c_real"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWhoever starts ten years later pays in a quarter less, but ends up with about half. The first euros work the longest. Costs work in the same way, but against you: one per cent of costs a year takes a large bite out of the final amount."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 1,000 euros at 5% for three years. *(1,000 × 1.05³ = 1,157.63.)*\n2. **By hand:** in how many years does it double at 3%? *(72 ÷ 3 = 24.)*\n3. **By hand:** the interest is 6% and the inflation 2%. How much do you really gain? *(About 4%.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe interest is the same every year, and there is no tax and no cost. In reality it goes up and down. This is a model to learn from. **It is not financial advice.**"
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Bernoulli, J. (1690). Quaestiones nonnullae de usuris. *Acta Eruditorum*, 219–223. On interest on interest; this is how the number e was found.\n\n**The theory**\n\n- OpenStax Contemporary Mathematics, [Compound interest](https://openstax.org/books/contemporary-mathematics/pages/6-4-compound-interest).\n\n**Going further**\n\n- Investor.gov, [Compound interest calculator](https://www.investor.gov/introduction-investing/investing-basics/glossary/compound-interest-calculator). Information from the American regulator.\n- Brealey, R. A., Myers, S. C., & Allen, F. (2020). *Principles of Corporate Finance* (13th ed.), chapter 2. McGraw-Hill."
   }
  ],
  "questions": [
   {
    "question": "Where do I get 6%?",
    "answer": "Not in a savings account. Shares have yielded that over long periods, but in some years they lost a third. The example on saving for retirement shows what that uncertainty does."
   },
   {
    "question": "Does this work with debts too?",
    "answer": "Yes, and that is the dangerous side. With 15% on a credit card a debt doubles in five years if you pay nothing."
   },
   {
    "question": "Did Einstein call this the eighth wonder of the world?",
    "answer": "Everyone says so, but nobody has ever found where he said it."
   }
  ],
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
