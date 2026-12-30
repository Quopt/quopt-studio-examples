{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "simulation-steps",
 "title": "Simulation steps: what drives growth, and how sure are we?",
 "version": 1,
 "field": "showcase",
 "description": "A subscription firm grows by marketing and referrals and loses customers by churn. A system dynamics model runs it for five years; a sensitivity analysis says which constant matters most, a Monte Carlo run gives the range of outcomes, and a Markov chain follows customers through the plans free, basic and premium.",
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
     "title": "Customers: median and 5–95 %"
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
