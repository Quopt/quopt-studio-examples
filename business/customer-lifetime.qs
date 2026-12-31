{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "customer-lifetime",
 "title": "Customer lifetime: a Markov chain of loyalty",
 "version": 1,
 "field": "business",
 "description": "New customers become loyal, drift to at risk, come back or leave for good. The Markov chain follows 1,000 new customers month by month and gives the expected lifetime, the base of customer lifetime value. This example was made with AI. It is for educational purposes only.",
 "data": {
  "transitions": {
   "title": "Monthly transitions",
   "description": "Chance per month to move between states; what does not move stays. Illustrative values.",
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
      "new",
      "loyal",
      0.4
     ],
     [
      "new",
      "at_risk",
      0.3
     ],
     [
      "new",
      "churned",
      0.1
     ],
     [
      "loyal",
      "at_risk",
      0.05
     ],
     [
      "loyal",
      "churned",
      0.01
     ],
     [
      "at_risk",
      "loyal",
      0.2
     ],
     [
      "at_risk",
      "churned",
      0.15
     ]
    ]
   }
  },
  "start": {
   "title": "Start",
   "description": "1,000 new customers.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "new",
      1000
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "What a customer yields.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "margin",
      20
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
  "id": "customer-lifetime",
  "title": "Customer lifetime: a Markov chain of loyalty",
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
    "title": "1,000 new customers month by month",
    "inputs": {
     "transitions": "tr.data",
     "start": "st.data"
    },
    "params": {
     "periods": 60
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Customers per month",
    "inputs": {
     "data": "chain.states"
    },
    "params": {
     "rows": [
      "period"
     ],
     "key": "state",
     "values": "value",
     "fn": "sum"
    }
   },
   {
    "id": "left_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Customers that are left",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "name": "active",
     "expr": "1000 - churned"
    }
   },
   {
    "id": "left",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Customers that are left",
    "inputs": {
     "data": "left_1.data"
    },
    "params": {
     "name": "gone",
     "expr": "churned"
    }
   },
   {
    "id": "c_risk",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "At risk",
    "inputs": {
     "data": "left.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "at_risk"
     ],
     "type": "line",
     "names": [
      {
       "column": "at_risk",
       "name": "At risk"
      }
     ],
     "colours": [
      {
       "name": "at_risk",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Customers at risk, out of 1,000, by month"
    }
   },
   {
    "id": "c_active",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Still a customer",
    "inputs": {
     "data": "left.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "active"
     ],
     "type": "area",
     "names": [
      {
       "column": "active",
       "name": "Still a customer"
      }
     ],
     "colours": [
      {
       "name": "active",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Still a customer, out of 1,000, by month"
    }
   },
   {
    "id": "c_states",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Where they are",
    "inputs": {
     "data": "left.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "loyal",
      "at_risk",
      "new"
     ],
     "type": "lines",
     "names": [
      {
       "column": "loyal",
       "name": "Loyal"
      },
      {
       "column": "at_risk",
       "name": "At risk"
      },
      {
       "column": "new",
       "name": "New"
      }
     ],
     "colours": [
      {
       "name": "loyal",
       "colour": "green"
      },
      {
       "name": "at_risk",
       "colour": "orange"
      },
      {
       "name": "new",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Customers out of 1,000, by month"
    }
   },
   {
    "id": "year",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After a year",
    "inputs": {
     "data": "left.data"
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
    "id": "life",
    "module": "data.join",
    "version": "1.0.0",
    "title": "How long customers stay, with what they yield",
    "inputs": {
     "left": "chain.absorption",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "worth",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What a customer is worth",
    "inputs": {
     "data": "life.data"
    },
    "params": {
     "name": "euros",
     "expr": "expected_periods * margin"
    }
   },
   {
    "id": "worth_n",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "worth.data"
    },
    "params": {
     "column": "from",
     "mapping": [
      {
       "from": "new",
       "to": "New"
      },
      {
       "from": "loyal",
       "to": "Loyal"
      },
      {
       "from": "at_risk",
       "to": "At risk"
      }
     ],
     "into": "customer"
    }
   },
   {
    "id": "c_worth",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Worth, €",
    "inputs": {
     "data": "worth_n.data"
    },
    "params": {
     "x": "customer",
     "primary": [
      "euros"
     ],
     "type": "bar",
     "names": [
      {
       "column": "euros",
       "name": "Worth, €"
      }
     ],
     "colours": [
      {
       "name": "euros",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "What a customer is still worth, euros"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Where the customers are",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "loyal",
      "at_risk",
      "churned"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Customer relationships can be modelled as a Markov chain: each month a customer is in a state (new, loyal, at risk) or has churned, and moves with fixed probabilities. Churned is absorbing.\n\nThe expected number of months before churn follows from the absorption analysis; multiplied by the monthly margin and discounted it gives the customer lifetime value (CLV). Pfeifer and Carraway (2000) showed how to compute CLV from such a chain. Raising retention in the at-risk state is often worth more than winning new customers.\n\nReferences: Pfeifer, P. E., & Carraway, R. L. (2000). Modeling customer relationships as Markov chains. Journal of Interactive Marketing, 14(2), 43–55; Gupta, S., & Lehmann, D. R. (2003). Customers as assets. Journal of Interactive Marketing, 17(1), 9–24\n\nData: Illustrative transition probabilities.",
  "theory": "Customer relationships can be modelled as a Markov chain: each month a customer is in a state (new, loyal, at risk) or has churned, and moves with fixed probabilities. Churned is absorbing.\n\nThe expected number of months before churn follows from the absorption analysis; multiplied by the monthly margin and discounted it gives the customer lifetime value (CLV). Pfeifer and Carraway (2000) showed how to compute CLV from such a chain. Raising retention in the at-risk state is often worth more than winning new customers.",
  "references": [
   "Pfeifer, P. E., & Carraway, R. L. (2000). Modeling customer relationships as Markov chains. Journal of Interactive Marketing, 14(2), 43–55",
   "Gupta, S., & Lehmann, D. R. (2003). Customers as assets. Journal of Interactive Marketing, 17(1), 9–24"
  ],
  "exercises": [
   "How many months does a new customer stay on average (absorption output)?",
   "With a margin of €20 a month, what is a new customer worth, ignoring discounting?",
   "Raise the chance that an at-risk customer comes back to 0.3. How much longer do customers stay?"
  ],
  "data": "Illustrative transition probabilities."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "back",
    "label": "At risk → loyal again",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "at_risk",
      "to": "loyal"
     },
     "column": "probability"
    },
    "min": 0,
    "max": 0.8,
    "step": 0.01,
    "unit": "a month",
    "note": "Start value 0.2. A phone call, a voucher, a solution to a complaint."
   },
   {
    "id": "doubt",
    "label": "Loyal → at risk",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "loyal",
      "to": "at_risk"
     },
     "column": "probability"
    },
    "min": 0.01,
    "max": 0.3,
    "step": 0.01,
    "unit": "a month",
    "note": "Start value 0.05. Mistakes, a price increase, a competitor."
   },
   {
    "id": "start",
    "label": "New → loyal",
    "cell": {
     "data": "transitions",
     "row": {
      "from": "new",
      "to": "loyal"
     },
     "column": "probability"
    },
    "min": 0.1,
    "max": 0.6,
    "step": 0.01,
    "unit": "a month",
    "note": "Start value 0.4. A good first experience."
   },
   {
    "id": "margin",
    "label": "Profit on a customer",
    "cell": {
     "data": "choices",
     "row": {
      "name": "margin"
     },
     "column": "value"
    },
    "min": 5,
    "max": 100,
    "step": 5,
    "unit": "euros a month",
    "note": "Start value 20."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# What is a customer worth?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA web shop wins a thousand new customers. After a year {{year.gone | decimals 0 | thousands}} of them have left. On average a new customer stays {{life.expected_periods | from = new | decimals 0 | thousands}} months. If you earn {{choice_row.margin | decimals 0 | thousands}} euros a month from each, you know at once how much you may spend to win one.\n\n**What you learn here:** how you calculate with chances how long customers stay, and why keeping them is worth more than winning them."
   },
   {
    "type": "chart",
    "step": "c_active"
   },
   {
    "type": "chart",
    "step": "c_states"
   },
   {
    "type": "text",
    "text": "The first months cost most customers. Who is still there after a year is mostly loyal and leaves much more slowly."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEvery month a customer is in one of four places: **new**, **loyal**, **at risk** or **gone**. Between them are chances. A new customer has a 40% chance of becoming loyal, 30% of being at risk, 10% of leaving at once, and otherwise stays new.\n\nThe model assumes that only the place where you are now counts, not how you got there. That is called a **Markov chain**, after the Russian who invented it in 1906 and tried it out on the letters of a poem by Pushkin.\n\nFrom the chances you can calculate exactly how many months someone stays on average. Times the profit a month that is the **customer lifetime value**."
   },
   {
    "type": "text",
    "text": "## Keep your customers\n\nPredict first, then move the sliders.\n\n1. Win back more people who are at risk: 0.3. How many euros is a new customer worth more now?\n2. Prevent loyal customers from having doubts: from 0.05 to 0.03. What does that give?\n3. Or improve the first experience: 0.5 of the new ones become loyal. Which of the three is the best?"
   },
   {
    "type": "sliders",
    "text": "**A new customer stays:** {{life.expected_periods | from = new | decimals 1 | thousands}} months, with your choices **{{life.expected_periods | from = new | choices | decimals 1 | thousands}} months**\n\n**and is worth:** {{worth.euros | from = new | decimals 0 | thousands}} euros, with your choices **{{worth.euros | from = new | choices | decimals 0 | thousands}} euros**\n\n**Left within a year, out of 1,000:** {{year.gone | decimals 0 | thousands}}, with your choices **{{year.gone | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_worth"
   },
   {
    "type": "chart",
    "step": "c_active"
   },
   {
    "type": "chart",
    "step": "c_risk"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nPreventing doubt works best, winning back comes next. Winning more new ones is not even a knob here: what use are they if they leave again? A company that only looks at the number of new customers is filling a bucket with a hole in it."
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
    "text": "## Work it out yourself\n\n1. **By hand:** every month 5% leave. How long does a customer stay on average? *(1 ÷ 0.05 = 20 months.)*\n2. **By hand:** and how many of 1,000 are left after two months? *(1,000 × 0.95² = 903.)*\n3. **Think:** you are a customer of a phone company. What brings you from loyal to at risk?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe chances are the same every month and for everyone. In reality people who have been customers for ten years leave less easily than people of one year, and one customer spends far more than another."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Pfeifer, P. E., & Carraway, R. L. (2000). Modeling customer relationships as Markov chains. *Journal of Interactive Marketing*, 14(2), 43–55.\n\n**The theory**\n\n- Grinstead, C. M., & Snell, J. L. [Introductory probability: absorbing Markov chains](https://stats.libretexts.org/Bookshelves/Probability_Theory/Introductory_Probability_%28Grinstead_and_Snell%29/11%3A_Markov_Chains/11.02%3A_Absorbing_Markov_Chains). A free textbook.\n\n**Going further**\n\n- Gupta, S., & Lehmann, D. R. (2003). Customers as assets. *Journal of Interactive Marketing*, 17(1), 9–24."
   }
  ],
  "questions": [
   {
    "question": "Is money in three years worth as much as now?",
    "answer": "No. Usually you therefore count later months for a bit less. That is called discounting. With 1% a month a new customer would be worth roughly a quarter less."
   },
   {
    "question": "Where do the chances come from?",
    "answer": "From the data of the company: how many of the people who were loyal in March were at risk in April? What 'at risk' means you have to agree on, for example two months without an order."
   },
   {
    "question": "What else can you do with it?",
    "answer": "The same model is used for patients (healthy, ill, recovered), for machines, for students and for web pages. Google began with a Markov chain."
   }
  ],
  "tour": {
   "title": "Customer lifetime: a Markov chain of loyalty: a short tour",
   "steps": [
    {
     "title": "Customer lifetime: a Markov chain of loyalty",
     "text": "New customers become loyal, drift to at risk, come back or leave for good. The Markov chain follows 1,000 new customers month by month and gives the expected lifetime, the base of customer lifetime value.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Customer relationships can be modelled as a Markov chain: each month a customer is in a state (new, loyal, at risk) or has churned, and moves with fixed probabilities. Churned is absorbing.",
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
     "text": "Try these:\n\n1. How many months does a new customer stay on average (absorption output)?\n2. With a margin of €20 a month, what is a new customer worth, ignoring discounting?\n3. Raise the chance that an at-risk customer comes back to 0.3. How much longer do customers stay?"
    }
   ]
  }
 }
}
