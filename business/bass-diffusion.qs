{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "bass-diffusion",
 "title": "Bass diffusion: how a new product spreads",
 "version": 1,
 "field": "business",
 "description": "A new product reaches a market of a million people. A few buy because of advertising, most because others already have it. Sales follow a bell curve and adopters an S-curve. This example was made with AI. It is for educational purposes only.",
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
     "stop": 20,
     "dt": 0.02,
     "save_every": 5
    }
   },
   {
    "id": "thousand_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "sales",
     "expr": "adoption / 1000"
    }
   },
   {
    "id": "thousand_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "thousand_1.data"
    },
    "params": {
     "name": "owners",
     "expr": "adopters / 1000"
    }
   },
   {
    "id": "thousand_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "thousand_2.data"
    },
    "params": {
     "name": "ads",
     "expr": "from_advertising / 1000"
    }
   },
   {
    "id": "thousand",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "thousand_3.data"
    },
    "params": {
     "name": "mouth",
     "expr": "from_word_of_mouth / 1000"
    }
   },
   {
    "id": "c_sales",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Sales, thousands a year",
    "inputs": {
     "data": "thousand.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "sales"
     ],
     "type": "line",
     "names": [
      {
       "column": "sales",
       "name": "Sales, thousands a year"
      }
     ],
     "colours": [
      {
       "name": "sales",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Sales, thousands a year"
    }
   },
   {
    "id": "c_owners",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Owners, thousands",
    "inputs": {
     "data": "thousand.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "owners"
     ],
     "type": "area",
     "names": [
      {
       "column": "owners",
       "name": "Owners, thousands"
      }
     ],
     "colours": [
      {
       "name": "owners",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "People who have it, thousands, per year"
    }
   },
   {
    "id": "c_parts",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Why people buy",
    "inputs": {
     "data": "thousand.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "mouth",
      "ads"
     ],
     "type": "lines",
     "names": [
      {
       "column": "mouth",
       "name": "Because others have it"
      },
      {
       "column": "ads",
       "name": "Because of advertising"
      }
     ],
     "colours": [
      {
       "name": "mouth",
       "colour": "blue"
      },
      {
       "name": "ads",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Buyers a year, thousands, by reason"
    }
   },
   {
    "id": "half_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to the size of the market",
    "inputs": {
     "left": "sim.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "half_m_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Half of the market",
    "inputs": {
     "data": "half_k.data"
    },
    "params": {
     "name": "year",
     "expr": "time if adopters >= market / 2 else 0 / 0"
    }
   },
   {
    "id": "half_m",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Half of the market: the first moment",
    "inputs": {
     "data": "half_m_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "year",
       "name": "year"
      }
     ]
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The best moment",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "adoption",
     "n": 1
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "p",
    "label": "Advertising (p)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "p"
     },
     "column": "value"
    },
    "min": 0.001,
    "max": 0.15,
    "step": 0.001,
    "unit": "",
    "note": "Start value 0.03, an average of many products."
   },
   {
    "id": "q",
    "label": "Word of mouth (q)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "q"
     },
     "column": "value"
    },
    "min": 0.05,
    "max": 1,
    "step": 0.01,
    "unit": "",
    "note": "Start value 0.38. High for things that are more useful when others have them too."
   },
   {
    "id": "market",
    "label": "People who will ever want it",
    "cell": {
     "data": "constants",
     "row": {
      "name": "market"
     },
     "column": "value"
    },
    "min": 100000,
    "max": 3000000,
    "step": 100000,
    "unit": "people",
    "note": "Start value a million."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why everyone suddenly has one\n\n*This example was made with AI. It is for educational purposes only.*\n\nA new gadget comes on the market. In the first year hardly anyone buys it. A few years later everyone seems to have one, and then the sales collapse, while nothing is wrong with the product. In this model the sales peak after {{top.time | decimals 1 | thousands}} years. Frank Bass could predict that in 1969 with two numbers.\n\n**What you learn here:** how something new spreads, why sales rise and fall by themselves, and what advertising does and does not do."
   },
   {
    "type": "chart",
    "step": "c_parts"
   },
   {
    "type": "chart",
    "step": "c_owners"
   },
   {
    "type": "text",
    "text": "In the beginning only advertising sells. Then the buyers take over: everyone who has one shows it to others. In the end the sales fall because almost everyone already has one."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThere are two kinds of buyers:\n\n- **Innovators** buy by themselves, for example because of an advertisement. Every year that is a share **p** = {{k_row.p | decimals 2 | thousands}} of the people who have none yet.\n- **Imitators** buy because others have it. The more owners, the more of them. Their strength is **q** = {{k_row.q | decimals 2 | thousands}}.\n\n**sales = (p + q × share that has it) × people who have none yet**\n\nThe first part grows as there are more owners. The second part gets smaller. First one wins, then the other. That gives a hill. The top is at ln(q ÷ p) ÷ (p + q) = {{sim.data.peak_time | time = last | decimals 1 | thousands}} years."
   },
   {
    "type": "text",
    "text": "## Bring your product to market\n\nPredict first, then move the sliders.\n\n1. Double the advertising: 0.06. How much earlier is the peak? And is it higher?\n2. Double the word of mouth instead: 0.76. Which works better?\n3. Almost no advertising: 0.002. What does the beginning look like? Would you as a boss have the patience?\n4. Make the market twice as large. Does the peak come later?"
   },
   {
    "type": "sliders",
    "text": "**Sales peak after:** {{top.time | decimals 1 | thousands}} years, with your choices **{{top.time | choices | decimals 1 | thousands}} years**\n\n**Sales at the peak:** {{top.adoption | decimals 0 | thousands}} a year, with your choices **{{top.adoption | choices | decimals 0 | thousands}} a year**\n\n**Half the market has it after:** {{half_m.year | decimals 1 | thousands}} years, with your choices **{{half_m.year | choices | decimals 1 | thousands}} years**"
   },
   {
    "type": "chart",
    "step": "c_sales"
   },
   {
    "type": "chart",
    "step": "c_owners"
   },
   {
    "type": "chart",
    "step": "c_parts"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nAdvertising lights the fire, word of mouth makes it burn. After the start, advertising hardly matters. The size of the market changes the height but not the moment. And the fall after the top is built in: a factory that expands at the top is too late."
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
    "text": "## Work it out yourself\n\n1. **By hand:** a million people, none has it, p = 0.03. How many buy in the first year, roughly? *(30,000.)*\n2. **By hand:** half have it. Work out the sales. *((0.03 + 0.38 × 0.5) × 500,000 = 110,000 a year.)*\n3. **Ask:** ask twenty people when they got their first smartphone. Draw the numbers per year. Is it a hill?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEveryone buys once, at one price. Replacing an old one, a competitor and a successor are not in it. That is why real sales often have a second hill."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Bass, F. M. (1969). A new product growth for model consumer durables. *Management Science*, 15(5), 215–227.\n\n**The theory**\n\n- Wikipedia, [Bass diffusion model](https://en.wikipedia.org/wiki/Bass_diffusion_model).\n\n**Going further**\n\n- Bass, F. M., Krishnan, T. V., & Jain, D. C. (1994). [Why the Bass model fits without decision variables](https://pubsonline.informs.org/doi/fpi/10.1287/mksc.13.3.203). *Marketing Science*, 13(3), 203–223.\n- Rogers, E. M. (2003). *Diffusion of Innovations* (5th ed.). Free Press."
   }
  ],
  "questions": [
   {
    "question": "Did it really work?",
    "answer": "Bass predicted in 1966 that sales of colour televisions in America would peak in 1968. The industry expected more and built factories. The peak did come then, and the factories stood empty."
   },
   {
    "question": "Can you know p and q beforehand?",
    "answer": "Hardly. People use the numbers of a similar product. Only after the peak can you estimate them well, and then you no longer need them."
   },
   {
    "question": "Does this also hold for ideas and diseases?",
    "answer": "For diseases almost the same formula holds, without the advertising. For ideas, slang, songs and hashtags it works well too."
   }
  ],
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
