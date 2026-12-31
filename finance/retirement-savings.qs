{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "retirement-savings",
 "title": "Retirement savings under uncertain returns",
 "version": 1,
 "field": "finance",
 "description": "Someone saves €300 a month for 35 years. The average return is uncertain, so the Monte Carlo step runs the plan 300 times with different returns and shows the range of outcomes. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "balance"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Bodie, Z., Kane, A., & Marcus, A. J. (2021). Investments (12th ed.), ch. 5 and 21. McGraw-Hill",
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
      "balance",
      "stock",
      "0",
      "growth",
      "",
      "",
      "Savings",
      "€",
      "Savings balance"
     ],
     [
      "growth",
      "flow",
      "average_return * balance + monthly_deposit * 12",
      "",
      "",
      "",
      "Savings",
      "€/year",
      "Return plus deposits"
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
      300,
      "Deposit per month (€)"
     ],
     [
      "average_return",
      0.05,
      "Average return per year (drawn per run)"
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
  },
  "choices": {
   "title": "Your choices",
   "description": "Your savings plan and what you expect of it.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "deposit",
      300
     ],
     [
      "mean_return",
      0.05
     ],
     [
      "spread",
      0.02
     ],
     [
      "n_years",
      35
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "years": {
   "title": "Years of saving",
   "description": "The values of year along the curve. One row per value.",
   "embedded": {
    "columns": [
     "year"
    ],
    "rows": [
     [
      0
     ],
     [
      1
     ],
     [
      2
     ],
     [
      3
     ],
     [
      4
     ],
     [
      5
     ],
     [
      6
     ],
     [
      7
     ],
     [
      8
     ],
     [
      9
     ],
     [
      10
     ],
     [
      11
     ],
     [
      12
     ],
     [
      13
     ],
     [
      14
     ],
     [
      15
     ],
     [
      16
     ],
     [
      17
     ],
     [
      18
     ],
     [
      19
     ],
     [
      20
     ],
     [
      21
     ],
     [
      22
     ],
     [
      23
     ],
     [
      24
     ],
     [
      25
     ],
     [
      26
     ],
     [
      27
     ],
     [
      28
     ],
     [
      29
     ],
     [
      30
     ],
     [
      31
     ],
     [
      32
     ],
     [
      33
     ],
     [
      34
     ],
     [
      35
     ],
     [
      36
     ],
     [
      37
     ],
     [
      38
     ],
     [
      39
     ],
     [
      40
     ],
     [
      41
     ],
     [
      42
     ],
     [
      43
     ],
     [
      44
     ],
     [
      45
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "retirement-savings",
  "title": "Retirement savings under uncertain returns",
  "steps": [
   {
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices, in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "years",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Years of saving",
    "params": {
     "data": "years"
    }
   },
   {
    "id": "years_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Years of saving, with the constants",
    "inputs": {
     "left": "years.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "fan_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Bad luck, in the middle and good luck",
    "inputs": {
     "data": "years_k.data"
    },
    "params": {
     "name": "n_months",
     "expr": "12 * year"
    }
   },
   {
    "id": "fan_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Bad luck, in the middle and good luck",
    "inputs": {
     "data": "fan_1.data"
    },
    "params": {
     "name": "r_low",
     "expr": "mean_return - 1.645 * spread"
    }
   },
   {
    "id": "fan_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Bad luck, in the middle and good luck",
    "inputs": {
     "data": "fan_2.data"
    },
    "params": {
     "name": "r_high",
     "expr": "mean_return + 1.645 * spread"
    }
   },
   {
    "id": "fan_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Bad luck, in the middle and good luck",
    "inputs": {
     "data": "fan_3.data"
    },
    "params": {
     "name": "low",
     "expr": "(deposit * n_months if abs(r_low) < 0.00001 else deposit * ((1 + r_low / 12) ** n_months - 1) / (r_low / 12)) if year <= n_years else 0 / 0"
    }
   },
   {
    "id": "fan_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Bad luck, in the middle and good luck",
    "inputs": {
     "data": "fan_4.data"
    },
    "params": {
     "name": "middle",
     "expr": "(deposit * n_months if abs(mean_return) < 0.00001 else deposit * ((1 + mean_return / 12) ** n_months - 1) / (mean_return / 12)) if year <= n_years else 0 / 0"
    }
   },
   {
    "id": "fan_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Bad luck, in the middle and good luck",
    "inputs": {
     "data": "fan_5.data"
    },
    "params": {
     "name": "high",
     "expr": "(deposit * n_months if abs(r_high) < 0.00001 else deposit * ((1 + r_high / 12) ** n_months - 1) / (r_high / 12)) if year <= n_years else 0 / 0"
    }
   },
   {
    "id": "fan",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Bad luck, in the middle and good luck",
    "inputs": {
     "data": "fan_6.data"
    },
    "params": {
     "name": "paid",
     "expr": "(deposit * n_months) if year <= n_years else 0 / 0"
    }
   },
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
     "stop": 35,
     "dt": 0.08333333333333333,
     "save_every": 2
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Savings with the expected return",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "balance",
      "deposited"
     ]
    }
   },
   {
    "id": "c_low",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Bad luck, €",
    "inputs": {
     "data": "fan.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "low"
     ],
     "type": "line",
     "names": [
      {
       "column": "low",
       "name": "Bad luck, €"
      }
     ],
     "colours": [
      {
       "name": "low",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Savings with bad luck (1 in 20 is worse), euros"
    }
   },
   {
    "id": "c_mid",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "In the middle, €",
    "inputs": {
     "data": "fan.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "middle"
     ],
     "type": "line",
     "names": [
      {
       "column": "middle",
       "name": "In the middle, €"
      }
     ],
     "colours": [
      {
       "name": "middle",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Savings in the middle, euros, by the number of years"
    }
   },
   {
    "id": "c_fan",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Your savings",
    "inputs": {
     "data": "fan.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "high",
      "middle",
      "low",
      "paid"
     ],
     "type": "lines",
     "names": [
      {
       "column": "high",
       "name": "Good luck (1 in 20 is better)"
      },
      {
       "column": "middle",
       "name": "In the middle"
      },
      {
       "column": "low",
       "name": "Bad luck (1 in 20 is worse)"
      },
      {
       "column": "paid",
       "name": "Paid in"
      }
     ],
     "colours": [
      {
       "name": "high",
       "colour": "green"
      },
      {
       "name": "middle",
       "colour": "blue"
      },
      {
       "name": "low",
       "colour": "orange"
      },
      {
       "name": "paid",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Savings, euros, by the number of years"
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "300 runs with uncertain returns",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "average_return",
       "distribution": "normal",
       "mean": 0.05,
       "sd": 0.02
      }
     ],
     "runs": 300,
     "sampling": "latin_hypercube",
     "seed": 1,
     "outputs": [
      "balance"
     ],
     "confidence": 0.95
    }
   },
   {
    "id": "draws",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every run with your choices",
    "inputs": {
     "left": "mc.draws",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "runs_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What every run yields",
    "inputs": {
     "data": "draws.data"
    },
    "params": {
     "name": "r",
     "expr": "mean_return + (average_return - 0.05) / 0.02 * spread"
    }
   },
   {
    "id": "runs_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What every run yields",
    "inputs": {
     "data": "runs_1.data"
    },
    "params": {
     "name": "n_months",
     "expr": "12 * n_years"
    }
   },
   {
    "id": "runs_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What every run yields",
    "inputs": {
     "data": "runs_2.data"
    },
    "params": {
     "name": "final",
     "expr": "deposit * n_months if abs(r) < 0.00001 else deposit * ((1 + r / 12) ** n_months - 1) / (r / 12)"
    }
   },
   {
    "id": "runs_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What every run yields",
    "inputs": {
     "data": "runs_3.data"
    },
    "params": {
     "name": "paid",
     "expr": "deposit * n_months"
    }
   },
   {
    "id": "runs_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What every run yields",
    "inputs": {
     "data": "runs_4.data"
    },
    "params": {
     "name": "less",
     "expr": "100 if final < paid else 0"
    }
   },
   {
    "id": "runs_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What every run yields",
    "inputs": {
     "data": "runs_5.data"
    },
    "params": {
     "name": "thousand",
     "expr": "final / 1000"
    }
   },
   {
    "id": "runs",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What every run yields",
    "inputs": {
     "data": "runs_6.data"
    },
    "params": {
     "name": "bin",
     "expr": "min(floor(thousand / 50) * 50, 1500)"
    }
   },
   {
    "id": "hist",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Runs per amount",
    "inputs": {
     "data": "runs.data"
    },
    "params": {
     "group_by": [
      "bin"
     ],
     "aggregates": [
      {
       "fn": "count",
       "column": "run",
       "name": "n"
      }
     ]
    }
   },
   {
    "id": "hist_sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order",
    "inputs": {
     "data": "hist.data"
    },
    "params": {
     "by": [
      {
       "column": "bin"
      }
     ]
    }
   },
   {
    "id": "c_hist",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Runs",
    "inputs": {
     "data": "hist_sorted.data"
    },
    "params": {
     "x": "bin",
     "primary": [
      "n"
     ],
     "type": "bar",
     "names": [
      {
       "column": "n",
       "name": "Runs"
      }
     ],
     "colours": [
      {
       "name": "n",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Runs per final amount, in classes of 50 thousand euros"
    }
   },
   {
    "id": "order",
    "module": "data.rank",
    "version": "1.0.0",
    "title": "From low to high",
    "inputs": {
     "data": "runs.data"
    },
    "params": {
     "column": "final",
     "ties": "first",
     "into": "place"
    }
   },
   {
    "id": "p95",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "One in twenty is higher",
    "inputs": {
     "data": "order.data"
    },
    "params": {
     "where": [
      {
       "column": "place",
       "op": "==",
       "value": 286
      }
     ]
    }
   },
   {
    "id": "p5",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "One in twenty is lower",
    "inputs": {
     "data": "order.data"
    },
    "params": {
     "where": [
      {
       "column": "place",
       "op": "==",
       "value": 15
      }
     ]
    }
   },
   {
    "id": "sum",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "All runs together",
    "inputs": {
     "data": "runs.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "median",
       "column": "final",
       "name": "middle"
      },
      {
       "fn": "mean",
       "column": "final",
       "name": "mean"
      },
      {
       "fn": "mean",
       "column": "less",
       "name": "less"
      },
      {
       "fn": "max",
       "column": "paid",
       "name": "paid"
      }
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A single forecast with an assumed return hides the risk. Monte Carlo simulation draws the uncertain inputs many times and gives a distribution of outcomes: a median and a band between the 5th and 95th percentile.\n\nHere each run draws one average return for the whole period (normal, mean 5 %, standard deviation 2 %): the uncertainty about the long-run average, not year-to-year swings, which would widen the band further. Compound growth turns a small spread in returns into a wide spread in the final balance. This is a teaching model of a mechanism, not financial advice.\n\nReferences: Bodie, Z., Kane, A., & Marcus, A. J. (2021). Investments (12th ed.), ch. 5 and 21. McGraw-Hill; Glasserman, P. (2003). Monte Carlo Methods in Financial Engineering, ch. 1. Springer\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "A single forecast with an assumed return hides the risk. Monte Carlo simulation draws the uncertain inputs many times and gives a distribution of outcomes: a median and a band between the 5th and 95th percentile.\n\nHere each run draws one average return for the whole period (normal, mean 5 %, standard deviation 2 %): the uncertainty about the long-run average, not year-to-year swings, which would widen the band further. Compound growth turns a small spread in returns into a wide spread in the final balance. This is a teaching model of a mechanism, not financial advice.",
  "references": [
   "Bodie, Z., Kane, A., & Marcus, A. J. (2021). Investments (12th ed.), ch. 5 and 21. McGraw-Hill",
   "Glasserman, P. (2003). Monte Carlo Methods in Financial Engineering, ch. 1. Springer"
  ],
  "exercises": [
   "What are the 5th, 50th and 95th percentiles of the final balance?",
   "Lower the spread of the return to 1 %. How much narrower is the band?",
   "How much of the median balance is deposits, how much return?"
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
    "id": "deposit",
    "label": "Deposit a month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "deposit"
     },
     "column": "value"
    },
    "min": 50,
    "max": 1500,
    "step": 25,
    "unit": "euros",
    "note": "Start value 300."
   },
   {
    "id": "n_years",
    "label": "Years of saving",
    "cell": {
     "data": "choices",
     "row": {
      "name": "n_years"
     },
     "column": "value"
    },
    "min": 5,
    "max": 45,
    "step": 1,
    "unit": "years",
    "note": "Start value 35."
   },
   {
    "id": "mean_return",
    "label": "Average return",
    "cell": {
     "data": "choices",
     "row": {
      "name": "mean_return"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.1,
    "step": 0.005,
    "unit": "a year",
    "note": "Start value 0.05. Do not forget to take off costs and inflation."
   },
   {
    "id": "spread",
    "label": "Uncertainty about that return",
    "cell": {
     "data": "choices",
     "row": {
      "name": "spread"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.04,
    "step": 0.0025,
    "unit": "",
    "note": "Start value 0.02. Savings account almost 0, shares a lot."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Nobody knows what your pension will be\n\n*This example was made with AI. It is for educational purposes only.*\n\nYou save {{k_row.monthly_deposit | decimals 0 | thousands}} euros a month for 35 years. On average it yields 5% a year. A calculator on the internet then says: you will have {{sim.data.balance | time = last | decimals 0 | thousands}} euros. But that is one number for an uncertain future. This model calculates it 300 times, each time with a different return. The outcomes run from {{mc.bands.balance_p5 | time = 35 | decimals 0 | thousands}} to {{mc.bands.balance_p95 | time = 35 | decimals 0 | thousands}} euros, and one in ten falls outside even that.\n\n**What you learn here:** why one forecast is not enough, how to calculate with uncertainty, and which knobs you have yourself."
   },
   {
    "type": "chart",
    "step": "c_fan"
   },
   {
    "type": "text",
    "text": "In the first ten years the lines hardly differ. The uncertainty is all at the end. The good luck is much further away from the middle than the bad luck: interest on interest stretches the upper side."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe model draws an average return for each run, as if from a bag. Usually something around {{choice_row.mean_return | percent | decimals 0 | thousands}}, sometimes 2%, sometimes 8%. Then it calculates month by month:\n\n**savings = savings × (1 + return ÷ 12) + deposit**\n\nIt does this 300 times and then sorts the outcomes. The one in the middle is the **median**. One in twenty is lower than the lower border, one in twenty is higher than the upper one. This is called **Monte Carlo simulation**, after the casino."
   },
   {
    "type": "text",
    "text": "## Make your own plan\n\nPredict first, then move the sliders.\n\n1. Suppose you want to be 95% sure of 200,000 euros. How much must you deposit?\n2. Choose something safe: 2% return and no uncertainty. Is the outcome better or worse than bad luck at 5%?\n3. Which gives more: five more years, or a hundred euros more a month?"
   },
   {
    "type": "sliders",
    "text": "**Paid in:** {{sum.paid | decimals 0 | thousands}} euros, with your choices **{{sum.paid | choices | decimals 0 | thousands}} euros**\n\n**In the middle:** {{sum.middle | decimals 0 | thousands}} euros, with your choices **{{sum.middle | choices | decimals 0 | thousands}} euros**\n\n**One in twenty is lower than:** {{p5.final | decimals 0 | thousands}} euros, with your choices **{{p5.final | choices | decimals 0 | thousands}} euros**\n\n**One in twenty is higher than:** {{p95.final | decimals 0 | thousands}} euros, with your choices **{{p95.final | choices | decimals 0 | thousands}} euros**"
   },
   {
    "type": "chart",
    "step": "c_mid"
   },
   {
    "type": "chart",
    "step": "c_low"
   },
   {
    "type": "chart",
    "step": "c_hist"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nYou have no say in the return. You do in the deposit, the years and the costs. A plan that works only if everything goes well is not a plan. That is why you look at the lower border and not only at the middle."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 300 euros a month for 35 years. What have you paid in? *(126,000 euros.)*\n2. **By hand:** 2% costs instead of 0.5% on a return of 6%. Try 0.04 and 0.055 in the model. What do the costs take?\n3. **Think:** 5% return and 2% inflation. Which number do you set to see what you can buy with it later?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEach run has the same return every year. Real markets jump, and that makes the spread larger. Tax, costs and inflation are left out. This is a model to learn from. **It is not financial advice.**"
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Metropolis, N., & Ulam, S. (1949). The Monte Carlo method. *Journal of the American Statistical Association*, 44(247), 335–341.\n\n**The theory**\n\n- OpenStax Contemporary Mathematics, [Investments](https://openstax.org/books/contemporary-mathematics/pages/6-7-investments).\n\n**Going further**\n\n- Investor.gov, [Sequence risk](https://www.investor.gov/introduction-investing/investing-basics/glossary/sequence-risk). Why the order of good and bad years counts.\n- Bodie, Z., Kane, A., & Marcus, A. J. (2021). *Investments* (12th ed.). McGraw-Hill."
   }
  ],
  "questions": [
   {
    "question": "Why is the average higher than the middle?",
    "answer": "A few very lucky runs pull the average up. If someone promises you an 'average return', ask what half the people get."
   },
   {
    "question": "Do bad years matter that much? They are part of the average, aren't they?",
    "answer": "Yes, and the order counts too. A crash just before you retire hits much harder than one in the beginning, when there is little in it. This model does not show that, because it draws one average for the whole period."
   },
   {
    "question": "What do pension funds do?",
    "answer": "They calculate with thousands of such futures, with shares, interest and inflation, and with people who live longer than expected."
   }
  ],
  "tour": {
   "title": "Retirement savings under uncertain returns: a short tour",
   "steps": [
    {
     "title": "Retirement savings under uncertain returns",
     "text": "Someone saves €300 a month for 35 years. The average return is uncertain, so the Monte Carlo step runs the plan 300 times with different returns and shows the range of outcomes.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A single forecast with an assumed return hides the risk. Monte Carlo simulation draws the uncertain inputs many times and gives a distribution of outcomes: a median and a band between the 5th and 95th percentile.",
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
     "ask": "Why does Savings balance [€] change like this?",
     "object": {
      "type": "chart",
      "variable": "balance"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What are the 5th, 50th and 95th percentiles of the final balance?\n2. Lower the spread of the return to 1 %. How much narrower is the band?\n3. How much of the median balance is deposits, how much return?"
    }
   ]
  }
 }
}
