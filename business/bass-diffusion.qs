{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "bass-diffusion",
 "title": "Bass diffusion: how a new product spreads",
 "version": 1,
 "field": "business",
 "description": "A new product reaches a market of a million people. A few buy because of advertising, most because others already have it. Sales follow a bell curve and adopters an S-curve.",
 "assistant": {
  "main_variable": "adoption"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Bass, F. M. (1969). A new product growth for model consumer durables. Management Science, 15(5), 215–227",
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
      "potential",
      "stock",
      "market",
      "",
      "adoption",
      "",
      "Market",
      "people",
      "Potential adopters"
     ],
     [
      "adopters",
      "stock",
      "0",
      "adoption",
      "",
      "",
      "Market",
      "people",
      "Adopters"
     ],
     [
      "from_advertising",
      "aux",
      "p * potential",
      "",
      "",
      "",
      "Market",
      "people/year",
      "Adoption through advertising"
     ],
     [
      "from_word_of_mouth",
      "aux",
      "q * adopters / market * potential",
      "",
      "",
      "",
      "Market",
      "people/year",
      "Adoption through word of mouth"
     ],
     [
      "adoption",
      "flow",
      "from_advertising + from_word_of_mouth",
      "",
      "",
      "",
      "Market",
      "people/year",
      "New adopters per year (sales)"
     ],
     [
      "peak_time",
      "aux",
      "LN(q / p) / (p + q)",
      "",
      "",
      "",
      "Theory",
      "years",
      "Year of peak sales by the formula"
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
      "market",
      1000000,
      "People who will eventually buy"
     ],
     [
      "p",
      0.03,
      "Coefficient of innovation"
     ],
     [
      "q",
      0.38,
      "Coefficient of imitation"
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
  "advertising": {
   "of": "constants",
   "title": "Heavy advertising (p = 0.1)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "p"
     },
     "column": "value",
     "value": 0.1,
     "was": 0.03
    }
   ]
  },
  "viral": {
   "of": "constants",
   "title": "Strong word of mouth (q = 0.8)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "q"
     },
     "column": "value",
     "value": 0.8,
     "was": 0.38
    }
   ]
  }
 },
 "scenarios": {
  "advertising": {
   "title": "Heavy advertising (p = 0.1)",
   "variants": [
    "advertising"
   ]
  },
  "viral": {
   "title": "Strong word of mouth (q = 0.8)",
   "variants": [
    "viral"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "bass-diffusion",
  "title": "Bass diffusion: how a new product spreads",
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
     "stop": 20,
     "dt": 0.02,
     "save_every": 5
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Sales and adopters",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "adoption",
      "adopters",
      "from_advertising",
      "from_word_of_mouth"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Bass (1969) splits adoption into innovation and imitation: new adopters per period = (p + q·A/M)·(M − A), with M the market, A the adopters so far, p the coefficient of innovation (advertising) and q of imitation (word of mouth).\n\nSales peak at t* = ln(q/p)/(p + q), when the imitation loop has done most of its work and the market runs dry. Across many durable products p is about 0.03 and q about 0.38 (Sultan, Farley & Lehmann 1990). The model is used to forecast sales of new products before much data exists.\n\nReferences: Bass, F. M. (1969). A new product growth for model consumer durables. Management Science, 15(5), 215–227; Sultan, F., Farley, J. U., & Lehmann, D. R. (1990). A meta-analysis of applications of diffusion models. Journal of Marketing Research, 27(1), 70–77; Sterman, J. D. (2000). Business Dynamics: Systems Thinking and Modeling for a Complex World. McGraw-Hill, ch. 9.3\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Bass (1969) splits adoption into innovation and imitation: new adopters per period = (p + q·A/M)·(M − A), with M the market, A the adopters so far, p the coefficient of innovation (advertising) and q of imitation (word of mouth).\n\nSales peak at t* = ln(q/p)/(p + q), when the imitation loop has done most of its work and the market runs dry. Across many durable products p is about 0.03 and q about 0.38 (Sultan, Farley & Lehmann 1990). The model is used to forecast sales of new products before much data exists.",
  "references": [
   "Bass, F. M. (1969). A new product growth for model consumer durables. Management Science, 15(5), 215–227",
   "Sultan, F., Farley, J. U., & Lehmann, D. R. (1990). A meta-analysis of applications of diffusion models. Journal of Marketing Research, 27(1), 70–77",
   "Sterman, J. D. (2000). Business Dynamics: Systems Thinking and Modeling for a Complex World. McGraw-Hill, ch. 9.3"
  ],
  "exercises": [
   "When do sales peak? Compare with ln(q/p)/(p + q).",
   "Heavy advertising or strong word of mouth: which brings the peak earlier?",
   "After the peak, which of the two sources of adoption dominates?"
  ],
  "data": "The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "Bass diffusion: how a new product spreads: a short tour",
   "steps": [
    {
     "title": "Bass diffusion: how a new product spreads",
     "text": "A new product reaches a market of a million people. A few buy because of advertising, most because others already have it. Sales follow a bell curve and adopters an S-curve.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Bass (1969) splits adoption into innovation and imitation: new adopters per period = (p + q·A/M)·(M − A), with M the market, A the adopters so far, p the coefficient of innovation (advertising) and q of imitation (word of mouth).",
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
     "ask": "Why does New adopters per year (sales) [people/year] change like this?",
     "object": {
      "type": "chart",
      "variable": "adoption"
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
     "text": "Try these:\n\n1. When do sales peak? Compare with ln(q/p)/(p + q).\n2. Heavy advertising or strong word of mouth: which brings the peak earlier?\n3. After the peak, which of the two sources of adoption dominates?"
    }
   ]
  }
 }
}
