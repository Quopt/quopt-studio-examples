{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "solow-growth",
 "title": "Solow growth model: saving, capital and the steady state",
 "version": 1,
 "field": "economics",
 "description": "An economy saves part of its output and builds capital, which wears out and is spread over a growing workforce. Capital per worker settles at a steady state; a higher saving rate raises the level, not the long-run growth. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "capital"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Solow, R. M. (1956). A contribution to the theory of economic growth. Quarterly Journal of Economics, 70(1), 65–94",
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
      "capital",
      "stock",
      "start_capital",
      "investment",
      "dilution",
      "",
      "Capital",
      "capital per worker",
      "Capital per worker k"
     ],
     [
      "output",
      "aux",
      "capital ^ alpha",
      "",
      "",
      "",
      "Output",
      "output per worker",
      "Output per worker y = k^α"
     ],
     [
      "investment",
      "flow",
      "saving_rate * output",
      "",
      "",
      "",
      "Capital",
      "per year",
      "Saving invested: s·y"
     ],
     [
      "dilution",
      "flow",
      "(population_growth + depreciation) * capital",
      "",
      "",
      "",
      "Capital",
      "per year",
      "Wear and spreading over new workers: (n + δ)·k"
     ],
     [
      "consumption",
      "aux",
      "(1 - saving_rate) * output",
      "",
      "",
      "",
      "Output",
      "output per worker",
      "Consumption per worker"
     ],
     [
      "steady_state",
      "aux",
      "(saving_rate / (population_growth + depreciation)) ^ (1 / (1 - alpha))",
      "",
      "",
      "",
      "Theory",
      "capital per worker",
      "Steady state k*"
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
      "alpha",
      0.3,
      "Capital share of income α"
     ],
     [
      "saving_rate",
      0.2,
      "Share of output saved s"
     ],
     [
      "depreciation",
      0.05,
      "Depreciation per year δ"
     ],
     [
      "population_growth",
      0.01,
      "Population growth per year n"
     ],
     [
      "start_capital",
      1,
      "Capital per worker at the start"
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
  "saving": {
   "title": "Saving rates",
   "description": "The values of s along the curve. One row per value.",
   "embedded": {
    "columns": [
     "s"
    ],
    "rows": [
     [
      0.02
     ],
     [
      0.04
     ],
     [
      0.06
     ],
     [
      0.08
     ],
     [
      0.1
     ],
     [
      0.12
     ],
     [
      0.14
     ],
     [
      0.16
     ],
     [
      0.18
     ],
     [
      0.2
     ],
     [
      0.22
     ],
     [
      0.24
     ],
     [
      0.26
     ],
     [
      0.28
     ],
     [
      0.3
     ],
     [
      0.32
     ],
     [
      0.34
     ],
     [
      0.36
     ],
     [
      0.38
     ],
     [
      0.4
     ],
     [
      0.42
     ],
     [
      0.44
     ],
     [
      0.46
     ],
     [
      0.48
     ],
     [
      0.5
     ],
     [
      0.52
     ],
     [
      0.54
     ],
     [
      0.56
     ],
     [
      0.58
     ],
     [
      0.6
     ],
     [
      0.62
     ],
     [
      0.64
     ],
     [
      0.66
     ],
     [
      0.68
     ],
     [
      0.7
     ],
     [
      0.72
     ],
     [
      0.74
     ],
     [
      0.76
     ],
     [
      0.78
     ],
     [
      0.8
     ],
     [
      0.82
     ],
     [
      0.84
     ],
     [
      0.86
     ],
     [
      0.88
     ],
     [
      0.9
     ],
     [
      0.92
     ],
     [
      0.94
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "golden_rule": {
   "of": "constants",
   "title": "Golden-rule saving (s = α)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "saving_rate"
     },
     "column": "value",
     "value": 0.3,
     "was": 0.2
    }
   ]
  },
  "rich_start": {
   "of": "constants",
   "title": "Start above the steady state",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_capital"
     },
     "column": "value",
     "value": 8,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "golden_rule": {
   "title": "Golden-rule saving (s = α)",
   "variants": [
    "golden_rule"
   ]
  },
  "rich_start": {
   "title": "Start above the steady state",
   "variants": [
    "rich_start"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "solow-growth",
  "title": "Solow growth model: saving, capital and the steady state",
  "steps": [
   {
    "id": "saving",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Saving rates",
    "params": {
     "data": "saving"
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
    "id": "saving_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Saving rates, with the constants",
    "inputs": {
     "left": "saving.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "rule_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What is left to live on in the end",
    "inputs": {
     "data": "saving_k.data"
    },
    "params": {
     "name": "k_end",
     "expr": "(s / (population_growth + depreciation)) ** (1 / (1 - alpha))"
    }
   },
   {
    "id": "rule",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What is left to live on in the end",
    "inputs": {
     "data": "rule_1.data"
    },
    "params": {
     "name": "use",
     "expr": "(1 - s) * k_end ** alpha"
    }
   },
   {
    "id": "c_rule",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "To live on in the end",
    "inputs": {
     "data": "rule.data"
    },
    "params": {
     "x": "s",
     "primary": [
      "use"
     ],
     "type": "line",
     "names": [
      {
       "column": "use",
       "name": "To live on in the end"
      }
     ],
     "colours": [
      {
       "name": "use",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "What is left to live on in the end (upwards) for each share that is saved (to the right)"
    }
   },
   {
    "id": "best",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The saving rate with the most to live on",
    "inputs": {
     "data": "rule.data"
    },
    "params": {
     "order_by": "use",
     "n": 1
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
     "stop": 150,
     "dt": 0.1,
     "save_every": 8
    }
   },
   {
    "id": "c_k",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Capital per employee",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "capital"
     ],
     "type": "area",
     "names": [
      {
       "column": "capital",
       "name": "Capital per employee"
      }
     ],
     "colours": [
      {
       "name": "capital",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Capital per employee, per year"
    }
   },
   {
    "id": "c_c",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "To live on, per employee",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "consumption"
     ],
     "type": "line",
     "names": [
      {
       "column": "consumption",
       "name": "To live on, per employee"
      }
     ],
     "colours": [
      {
       "name": "consumption",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "What is left to live on, per employee, per year"
    }
   },
   {
    "id": "c_y",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Output per employee",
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
       "name": "Output per employee"
      }
     ],
     "colours": [
      {
       "name": "output",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Output per employee, per year"
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Built and lost",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "investment",
      "dilution"
     ],
     "type": "lines",
     "names": [
      {
       "column": "investment",
       "name": "New machines"
      },
      {
       "column": "dilution",
       "name": "Lost by wear and sharing"
      }
     ],
     "colours": [
      {
       "name": "investment",
       "colour": "blue"
      },
      {
       "name": "dilution",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Machines per employee, a year"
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
    "title": "Capital and output per worker",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "capital",
      "steady_state",
      "output",
      "consumption"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Solow (1956) writes output per worker as y = k^α, with k capital per worker. Saving adds s·y to capital; depreciation δ and population growth n dilute it: dk/dt = s·k^α − (n + δ)·k.\n\nCapital per worker converges to the steady state k* = (s/(n + δ))^(1/(1−α)), from below or from above. A higher saving rate gives a higher steady state but no lasting growth: in the long run only technology raises income per worker. Consumption per worker is highest at the golden-rule saving rate s = α. Poor countries with the same parameters grow faster than rich ones while they converge.\n\nReferences: Solow, R. M. (1956). A contribution to the theory of economic growth. Quarterly Journal of Economics, 70(1), 65–94; Mankiw, N. G. (2019). Macroeconomics (10th ed.), ch. 8–9. Worth; Barro, R. J., & Sala-i-Martin, X. (2004). Economic Growth (2nd ed.), ch. 1. MIT Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Solow (1956) writes output per worker as y = k^α, with k capital per worker. Saving adds s·y to capital; depreciation δ and population growth n dilute it: dk/dt = s·k^α − (n + δ)·k.\n\nCapital per worker converges to the steady state k* = (s/(n + δ))^(1/(1−α)), from below or from above. A higher saving rate gives a higher steady state but no lasting growth: in the long run only technology raises income per worker. Consumption per worker is highest at the golden-rule saving rate s = α. Poor countries with the same parameters grow faster than rich ones while they converge.",
  "references": [
   "Solow, R. M. (1956). A contribution to the theory of economic growth. Quarterly Journal of Economics, 70(1), 65–94",
   "Mankiw, N. G. (2019). Macroeconomics (10th ed.), ch. 8–9. Worth",
   "Barro, R. J., & Sala-i-Martin, X. (2004). Economic Growth (2nd ed.), ch. 1. MIT Press"
  ],
  "exercises": [
   "Where does capital per worker settle? Compare with k* = (s/(n+δ))^(1/(1−α)).",
   "Does the golden-rule saving rate give higher consumption in the long run? And in the first ten years?",
   "Half-way to the steady state: how many years does it take? Does a poorer start grow faster?"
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
    "id": "saving_rate",
    "label": "Share of the income that is saved",
    "cell": {
     "data": "constants",
     "row": {
      "name": "saving_rate"
     },
     "column": "value"
    },
    "min": 0.05,
    "max": 0.8,
    "step": 0.05,
    "unit": "",
    "note": "Start value 0.2. In many countries between 0.2 and 0.3, in China above 0.4."
   },
   {
    "id": "depreciation",
    "label": "Wear a year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "depreciation"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 0.12,
    "step": 0.01,
    "unit": "",
    "note": "Start value 0.05."
   },
   {
    "id": "population_growth",
    "label": "Growth of the population a year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "population_growth"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.04,
    "step": 0.005,
    "unit": "",
    "note": "Start value 0.01."
   },
   {
    "id": "start_capital",
    "label": "Capital per employee at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "start_capital"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 20,
    "step": 0.5,
    "unit": "",
    "note": "Small: a poor country, or one after a war."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Can a country save itself rich?\n\n*This example was made with AI. It is for educational purposes only.*\n\nA country saves {{k_row.saving_rate | percent | decimals 0 | thousands}} of its income and builds machines with it. In the beginning it grows fast. But after fifty years there is hardly any growth left, although it still saves as much. Where did the growth go?\n\n**What you learn here:** why building more capital helps less and less, how much a country should save, and where lasting growth comes from."
   },
   {
    "type": "chart",
    "step": "c_y"
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "The first machines do a great deal. But the more there are, the more wear out. Where the two lines meet, everything that is saved goes into repairs. Then the growth is over."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThink of a farm. The first tractor changes everything. The tenth hardly matters. Economists call that **diminishing returns**. Here the output is capital to the power {{k_row.alpha | decimals 1 | thousands}}.\n\nEvery year two things happen:\n\n- **Added:** the part of the income that is saved, {{k_row.saving_rate | percent | decimals 0 | thousands}}.\n- **Lost:** {{k_row.depreciation | percent | decimals 0 | thousands}} wears out, and because the population grows by {{k_row.population_growth | percent | decimals 0 | thousands}} there are more people to share the machines with.\n\nIncome rises ever more slowly, wear goes on rising. So there is a point at which they are equal: the **steady state**, here at {{sim.data.steady_state | time = last | decimals 1 | thousands}} units of capital per employee."
   },
   {
    "type": "text",
    "text": "## You are the minister of finance\n\nPredict first, then move the sliders.\n\n1. Raise the saving to 0.6. Do people have more to live on in the end? And in the first years?\n2. Find the share with which people have the most to live on. Compare it with the last chart.\n3. Start with 15 of capital. What happens now? And who grows faster, a poor or a rich country?"
   },
   {
    "type": "sliders",
    "text": "**Output per employee in the end:** {{sim.data.output | time = last | decimals 2 | thousands}}, with your choices **{{sim.data.output | time = last | choices | decimals 2 | thousands}}**\n\n**Of which to live on:** {{sim.data.consumption | time = last | decimals 2 | thousands}}, with your choices **{{sim.data.consumption | time = last | choices | decimals 2 | thousands}}**\n\n**Capital per employee in the end:** {{sim.data.capital | time = last | decimals 1 | thousands}}, with your choices **{{sim.data.capital | time = last | choices | decimals 1 | thousands}}**\n\n**Best share to save:** {{best.s | percent | decimals 0 | thousands}}, with your choices **{{best.s | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_y"
   },
   {
    "type": "chart",
    "step": "c_c"
   },
   {
    "type": "chart",
    "step": "c_k"
   },
   {
    "type": "chart",
    "step": "c_rule"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nSaving more makes a country richer, but does not make it grow for ever. And too much saving makes people poorer: everything goes into maintaining machines. The best share, the **golden rule**, equals the power of capital: 30% here.\n\nLasting growth has to come from somewhere else: from better ideas."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the capital in the end: (0.2 ÷ 0.06) to the power 1 ÷ 0.7. *(5.58.)*\n2. **By hand:** then the output: 5.58 to the power 0.3. *(1.67.)*\n3. **Look it up:** income per person in South Korea and Ghana in 1960 and now. In what does the model explain the difference, and in what does it not?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo new technology, no trade, no debts, no unemployment. Everyone is equally rich in this country, so the model says nothing about who benefits from the growth. Nature is not in it either."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Solow, R. M. (1956). A contribution to the theory of economic growth. *Quarterly Journal of Economics*, 70(1), 65–94.\n\n**The theory**\n\n- QuantEcon, [The Solow-Swan growth model](https://intro.quantecon.org/solow.html). With the graphs and Python code.\n- Nobel Prize 1987, [Why Solow got the prize](https://www.nobelprize.org/prizes/economic-sciences/1987/press-release/).\n\n**Going further**\n\n- Solow, R. M. (1987). [Growth theory and after](https://www.nobelprize.org/prizes/economic-sciences/1987/solow/lecture/). His own look back.\n- Our World in Data, [Economic growth](https://ourworldindata.org/entries/economic-growth). The figures of the last centuries."
   }
  ],
  "questions": [
   {
    "question": "Why did Germany and Japan grow so fast after the war?",
    "answer": "Their factories were gone but the knowledge was not. They were far below their steady state, and then every new machine yields a lot. That is called catching up."
   },
   {
    "question": "Then why do poor countries not all catch up?",
    "answer": "Because their steady state is lower: less saving, faster population growth, worse schools or government. The model says that you go to your **own** steady state, not to that of others."
   },
   {
    "question": "Where do ideas come from in this model?",
    "answer": "Nowhere. Solow added them from outside. He calculated that most of the growth in the United States came from them, and that part got the name 'Solow residual'. Paul Romer later made a model in which people make the ideas themselves."
   }
  ],
  "tour": {
   "title": "Solow growth model: saving, capital and the steady state: a short tour",
   "steps": [
    {
     "title": "Solow growth model: saving, capital and the steady state",
     "text": "An economy saves part of its output and builds capital, which wears out and is spread over a growing workforce. Capital per worker settles at a steady state; a higher saving rate raises the level, not the long-run growth.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Solow (1956) writes output per worker as y = k^α, with k capital per worker. Saving adds s·y to capital; depreciation δ and population growth n dilute it: dk/dt = s·k^α − (n + δ)·k.",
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
     "ask": "Why does Capital per worker k [capital per worker] change like this?",
     "object": {
      "type": "chart",
      "variable": "capital"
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
     "text": "Try these:\n\n1. Where does capital per worker settle? Compare with k* = (s/(n+δ))^(1/(1−α)).\n2. Does the golden-rule saving rate give higher consumption in the long run? And in the first ten years?\n3. Half-way to the steady state: how many years does it take? Does a poorer start grow faster?"
    }
   ]
  }
 }
}
