{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "multiplier-accelerator",
 "title": "Multiplier and accelerator: Samuelson's business cycle",
 "version": 1,
 "field": "economics",
 "description": "Government spending rises once. Consumers spend part of every extra euro (the multiplier) and firms invest when consumption grows (the accelerator). Together they make the economy overshoot and swing. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "output"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Samuelson, P. A. (1939). Interactions between the multiplier analysis and the principle of acceleration. Review of Economics and Statistics, 21(2), 75–78",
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
      "last_output",
      "stock",
      "government / (1 - c)",
      "update_output",
      "",
      "",
      "Lags",
      "€ bn",
      "Output last year"
     ],
     [
      "last_consumption",
      "stock",
      "c * government / (1 - c)",
      "update_consumption",
      "",
      "",
      "Lags",
      "€ bn",
      "Consumption last year"
     ],
     [
      "government_spending",
      "aux",
      "IF TIME >= 5 THEN government + extra ELSE government",
      "",
      "",
      "",
      "Demand",
      "€ bn",
      "Government spending, raised from year 5"
     ],
     [
      "consumption",
      "aux",
      "c * last_output",
      "",
      "",
      "",
      "Demand",
      "€ bn",
      "Consumption: c times last year's output"
     ],
     [
      "investment",
      "aux",
      "v * (consumption - last_consumption)",
      "",
      "",
      "",
      "Demand",
      "€ bn",
      "Investment: v times the growth of consumption"
     ],
     [
      "output",
      "aux",
      "consumption + investment + government_spending",
      "",
      "",
      "",
      "Demand",
      "€ bn",
      "Output Y = C + I + G"
     ],
     [
      "update_output",
      "flow",
      "(output - last_output) / DT",
      "",
      "",
      "",
      "Lags",
      "€ bn/year",
      "Next year, this year's output is last year's"
     ],
     [
      "update_consumption",
      "flow",
      "(consumption - last_consumption) / DT",
      "",
      "",
      "",
      "Lags",
      "€ bn/year",
      "Next year, this year's consumption is last year's"
     ],
     [
      "new_equilibrium",
      "aux",
      "(government + extra) / (1 - c)",
      "",
      "",
      "",
      "Theory",
      "€ bn",
      "Output after the swings: G/(1 − c)"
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
      "c",
      0.8,
      "Marginal propensity to consume"
     ],
     [
      "v",
      0.9,
      "Accelerator: investment per € of consumption growth"
     ],
     [
      "government",
      20,
      "Government spending at the start (€ bn)"
     ],
     [
      "extra",
      5,
      "Extra spending from year 5 (€ bn)"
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
  "explosive": {
   "of": "constants",
   "title": "Strong accelerator (c·v > 1)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "v"
     },
     "column": "value",
     "value": 1.3,
     "was": 0.9
    }
   ]
  },
  "no_accelerator": {
   "of": "constants",
   "title": "Multiplier only",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "v"
     },
     "column": "value",
     "value": 0,
     "was": 0.9
    }
   ]
  }
 },
 "scenarios": {
  "explosive": {
   "title": "Strong accelerator (c·v > 1)",
   "variants": [
    "explosive"
   ]
  },
  "no_accelerator": {
   "title": "Multiplier only",
   "variants": [
    "no_accelerator"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "multiplier-accelerator",
  "title": "Multiplier and accelerator: Samuelson's business cycle",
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
    "id": "theory_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "By the formula",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "multiplier",
     "expr": "1 / (1 - c)"
    }
   },
   {
    "id": "theory",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "By the formula",
    "inputs": {
     "data": "theory_1.data"
    },
    "params": {
     "name": "power",
     "expr": "c * v"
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
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "c_i",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Investment, € bn",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "investment"
     ],
     "type": "area",
     "names": [
      {
       "column": "investment",
       "name": "Investment, € bn"
      }
     ],
     "colours": [
      {
       "name": "investment",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "What companies invest, billion euros, per year"
    }
   },
   {
    "id": "c_parts",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Who spends",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "consumption",
      "investment",
      "government_spending"
     ],
     "type": "lines",
     "names": [
      {
       "column": "consumption",
       "name": "Consumers"
      },
      {
       "column": "investment",
       "name": "Companies"
      },
      {
       "column": "government_spending",
       "name": "Government"
      }
     ],
     "colours": [
      {
       "name": "consumption",
       "colour": "blue"
      },
      {
       "name": "investment",
       "colour": "orange"
      },
      {
       "name": "government_spending",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Spending, billion euros, per year"
    }
   },
   {
    "id": "c_y",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "National income, € bn",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "output"
     ],
     "type": "line",
     "names": [
      {
       "column": "output",
       "name": "National income, € bn"
      }
     ],
     "colours": [
      {
       "name": "output",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "National income, billion euros, per year"
    }
   },
   {
    "id": "after",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After the extra spending",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">=",
       "value": 5
      },
      {
       "column": "time",
       "op": "<=",
       "value": 40
      }
     ]
    }
   },
   {
    "id": "range",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest after the extra spending",
    "inputs": {
     "data": "after.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "output",
       "name": "top"
      },
      {
       "fn": "min",
       "column": "output",
       "name": "low"
      }
     ]
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The highest income",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "output",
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
    "title": "Output after a rise in spending",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "output",
      "new_equilibrium",
      "investment"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Samuelson (1939) combined Keynes's multiplier with the accelerator in yearly steps: consumption C_t = c·Y_{t−1}, investment I_t = v·(C_t − C_{t−1}), output Y_t = C_t + I_t + G. In equilibrium Y = G/(1 − c): with c = 0.8 every euro of spending gives five euros of output.\n\nOn the way the accelerator makes output overshoot. Whether the swings die out depends on c and v: with c·v < 1 they dampen, with c·v > 1 they grow. It was the first model to show that a business cycle can come from the economy's own structure. The model runs in whole years (dt = 1).\n\nReferences: Samuelson, P. A. (1939). Interactions between the multiplier analysis and the principle of acceleration. Review of Economics and Statistics, 21(2), 75–78; Keynes, J. M. (1936). The General Theory of Employment, Interest and Money. Macmillan; Gandolfo, G. (2009). Economic Dynamics (4th ed.), ch. 6. Springer\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Samuelson (1939) combined Keynes's multiplier with the accelerator in yearly steps: consumption C_t = c·Y_{t−1}, investment I_t = v·(C_t − C_{t−1}), output Y_t = C_t + I_t + G. In equilibrium Y = G/(1 − c): with c = 0.8 every euro of spending gives five euros of output.\n\nOn the way the accelerator makes output overshoot. Whether the swings die out depends on c and v: with c·v < 1 they dampen, with c·v > 1 they grow. It was the first model to show that a business cycle can come from the economy's own structure. The model runs in whole years (dt = 1).",
  "references": [
   "Samuelson, P. A. (1939). Interactions between the multiplier analysis and the principle of acceleration. Review of Economics and Statistics, 21(2), 75–78",
   "Keynes, J. M. (1936). The General Theory of Employment, Interest and Money. Macmillan",
   "Gandolfo, G. (2009). Economic Dynamics (4th ed.), ch. 6. Springer"
  ],
  "exercises": [
   "Where does output settle? Compare with (G + extra)/(1 − c).",
   "With the multiplier only, does output overshoot?",
   "Find the accelerator v at which the swings neither grow nor shrink (c·v = 1)."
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
    "id": "c",
    "label": "Share of extra income that people spend",
    "cell": {
     "data": "constants",
     "row": {
      "name": "c"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 0.9,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.8. The rest is saved."
   },
   {
    "id": "v",
    "label": "Investment per euro of growth",
    "cell": {
     "data": "constants",
     "row": {
      "name": "v"
     },
     "column": "value"
    },
    "min": 0,
    "max": 1.4,
    "step": 0.05,
    "unit": "euros",
    "note": "Start value 0.9. Zero: companies do not react."
   },
   {
    "id": "extra",
    "label": "Extra spending by the government, from year 5",
    "cell": {
     "data": "constants",
     "row": {
      "name": "extra"
     },
     "column": "value"
    },
    "min": -10,
    "max": 20,
    "step": 1,
    "unit": "€ bn",
    "note": "Below zero: cutting back."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# One euro that keeps going round\n\n*This example was made with AI. It is for educational purposes only.*\n\nThe government spends {{k_row.extra | decimals 0 | thousands}} billion more every year. Income does not go up by five billion but by {{sim.data.new_equilibrium | time = last | decimals 0 | thousands}} − 100 = 25. And on the way there it first shoots past to {{top.output | decimals 0 | thousands}}. Paul Samuelson was 24 when he worked out why.\n\n**What you learn here:** what the multiplier is, why companies make the ups and downs larger, and when an economy starts swinging."
   },
   {
    "type": "chart",
    "step": "c_y"
   },
   {
    "type": "chart",
    "step": "c_parts"
   },
   {
    "type": "text",
    "text": "The government gives one step up, in year 5. The large swing comes from the companies: they invest when consumption **grows** and stop as soon as it is merely high."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nOne person's spending is another person's income. Two effects build on that:\n\n- **The multiplier.** Whoever earns an extra euro spends {{k_row.c | decimals 1 | thousands}} of it. That is income for someone else, who again spends {{k_row.c | decimals 1 | thousands}} of it. All together a euro becomes 1 ÷ (1 − {{k_row.c | decimals 1 | thousands}}) = {{theory.multiplier | decimals 0 | thousands}} euros.\n- **The accelerator.** A company that sells more needs a larger factory. So it invests when sales **grow**: {{k_row.v | decimals 1 | thousands}} euro for every euro of growth. If sales stay at a high level, the factory is large enough and the building stops.\n\nSo the investments fall when growth slows down, even if things are going well. That pulls the rest along downwards."
   },
   {
    "type": "text",
    "text": "## Run the economy\n\nPredict first, then move the sliders.\n\n1. Set the companies to 0. What does the path to the new level look like now?\n2. Raise the companies above 1.25. What happens to the swings, and why just there? Look at the two numbers multiplied.\n3. Cut spending by 5 billion instead. How low does income get before it recovers?"
   },
   {
    "type": "sliders",
    "text": "**Multiplier:** {{theory.multiplier | decimals 1 | thousands}}, with your choices **{{theory.multiplier | choices | decimals 1 | thousands}}**\n\n**Income in the end, by the formula:** {{sim.data.new_equilibrium | time = last | decimals 0 | thousands}} billion, with your choices **{{sim.data.new_equilibrium | time = last | choices | decimals 0 | thousands}} billion**\n\n**Highest after year 5:** {{range.top | decimals 0 | thousands}} billion, with your choices **{{range.top | choices | decimals 0 | thousands}} billion**\n\n**Lowest after year 5:** {{range.low | decimals 0 | thousands}} billion, with your choices **{{range.low | choices | decimals 0 | thousands}} billion**\n\n**Spending × investing (above 1 it explodes):** {{theory.power | decimals 2 | thousands}}, with your choices **{{theory.power | choices | decimals 2 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_y"
   },
   {
    "type": "chart",
    "step": "c_i"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nConsumers decide **where** income ends up: the more they spend, the higher. Companies decide **how** it gets there: quietly, with a swing or with an explosion. So a business cycle can come from the economy itself. It needs no crisis from outside."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 1 + 0.8 + 0.8² + 0.8³ + … *(1 ÷ 0.2 = 5.)*\n2. **By hand:** income is 100. In year 5 the government spends 25 instead of 20. Work out years 5 and 6. *(105. Then consumption 84, investment 0.9 × 4 = 3.6, together 112.6.)*\n3. **Think:** taxes take 30% of every euro. How large is the multiplier then, if people spend 0.8 of what is left? *(1 ÷ (1 − 0.56) = 2.3.)*"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo prices, no interest, no foreign countries. Everyone reacts exactly one year later, and in the model a company can invest less than zero."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Samuelson, P. A. (1939). Interactions between the multiplier analysis and the principle of acceleration. *Review of Economics and Statistics*, 21(2), 75–78. Four pages.\n\n**The theory**\n\n- OpenStax Macroeconomics, [The expenditure-output model](https://openstax.org/books/principles-macroeconomics-2e/pages/b-the-expenditure-output-model). The multiplier step by step.\n\n**Going further**\n\n- QuantEcon, [Samuelson multiplier-accelerator](https://python.quantecon.org/samuelson.html). With the map of all kinds of behaviour, and Python code.\n- CORE Econ, [Unemployment and fiscal policy](https://books.core-econ.org/the-economy/v1/book/text/14.html). Free textbook."
   }
  ],
  "questions": [
   {
    "question": "Is the multiplier really five?",
    "answer": "No, in reality rather between a half and two. Part goes to taxes and imports, and part is saved. In a deep recession it is larger, because then many people and machines are idle."
   },
   {
    "question": "Why doesn't everything explode in real life?",
    "answer": "There is a ceiling: when everyone works, you cannot make more. And a floor: a company cannot invest less than nothing. John Hicks added those two in 1950."
   },
   {
    "question": "Is saving bad then?",
    "answer": "In this model saving slows things down. In the long run you need it to build factories. The example on Solow shows that side."
   }
  ],
  "tour": {
   "title": "Multiplier and accelerator: Samuelson's business cycle: a short tour",
   "steps": [
    {
     "title": "Multiplier and accelerator: Samuelson's business cycle",
     "text": "Government spending rises once. Consumers spend part of every extra euro (the multiplier) and firms invest when consumption grows (the accelerator). Together they make the economy overshoot and swing.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Samuelson (1939) combined Keynes's multiplier with the accelerator in yearly steps: consumption C_t = c·Y_{t−1}, investment I_t = v·(C_t − C_{t−1}), output Y_t = C_t + I_t + G. In equilibrium Y = G/(1 − c): with c = 0.8 every euro of spending gives five euros of output.",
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
     "ask": "Why does Output Y = C + I + G [€ bn] change like this?",
     "object": {
      "type": "chart",
      "variable": "output"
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
     "text": "Try these:\n\n1. Where does output settle? Compare with (G + extra)/(1 − c).\n2. With the multiplier only, does output overshoot?\n3. Find the accelerator v at which the swings neither grow nor shrink (c·v = 1)."
    }
   ]
  }
 }
}
