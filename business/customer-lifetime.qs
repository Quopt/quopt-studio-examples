{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "customer-lifetime",
 "title": "Customer lifetime: a Markov chain of loyalty",
 "version": 1,
 "field": "business",
 "description": "New customers become loyal, drift to at risk, come back or leave for good. The Markov chain follows 1,000 new customers month by month and gives the expected lifetime, the base of customer lifetime value.",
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
