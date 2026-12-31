{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "binomial-option",
 "title": "Binomial tree: a share price and an option",
 "version": 1,
 "field": "finance",
 "description": "A share of €100 moves up 10 % or down 9.1 % every month. The Markov chain computes the chance of every price after a year, and the steps after it compute the value of a call option the textbook way. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "The option and the share.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "strike",
      100
     ],
     [
      "up",
      10
     ],
     [
      "interest",
      0.5
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "ways": {
   "title": "Ways to get there",
   "description": "In how many ways you can have so many good months out of twelve.",
   "embedded": {
    "columns": [
     "ups",
     "ways"
    ],
    "rows": [
     [
      0,
      1
     ],
     [
      1,
      12
     ],
     [
      2,
      66
     ],
     [
      3,
      220
     ],
     [
      4,
      495
     ],
     [
      5,
      792
     ],
     [
      6,
      924
     ],
     [
      7,
      792
     ],
     [
      8,
      495
     ],
     [
      9,
      220
     ],
     [
      10,
      66
     ],
     [
      11,
      12
     ],
     [
      12,
      1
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
  "id": "binomial-option",
  "title": "Binomial tree: a share price and an option",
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
    "id": "ways",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Ways to get there",
    "params": {
     "data": "ways"
    }
   },
   {
    "id": "tree_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The end of the tree with your choices",
    "inputs": {
     "left": "ways.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "tree_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_c.data"
    },
    "params": {
     "name": "u",
     "expr": "1 + up / 100"
    }
   },
   {
    "id": "tree_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_1.data"
    },
    "params": {
     "name": "d",
     "expr": "1 / u"
    }
   },
   {
    "id": "tree_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_2.data"
    },
    "params": {
     "name": "q",
     "expr": "(1 + interest / 100 - d) / (u - d)"
    }
   },
   {
    "id": "tree_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_3.data"
    },
    "params": {
     "name": "chance",
     "expr": "ways * q ** ups * (1 - q) ** (12 - ups)"
    }
   },
   {
    "id": "tree_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_4.data"
    },
    "params": {
     "name": "chance_pct",
     "expr": "100 * chance"
    }
   },
   {
    "id": "tree_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_5.data"
    },
    "params": {
     "name": "price",
     "expr": "100 * u ** ups * d ** (12 - ups)"
    }
   },
   {
    "id": "tree_7",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_6.data"
    },
    "params": {
     "name": "pays",
     "expr": "max(price - strike, 0)"
    }
   },
   {
    "id": "tree_8",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_7.data"
    },
    "params": {
     "name": "part",
     "expr": "chance * pays"
    }
   },
   {
    "id": "tree",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every price after a year",
    "inputs": {
     "data": "tree_8.data"
    },
    "params": {
     "name": "total",
     "expr": "chance * price"
    }
   },
   {
    "id": "c_pays",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "What the option pays, €",
    "inputs": {
     "data": "tree.data"
    },
    "params": {
     "x": "ups",
     "primary": [
      "pays"
     ],
     "type": "line",
     "names": [
      {
       "column": "pays",
       "name": "What the option pays, €"
      }
     ],
     "colours": [
      {
       "name": "pays",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "What the option pays after a year, €, by the number of good months"
    }
   },
   {
    "id": "c_price",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Price of the share, €",
    "inputs": {
     "data": "tree.data"
    },
    "params": {
     "x": "ups",
     "primary": [
      "price"
     ],
     "type": "line",
     "names": [
      {
       "column": "price",
       "name": "Price of the share, €"
      }
     ],
     "colours": [
      {
       "name": "price",
       "colour": "grey"
      }
     ],
     "chart_size": "medium",
     "title": "Price of the share after a year, €, by the number of good months"
    }
   },
   {
    "id": "c_chance",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chance, %",
    "inputs": {
     "data": "tree.data"
    },
    "params": {
     "x": "ups",
     "primary": [
      "chance_pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "chance_pct",
       "name": "Chance, %"
      }
     ],
     "colours": [
      {
       "name": "chance_pct",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Chance of so many good months out of twelve, %"
    }
   },
   {
    "id": "win",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chance that it pays",
    "inputs": {
     "data": "tree.data"
    },
    "params": {
     "name": "win",
     "expr": "chance if price > strike else 0"
    }
   },
   {
    "id": "wins",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Chance that it pays, added up",
    "inputs": {
     "data": "win.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "win",
       "name": "chance"
      }
     ]
    }
   },
   {
    "id": "above",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Chances",
    "inputs": {
     "data": "tree.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "q",
       "name": "q"
      }
     ]
    }
   },
   {
    "id": "sums",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Added up",
    "inputs": {
     "data": "tree.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "part",
       "name": "expected"
      },
      {
       "fn": "sum",
       "column": "total",
       "name": "price"
      },
      {
       "fn": "sum",
       "column": "chance",
       "name": "chance"
      }
     ]
    }
   },
   {
    "id": "sums_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "sums.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "worth_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The value today",
    "inputs": {
     "data": "sums_c.data"
    },
    "params": {
     "name": "grow",
     "expr": "(1 + interest / 100) ** 12"
    }
   },
   {
    "id": "worth_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The value today",
    "inputs": {
     "data": "worth_1.data"
    },
    "params": {
     "name": "today",
     "expr": "expected / grow"
    }
   },
   {
    "id": "worth",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The value today",
    "inputs": {
     "data": "worth_2.data"
    },
    "params": {
     "name": "share_today",
     "expr": "price / grow"
    }
   },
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "strike",
    "label": "Price at which you may buy",
    "cell": {
     "data": "choices",
     "row": {
      "name": "strike"
     },
     "column": "value"
    },
    "min": 60,
    "max": 160,
    "step": 1,
    "unit": "euros",
    "note": "Called the **strike**."
   },
   {
    "id": "up",
    "label": "Movement of the share each month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "up"
     },
     "column": "value"
    },
    "min": 2,
    "max": 25,
    "step": 1,
    "unit": "%",
    "note": "A quiet share 5, a restless one 15."
   },
   {
    "id": "interest",
    "label": "Interest a month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "interest"
     },
     "column": "value"
    },
    "min": 0,
    "max": 1.5,
    "step": 0.1,
    "unit": "%",
    "note": "Start value 0.5."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# What is the right to buy worth?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA share costs 100 euros. For a small price you can buy a right: in a year you may buy it for {{choice_row.strike | decimals 0 | thousands}} euros, whatever it costs then. If it is worth more, you win. If it is worth less, you throw the right away. What is a fair price for that? Here it is {{worth.today | decimals 2 | thousands}} euros. And the surprise: nobody needs to know whether the share will go up.\n\n**What you learn here:** what an option is, how you calculate its price with a simple tree, and why uncertainty makes it more expensive."
   },
   {
    "type": "chart",
    "step": "c_price"
   },
   {
    "type": "chart",
    "step": "c_pays"
   },
   {
    "type": "text",
    "text": "With six good months out of twelve the share is back where it started. The option then pays nothing. Above that it goes up with the share. Below it, it stays at zero: you never lose more than the price you paid for it."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEvery month the share goes up by {{choice_row.up | decimals 0 | thousands}}% or down by the same factor. After twelve months there are thirteen possible prices.\n\nCox, Ross and Rubinstein found a clever trick. You can imitate the option with a bit of the share and a loan. The two must therefore cost the same, or someone could earn money without risk. That gives you a chance q with which you calculate:\n\n**q = (interest factor − down) ÷ (up − down)** = {{above.q | decimals 4 | thousands}}\n\nWork out what the option pays at each price, multiply it by the chance and add it up: {{sums.expected | decimals 2 | thousands}} euros in a year. In today's money that is {{worth.today | decimals 2 | thousands}}."
   },
   {
    "type": "text",
    "text": "## Set the terms\n\nPredict first, then move the sliders.\n\n1. Make the share more restless: 20%. Does the option become cheaper or more expensive? Why?\n2. Choose a strike of 120. How large is the chance that it pays, and what does it cost?\n3. Try interest 0. The option loses value. Why?"
   },
   {
    "type": "sliders",
    "text": "**Value of the option today:** {{worth.today | decimals 2 | thousands}} euros, with your choices **{{worth.today | choices | decimals 2 | thousands}} euros**\n\n**Chance that it pays, in this calculation:** {{wins.chance | percent | decimals 0 | thousands}}, with your choices **{{wins.chance | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_chance"
   },
   {
    "type": "chart",
    "step": "c_pays"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nMore uncertainty makes an option more expensive. The gains get larger and the losses do not, because below zero you simply do not use it. And your opinion about the share is nowhere in the formula: that is already in the price of 100."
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
    "text": "## Work it out yourself\n\n1. **By hand:** one month, up 10% or down 9.09%, interest 0.5%. Work out q. *((1.005 − 0.9091) ÷ (1.1 − 0.9091) = 0.502.)*\n2. **By hand:** what does the option pay after one month, up and down? What is it worth now? *(10 or 0. 0.502 × 10 ÷ 1.005 = 5.00.)*\n3. **Do it:** flip a coin twelve times, count the heads and look up the price of the share. Do it with the whole class."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nReal shares sometimes jump, and the restlessness itself changes. There is no dividend and buying costs nothing here. This is a model to learn from. **It is not financial advice.**"
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Cox, J. C., Ross, S. A., & Rubinstein, M. (1979). [Option pricing: a simplified approach](https://u.osu.edu/schroeder.9/files/2017/07/CRR79-1yy8av8.pdf). *Journal of Financial Economics*, 7(3), 229–263.\n- Black, F., & Scholes, M. (1973). The pricing of options and corporate liabilities. *Journal of Political Economy*, 81(3), 637–654.\n\n**The theory**\n\n- Hull, J. C. (2017). *Options, Futures, and Other Derivatives* (10th ed.), chapter 13. Pearson.\n\n**Going further**\n\n- MacKenzie, D. (2006). *An Engine, Not a Camera*. MIT Press. How this formula changed the markets themselves."
   }
  ],
  "questions": [
   {
    "question": "Is q the real chance that the share goes up?",
    "answer": "No. It is the chance with which the share on average yields just as much as a savings account. That is not reality, but it does give the right price for the option."
   },
   {
    "question": "Who buys something like this?",
    "answer": "People who want to be insured: an airline that is afraid of expensive fuel, a farmer who fears a low price. And people who want to gamble. For them it often goes wrong: most options end up worth nothing."
   },
   {
    "question": "What about Black and Scholes?",
    "answer": "Make the steps smaller and smaller, and this tree turns into their famous formula from 1973. The tree came later, because it is easier to explain and can also handle options that you may use earlier."
   }
  ],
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
