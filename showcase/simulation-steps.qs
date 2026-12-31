{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "simulation-steps",
 "title": "Simulation steps: what drives growth, and how sure are we?",
 "version": 1,
 "field": "showcase",
 "description": "A subscription firm grows by marketing and referrals and loses customers by churn. A system dynamics model runs it for five years; a sensitivity analysis says which constant matters most, a Monte Carlo run gives the range of outcomes, and a Markov chain follows customers through the plans free, basic and premium. This example was made with AI. It is for educational purposes only.",
 "data": {
  "equations": {
   "title": "Equations",
   "description": "Customers grow by marketing and referral, and leave by churn.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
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
      "customers",
      "stock",
      "1000",
      "acquired",
      "churned",
      "",
      "Firm",
      "customers",
      "Customers"
     ],
     [
      "acquired",
      "flow",
      "marketing / cost_per_customer + referral_rate * customers",
      "",
      "",
      "",
      "Firm",
      "customers/month",
      "New customers per month"
     ],
     [
      "churned",
      "flow",
      "customers * churn_rate",
      "",
      "",
      "",
      "Firm",
      "customers/month",
      "Customers who leave per month"
     ],
     [
      "revenue",
      "aux",
      "customers * price",
      "",
      "",
      "",
      "Firm",
      "euro/month",
      "Revenue per month"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "marketing",
      20000,
      "Marketing budget per month (euro)"
     ],
     [
      "cost_per_customer",
      80,
      "Marketing cost per new customer (euro)"
     ],
     [
      "referral_rate",
      0.01,
      "New customers per customer per month by referral"
     ],
     [
      "churn_rate",
      0.04,
      "Share of customers leaving per month"
     ],
     [
      "price",
      25,
      "Price per customer per month (euro)"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": []
   }
  },
  "plans": {
   "title": "Moves between plans per month",
   "description": "The share of customers in a plan that move to another plan in a month.",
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
      "free",
      "free",
      0.8
     ],
     [
      "free",
      "basic",
      0.15
     ],
     [
      "free",
      "gone",
      0.05
     ],
     [
      "basic",
      "basic",
      0.85
     ],
     [
      "basic",
      "premium",
      0.08
     ],
     [
      "basic",
      "gone",
      0.07
     ],
     [
      "premium",
      "premium",
      0.93
     ],
     [
      "premium",
      "basic",
      0.04
     ],
     [
      "premium",
      "gone",
      0.03
     ],
     [
      "gone",
      "gone",
      1.0
     ]
    ]
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "simulation-steps",
  "title": "Simulation steps: what drives growth, and how sure are we?",
  "steps": [
   {
    "id": "eq",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "equations"
    },
    "title": "Equations"
   },
   {
    "id": "k",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "constants"
    },
    "title": "Constants"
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
    "id": "lim_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where it ends",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "limit",
     "expr": "marketing / cost_per_customer / (churn_rate - referral_rate)"
    }
   },
   {
    "id": "lim_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where it ends",
    "inputs": {
     "data": "lim_1.data"
    },
    "params": {
     "name": "stay",
     "expr": "1 / churn_rate"
    }
   },
   {
    "id": "lim",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where it ends",
    "inputs": {
     "data": "lim_2.data"
    },
    "params": {
     "name": "worth",
     "expr": "price / churn_rate"
    }
   },
   {
    "id": "lk",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "tables"
    },
    "title": "Tables"
   },
   {
    "id": "sim",
    "module": "sim.system_dynamics",
    "version": "1.1.0",
    "title": "Five years",
    "inputs": {
     "equations": "eq.data",
     "constants": "k.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 0,
     "stop": 60,
     "dt": 0.25,
     "save_every": 4
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Line chart",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "customers",
      "acquired",
      "churned"
     ],
     "title": "Customers and flows"
    }
   },
   {
    "id": "c_out",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Leaving per month",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "churned"
     ],
     "type": "line",
     "names": [
      {
       "column": "churned",
       "name": "Leaving per month"
      }
     ],
     "colours": [
      {
       "name": "churned",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Customers who leave per month"
    }
   },
   {
    "id": "c_in",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "New per month",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "acquired"
     ],
     "type": "line",
     "names": [
      {
       "column": "acquired",
       "name": "New per month"
      }
     ],
     "colours": [
      {
       "name": "acquired",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "New customers per month"
    }
   },
   {
    "id": "c_cust",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Customers",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "customers"
     ],
     "type": "line",
     "names": [
      {
       "column": "customers",
       "name": "Customers"
      }
     ],
     "colours": [
      {
       "name": "customers",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Customers, by month"
    }
   },
   {
    "id": "sens",
    "module": "sim.sensitivity",
    "version": "1.0.0",
    "title": "What matters most",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "method": "morris",
     "output": "customers",
     "at": "last",
     "constants": [
      {
       "name": "marketing",
       "min": 10000,
       "max": 30000
      },
      {
       "name": "cost_per_customer",
       "min": 60,
       "max": 100
      },
      {
       "name": "referral_rate",
       "min": 0.005,
       "max": 0.015
      },
      {
       "name": "churn_rate",
       "min": 0.03,
       "max": 0.06
      }
     ],
     "samples": 10,
     "levels": 4,
     "seed": 1
    }
   },
   {
    "id": "sens_s",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Size of the effect",
    "inputs": {
     "data": "sens.indices"
    },
    "params": {
     "name": "effect",
     "expr": "mu_star"
    }
   },
   {
    "id": "sens_n",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "In plain words",
    "inputs": {
     "data": "sens_s.data"
    },
    "params": {
     "column": "constant",
     "mapping": [
      {
       "from": "marketing",
       "to": "Budget"
      },
      {
       "from": "churn_rate",
       "to": "Leaving"
      },
      {
       "from": "cost_per_customer",
       "to": "Costs"
      },
      {
       "from": "referral_rate",
       "to": "Friends"
      }
     ],
     "into": "what"
    }
   },
   {
    "id": "c_sens",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Effect on customers",
    "inputs": {
     "data": "sens_n.data"
    },
    "params": {
     "x": "what",
     "primary": [
      "effect"
     ],
     "type": "bar",
     "names": [
      {
       "column": "effect",
       "name": "Effect on customers"
      }
     ],
     "colours": [
      {
       "name": "effect",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Which number has the most effect on customers after five years?"
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "How sure are we",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "runs": 200,
     "sampling": "latin_hypercube",
     "seed": 1,
     "outputs": [
      "customers"
     ],
     "confidence": 0.95,
     "draws": [
      {
       "name": "churn_rate",
       "distribution": "triangular",
       "min": 0.03,
       "mode": 0.04,
       "max": 0.06
      },
      {
       "name": "referral_rate",
       "distribution": "uniform",
       "min": 0.005,
       "max": 0.015
      }
     ]
    }
   },
   {
    "id": "mc_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "After five years",
    "inputs": {
     "data": "mc.bands"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "band",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Band chart",
    "inputs": {
     "data": "mc.bands"
    },
    "params": {
     "x": "time",
     "primary": [
      "customers_p50"
     ],
     "type": "band",
     "title": "Customers: median and 5–95 %",
     "chart_size": "medium"
    }
   },
   {
    "id": "plans",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "plans"
    },
    "title": "Plans"
   },
   {
    "id": "markov",
    "module": "sim.markov",
    "version": "1.0.0",
    "title": "Customers through the plans",
    "inputs": {
     "transitions": "plans.data"
    },
    "params": {
     "periods": 36
    }
   },
   {
    "id": "c_plans",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "A new customer",
    "inputs": {
     "data": "markov.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "free",
      "basic",
      "premium",
      "gone"
     ],
     "type": "stacked_area",
     "names": [
      {
       "column": "free",
       "name": "Free"
      },
      {
       "column": "basic",
       "name": "Basic"
      },
      {
       "column": "premium",
       "name": "Premium"
      },
      {
       "column": "gone",
       "name": "Gone"
      }
     ],
     "colours": [
      {
       "name": "free",
       "colour": "grey"
      },
      {
       "name": "basic",
       "colour": "blue"
      },
      {
       "name": "premium",
       "colour": "green"
      },
      {
       "name": "gone",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Where is a new customer after so many months? Share"
    }
   },
   {
    "id": "mk_w",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "In one row",
    "inputs": {
     "data": "markov.absorption"
    },
    "params": {
     "rows": [],
     "key": "from",
     "values": "expected_periods",
     "fn": "first"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A simulation turns assumptions into consequences. Its value is in the questions after the run: which assumption drives the result, and how uncertain is it? Global sensitivity analysis (the Morris method) varies all constants together and ranks them by their effect (Saltelli et al. 2008); effort goes to measuring the constants that matter. Monte Carlo draws the uncertain constants from their distributions and runs the model many times; the band from the 5th to the 95th percentile is the honest answer, not the single line.\n\nHere churn and referral form two feedback loops: referrals grow with the customer base (reinforcing), churn shrinks it (balancing); the firm stops growing where the two balance. A Markov chain describes the same customers as moving between states with fixed probabilities per month; its long-run shares and the time until customers leave follow from the matrix.\n\nReferences: Sterman, J. D. (2000). Business Dynamics. McGraw-Hill, ch. 8–9; Saltelli, A., et al. (2008). Global Sensitivity Analysis: The Primer. Wiley; Kemeny, J. G., & Snell, J. L. (1976). Finite Markov Chains. Springer\n\nData: Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms.",
  "theory": "A simulation turns assumptions into consequences. Its value is in the questions after the run: which assumption drives the result, and how uncertain is it? Global sensitivity analysis (the Morris method) varies all constants together and ranks them by their effect (Saltelli et al. 2008); effort goes to measuring the constants that matter. Monte Carlo draws the uncertain constants from their distributions and runs the model many times; the band from the 5th to the 95th percentile is the honest answer, not the single line.\n\nHere churn and referral form two feedback loops: referrals grow with the customer base (reinforcing), churn shrinks it (balancing); the firm stops growing where the two balance. A Markov chain describes the same customers as moving between states with fixed probabilities per month; its long-run shares and the time until customers leave follow from the matrix.",
  "references": [
   "Sterman, J. D. (2000). Business Dynamics. McGraw-Hill, ch. 8–9",
   "Saltelli, A., et al. (2008). Global Sensitivity Analysis: The Primer. Wiley",
   "Kemeny, J. G., & Snell, J. L. (1976). Finite Markov Chains. Springer"
  ],
  "exercises": [
   "Which constant ranks first in the sensitivity analysis? Does that match the loops?",
   "How wide is the Monte Carlo band after five years, in customers?",
   "In the Markov chain, how long does a customer stay on average before leaving?"
  ],
  "data": "Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "marketing",
    "label": "Marketing per month",
    "cell": {
     "data": "constants",
     "row": {
      "name": "marketing"
     },
     "column": "value"
    },
    "min": 0,
    "max": 50000,
    "step": 1000,
    "unit": "euros",
    "note": "Start value 20,000."
   },
   {
    "id": "cost_per_customer",
    "label": "Marketing costs per new customer",
    "cell": {
     "data": "constants",
     "row": {
      "name": "cost_per_customer"
     },
     "column": "value"
    },
    "min": 40,
    "max": 160,
    "step": 5,
    "unit": "euros",
    "note": "Start value 80."
   },
   {
    "id": "churn_rate",
    "label": "Customers who leave, per month",
    "cell": {
     "data": "constants",
     "row": {
      "name": "churn_rate"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 0.1,
    "step": 0.005,
    "unit": "",
    "note": "Start value 0.04: that is 4%."
   },
   {
    "id": "referral_rate",
    "label": "Friends brought along, per customer per month",
    "cell": {
     "data": "constants",
     "row": {
      "name": "referral_rate"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.015,
    "step": 0.001,
    "unit": "",
    "note": "Start value 0.01: that is 1%."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Will the subscriptions keep growing?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA small firm sells a subscription. It starts with 1,000 customers, spends 20,000 euros a month on marketing, and loses 4% of its customers every month. After five years there are {{sim.data.customers | time = last | decimals 0 | thousands}}. The owner wants to grow faster. Where do you turn the knob?\n\n**What you learn here:** why growth comes to a stop by itself, which number matters most, and how to be honest about uncertainty."
   },
   {
    "type": "chart",
    "step": "c_cust"
   },
   {
    "type": "text",
    "text": "It grows fast at first, and then ever more slowly. Nobody did anything wrong."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nCustomers are like water in a bath. New ones flow in, leavers flow out.\n\n- **In:** the marketing budget divided by what a new customer costs (20,000 ÷ 80 = 250 a month), plus friends brought along by customers (1% a month).\n- **Out:** 4% of all customers a month.\n\nWith 1,000 customers 40 leave. With 8,000 there are 320. So the outflow **grows along** until just as many leave as come in. That happens at:\n\n**limit = new from marketing ÷ (share that leaves − share that brings a friend)** = {{lim.limit | decimals 0 | thousands}} customers."
   },
   {
    "type": "text",
    "text": "## You are the owner\n\nPredict first, then move the sliders.\n\n1. Double the marketing. Do you get twice as many customers in the end? What does it cost?\n2. Now halve the share that leaves instead. Compare the two, after five years and at the limit.\n3. Stop all marketing. How long does the firm live on?"
   },
   {
    "type": "sliders",
    "text": "**Customers after five years:** {{sim.data.customers | time = last | decimals 0 | thousands}}, with your choices **{{sim.data.customers | time = last | choices | decimals 0 | thousands}}**\n\n**Revenue per month then:** {{sim.data.revenue | time = last | decimals 0 | thousands}} euros, with your choices **{{sim.data.revenue | time = last | choices | decimals 0 | thousands}} euros**\n\n**The limit:** {{lim.limit | decimals 0 | thousands}} customers, with your choices **{{lim.limit | choices | decimals 0 | thousands}} customers**\n\n**A customer stays on average:** {{lim.stay | decimals 0 | thousands}} months, with your choices **{{lim.stay | choices | decimals 0 | thousands}} months**\n\n**and brings in:** {{lim.worth | decimals 0 | thousands}} euros, with your choices **{{lim.worth | choices | decimals 0 | thousands}} euros**"
   },
   {
    "type": "chart",
    "step": "c_cust"
   },
   {
    "type": "chart",
    "step": "c_in"
   },
   {
    "type": "chart",
    "step": "c_out"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWithout a change on the outflow side, growth always stops. Keeping customers longer works twice: fewer leave, and more stay who bring friends. And it costs no marketing."
   },
   {
    "type": "text",
    "text": "**What matters most?** Change four numbers together, within what is reasonable, and see how much the result moves. That is a *sensitivity analysis*. The first number is the one to find out precisely."
   },
   {
    "type": "chart",
    "step": "c_sens"
   },
   {
    "type": "text",
    "text": "**How sure is it?** We do not know exactly how many leave: between 3% and 6%. So let the computer draw 200 times and calculate each time. In 9 out of 10 cases the firm has between {{mc_end.customers_p5 | decimals 0 | thousands}} and {{mc_end.customers_p95 | decimals 0 | thousands}} customers after five years. One line would have promised too much."
   },
   {
    "type": "chart",
    "step": "band"
   },
   {
    "type": "text",
    "text": "**And one customer?** This follows one new customer month by month through the plans, with fixed chances. It is a *Markov chain*. On average it takes {{mk_w.free | decimals 0 | thousands}} months until somebody who starts for free is gone."
   },
   {
    "type": "chart",
    "step": "c_plans"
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
    "text": "## Work it out yourself\n\n1. **By hand:** 100 new customers a month and 5% leave. Where does it stop? *(2,000.)*\n2. **By hand:** 10% leave per month. How long does a customer stay on average? *(10 months.)*\n3. **Discuss:** firms sometimes make leaving difficult. Which slider is that? What does the model not show?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe firm is made up. The market is unlimited here, competitors do nothing, and every customer is the same. In reality new customers leave sooner than old ones."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Made-up firm.\n\n**The theory**\n\n- Sterman, J. D. (2000). *Business Dynamics*. McGraw-Hill. Chapters 8 and 9: growth and its limits.\n- Powell, V., & Lehe, L. [Markov chains explained visually](https://setosa.io/ev/markov-chains/).\n\n**Going further**\n\n- Saltelli, A., et al. (2008). *Global Sensitivity Analysis: The Primer*. Wiley.\n- Norton, J. (2015). [An introduction to sensitivity assessment of simulation models](https://openresearch-repository.anu.edu.au/bitstream/1885/15242/2/01%20Norton%20J%20An%20introduction%20to%202015.pdf). *Environmental Modelling & Software*, 69."
   }
  ],
  "questions": [
   {
    "question": "Can a firm grow for ever?",
    "answer": "Only if each customer brings more friends than the share that leaves. Then it grows exponentially, until everybody already has a subscription. That hardly ever lasts."
   },
   {
    "question": "Why look at 5–95% and not at the worst case?",
    "answer": "The very worst case depends on one freak draw. A band in which 9 out of 10 runs lie says more, and you can check it later."
   },
   {
    "question": "What is a customer allowed to cost?",
    "answer": "Less than they bring in. Here 25 euros a month for 25 months is 625 euros, against 80 euros of marketing."
   }
  ],
  "tour": {
   "title": "Simulation steps: what drives growth, and how sure are we?: a short tour",
   "steps": [
    {
     "title": "Simulation steps: what drives growth, and how sure are we?",
     "text": "A subscription firm grows by marketing and referrals and loses customers by churn. A system dynamics model runs it for five years; a sensitivity analysis says which constant matters most, a Monte Carlo run gives the range of outcomes, and a Markov chain follows customers through the plans free, basic and premium.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A simulation turns assumptions into consequences. Its value is in the questions after the run: which assumption drives the result, and how uncertain is it? Global sensitivity analysis (the Morris method) varies all constants together and ranks them by their effect (Saltelli et al. 2008); effort goes to measuring the constants that matter. Monte Carlo draws the uncertain constants from their distributions and runs the model many times; the band from the 5th to the 95th percentile is the honest answer, not the single line.",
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
      "id": "sens"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which constant ranks first in the sensitivity analysis? Does that match the loops?\n2. How wide is the Monte Carlo band after five years, in customers?\n3. In the Markov chain, how long does a customer stay on average before leaving?"
    }
   ]
  }
 }
}
