{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "goodwin-cycle",
 "title": "Goodwin's growth cycle: wages and employment",
 "version": 1,
 "field": "economics",
 "description": "When employment is high, workers win higher wages, profits fall, investment slows and unemployment rises; then wages fall back and the cycle starts again. Goodwin's model is predator and prey in an economy. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "employment"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Goodwin, R. M. (1967). A growth cycle. In C. H. Feinstein (Ed.), Socialism, Capitalism and Economic Growth (pp. 54–58). Cambridge University Press",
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
      "wage_share",
      "stock",
      "0.75",
      "wage_share_change",
      "",
      "",
      "Distribution",
      "",
      "Share of output paid as wages u"
     ],
     [
      "employment",
      "stock",
      "0.9",
      "employment_change",
      "",
      "",
      "Labour market",
      "",
      "Employment rate v"
     ],
     [
      "wage_share_change",
      "flow",
      "wage_share * (-gamma + rho * employment - alpha)",
      "",
      "",
      "",
      "Distribution",
      "1/year",
      "Wages grow faster than productivity when employment is high"
     ],
     [
      "employment_change",
      "flow",
      "employment * ((1 - wage_share) / sigma - alpha - beta)",
      "",
      "",
      "",
      "Labour market",
      "1/year",
      "Jobs grow with invested profits"
     ],
     [
      "profit_share",
      "aux",
      "1 - wage_share",
      "",
      "",
      "",
      "Distribution",
      "",
      "Profit share 1 − u"
     ],
     [
      "equilibrium_employment",
      "aux",
      "(alpha + gamma) / rho",
      "",
      "",
      "",
      "Theory",
      "",
      "Employment rate the cycle circles"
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
      0.03,
      "Productivity growth per year"
     ],
     [
      "beta",
      0.02,
      "Labour force growth per year"
     ],
     [
      "sigma",
      4,
      "Capital–output ratio"
     ],
     [
      "gamma",
      0.6,
      "Phillips curve intercept"
     ],
     [
      "rho",
      0.75,
      "Phillips curve slope"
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
  "tight": {
   "of": "constants",
   "title": "Steeper Phillips curve",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "rho"
     },
     "column": "value",
     "value": 1.2,
     "was": 0.75
    },
    {
     "match": {
      "name": "gamma"
     },
     "column": "value",
     "value": 1.0,
     "was": 0.6
    }
   ]
  }
 },
 "scenarios": {
  "tight": {
   "title": "Steeper Phillips curve",
   "variants": [
    "tight"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "goodwin-cycle",
  "title": "Goodwin's growth cycle: wages and employment",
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
    "id": "calm_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The point it circles around",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "jobs",
     "expr": "100 * (alpha + gamma) / rho"
    }
   },
   {
    "id": "calm",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The point it circles around",
    "inputs": {
     "data": "calm_1.data"
    },
    "params": {
     "name": "pay",
     "expr": "100 * (1 - sigma * (alpha + beta))"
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
     "stop": 100,
     "dt": 0.01,
     "save_every": 50
    }
   },
   {
    "id": "pc_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Employment in per cent",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "work_pct",
     "expr": "100 * employment"
    }
   },
   {
    "id": "pc",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Wages in per cent",
    "inputs": {
     "data": "pc_2.data"
    },
    "params": {
     "name": "wage_pct",
     "expr": "100 * wage_share"
    }
   },
   {
    "id": "c_loop_small",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Small dots for the way",
    "inputs": {
     "data": "pc.data"
    },
    "params": {
     "name": "size",
     "expr": "1"
    }
   },
   {
    "id": "c_loop_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last moment",
    "inputs": {
     "data": "pc.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "c_loop_dot",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "One large dot",
    "inputs": {
     "data": "c_loop_end.data"
    },
    "params": {
     "name": "size",
     "expr": "25"
    }
   },
   {
    "id": "c_loop_all",
    "module": "data.stack",
    "version": "1.0.0",
    "title": "Chart only: the way and the large dot",
    "inputs": {
     "data": "c_loop_small.data",
     "data2": "c_loop_dot.data"
    },
    "params": {}
   },
   {
    "id": "c_loop_const",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Chart only: the way and the large dot, with the constants",
    "inputs": {
     "left": "c_loop_all.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "pay",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest wage share",
    "inputs": {
     "data": "pc.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "wage_pct",
       "name": "top"
      },
      {
       "fn": "min",
       "column": "wage_pct",
       "name": "low"
      }
     ]
    }
   },
   {
    "id": "jobs",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest employment",
    "inputs": {
     "data": "pc.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "work_pct",
       "name": "top"
      },
      {
       "fn": "min",
       "column": "work_pct",
       "name": "low"
      }
     ]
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
    "title": "Employment and the wage share",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "employment",
      "wage_share",
      "profit_share"
     ]
    }
   },
   {
    "id": "c_loop",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Wages against work",
    "inputs": {
     "data": "c_loop_const.data"
    },
    "params": {
     "x": "work_pct",
     "primary": [
      "wage_pct"
     ],
     "type": "bubble",
     "size": "size",
     "moment": "sigma",
     "axis_start": "data",
     "legend": "hide",
     "chart_size": "medium",
     "colours": [
      {
       "name": "wage_pct",
       "colour": "purple"
      }
     ],
     "names": [
      {
       "column": "wage_pct",
       "name": "Wages against work"
      }
     ],
     "title": "Wages, % (upwards) against people at work, % (to the right), when each euro of output needs so many euros of capital"
    }
   },
   {
    "id": "c_w",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Wages, % of income",
    "inputs": {
     "data": "pc.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "wage_pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "wage_pct",
       "name": "Wages, % of income"
      }
     ],
     "colours": [
      {
       "name": "wage_pct",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Share of the national income that goes to wages, %, per year"
    }
   },
   {
    "id": "c_e",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "People at work, %",
    "inputs": {
     "data": "pc.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "work_pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "work_pct",
       "name": "People at work, %"
      }
     ],
     "colours": [
      {
       "name": "work_pct",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "People at work, % of those who want to, per year"
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Work and wages",
    "inputs": {
     "data": "pc.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "work_pct",
      "wage_pct"
     ],
     "type": "lines",
     "names": [
      {
       "column": "work_pct",
       "name": "People at work, %"
      },
      {
       "column": "wage_pct",
       "name": "Wages, % of income"
      }
     ],
     "colours": [
      {
       "name": "work_pct",
       "colour": "blue"
      },
      {
       "name": "wage_pct",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Employment and the share of wages in the national income, %"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Goodwin (1967) took the Lotka–Volterra equations to the labour market. The employment rate v plays the prey and the wage share u the predator. Wages grow faster when employment is high (a Phillips curve): du/dt = u·(−γ + ρ·v − α). Profits (1 − u) are all invested, so output and jobs grow with them: dv/dt = v·((1 − u)/σ − α − β), with α productivity growth, β labour force growth and σ the capital–output ratio.\n\nThe two variables cycle around the equilibrium for ever, the classic picture of a class struggle that never settles. The model is a teaching base for theories of distribution and endogenous cycles.\n\nReferences: Goodwin, R. M. (1967). A growth cycle. In C. H. Feinstein (Ed.), Socialism, Capitalism and Economic Growth (pp. 54–58). Cambridge University Press; Phillips, A. W. (1958). The relation between unemployment and the rate of change of money wage rates in the United Kingdom, 1861–1957. Economica, 25(100), 283–299; Gandolfo, G. (2009). Economic Dynamics (4th ed.), ch. 24. Springer\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Goodwin (1967) took the Lotka–Volterra equations to the labour market. The employment rate v plays the prey and the wage share u the predator. Wages grow faster when employment is high (a Phillips curve): du/dt = u·(−γ + ρ·v − α). Profits (1 − u) are all invested, so output and jobs grow with them: dv/dt = v·((1 − u)/σ − α − β), with α productivity growth, β labour force growth and σ the capital–output ratio.\n\nThe two variables cycle around the equilibrium for ever, the classic picture of a class struggle that never settles. The model is a teaching base for theories of distribution and endogenous cycles.",
  "references": [
   "Goodwin, R. M. (1967). A growth cycle. In C. H. Feinstein (Ed.), Socialism, Capitalism and Economic Growth (pp. 54–58). Cambridge University Press",
   "Phillips, A. W. (1958). The relation between unemployment and the rate of change of money wage rates in the United Kingdom, 1861–1957. Economica, 25(100), 283–299",
   "Gandolfo, G. (2009). Economic Dynamics (4th ed.), ch. 24. Springer"
  ],
  "exercises": [
   "How long is one cycle? Read it from the employment line.",
   "Which peaks first, employment or the wage share? Explain with predator and prey.",
   "Is the cycle damped? Look closely: Euler's method adds a little each turn."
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
    "id": "sigma",
    "label": "Capital needed for one euro of output",
    "cell": {
     "data": "constants",
     "row": {
      "name": "sigma"
     },
     "column": "value"
    },
    "min": 4,
    "max": 6,
    "step": 0.5,
    "unit": "euros",
    "note": "Start value 4. More machines and buildings per job."
   },
   {
    "id": "rho",
    "label": "How strongly wages react to work",
    "cell": {
     "data": "constants",
     "row": {
      "name": "rho"
     },
     "column": "value"
    },
    "min": 0.72,
    "max": 0.78,
    "step": 0.01,
    "unit": "",
    "note": "Start value 0.75. Strong trade unions make it larger."
   },
   {
    "id": "alpha",
    "label": "Growth of what one employee makes",
    "cell": {
     "data": "constants",
     "row": {
      "name": "alpha"
     },
     "column": "value"
    },
    "min": 0.03,
    "max": 0.05,
    "step": 0.005,
    "unit": "a year",
    "note": "Start value 0.03, 3% a year."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Wages and jobs chase each other\n\n*This example was made with AI. It is for educational purposes only.*\n\nWhen almost everyone has work, employees can ask for more money. Good for them. But then companies earn less, invest less, and jobs disappear. With many people out of work wages fall behind, profits recover, and it all starts again. Richard Goodwin saw something familiar in it: foxes and rabbits.\n\n**What you learn here:** how two sides that depend on each other can keep going round in circles, without anything coming from outside."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "Look at which one comes first. Employment peaks, and a few years later wages do. By then the jobs are already going."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe national income is divided between wages and profits. Two rules make it move:\n\n- **Much work, higher wages.** If more than about {{calm.jobs | decimals 0 | thousands}}% of the people have a job, wages rise faster than what an employee makes. So the share of wages grows.\n- **Much profit, more work.** Companies invest all their profit. That gives new machines and new jobs. If the share of wages rises above {{calm.pay | decimals 0 | thousands}}%, too little is left to keep up with the growing population.\n\nEmployment is the prey here and wages are the hunter. The hunter grows when there is plenty of prey, and eats the prey away."
   },
   {
    "type": "text",
    "text": "## Change the economy\n\nPredict first, then move the sliders.\n\n1. Make wages react more strongly to work. Do the employees win in the end? Look at how many people have a job on average.\n2. Let production need more capital. What does that do to the share of wages?\n3. Does the circle ever become smaller or larger by itself? Follow it for a hundred years."
   },
   {
    "type": "sliders",
    "text": "**Employment it circles around:** {{calm.jobs | decimals 1 | thousands}}%, with your choices **{{calm.jobs | choices | decimals 1 | thousands}}%**\n\n**Wage share it circles around:** {{calm.pay | decimals 1 | thousands}}%, with your choices **{{calm.pay | choices | decimals 1 | thousands}}%**\n\n**Employment, lowest:** {{jobs.low | decimals 0 | thousands}}%, with your choices **{{jobs.low | choices | decimals 0 | thousands}}%**\n\n**Highest:** {{jobs.top | decimals 0 | thousands}}%, with your choices **{{jobs.top | choices | decimals 0 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_e"
   },
   {
    "type": "chart",
    "step": "c_w"
   },
   {
    "type": "chart",
    "step": "c_loop"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nNeither side wins. Wages that react more strongly do not give a larger share for wages in the long run. That share depends on how much capital is needed and on growth. What does change is how many people are out of work. That is the bitter lesson of Goodwin's model."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the wage share it circles around: 1 − 4 × (0.03 + 0.02). *(0.80.)*\n2. **By hand:** the employment it circles around: (0.03 + 0.6) ÷ 0.75. *(0.84.)*\n3. **Compare:** open the example with rabbits and foxes. Which one is the rabbit here?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo prices, no government, no banks, no foreign countries. Employees save nothing and companies invest every euro of profit. With other settings the model even gives a wage share above 100%, and that is impossible of course. That is why the sliders have narrow limits."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Goodwin, R. M. (1967). A growth cycle. In C. H. Feinstein (Ed.), *Socialism, Capitalism and Economic Growth* (pp. 54–58). Cambridge University Press.\n\n**The theory**\n\n- Gandolfo, G. (2009). *Economic Dynamics* (4th ed.), chapter 24. Springer.\n\n**Going further**\n\n- Grasselli, M. R., & Maheshwari, A. (2018). [Testing a Goodwin model with general capital accumulation rate](https://ar5iv.labs.arxiv.org/html/1803.01536). Held against ten countries.\n- The same authors, [A comment on 'Testing Goodwin: growth cycles in ten OECD countries'](https://arxiv.org/pdf/1803.01527). How an error in the data made the model look worse than it is."
   }
  ],
  "questions": [
   {
    "question": "Is it really like that?",
    "answer": "The order is right: in many countries wages follow employment around a circle, in the direction of this model. But the circles are much smaller and irregular, and governments and central banks interfere."
   },
   {
    "question": "Is this Marx?",
    "answer": "Goodwin did have him in mind. Marx described how a reserve of unemployed people keeps wages in check. Goodwin put it into two equations from biology, those of Lotka and Volterra."
   },
   {
    "question": "Why does it never stop?",
    "answer": "There is nothing in the model that slows it down, and nothing that drives it on. That is also its weak side: a small extra rule, for instance prices that rise with wages, and the circle becomes a spiral."
   }
  ],
  "tour": {
   "title": "Goodwin's growth cycle: wages and employment: a short tour",
   "steps": [
    {
     "title": "Goodwin's growth cycle: wages and employment",
     "text": "When employment is high, workers win higher wages, profits fall, investment slows and unemployment rises; then wages fall back and the cycle starts again. Goodwin's model is predator and prey in an economy.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Goodwin (1967) took the Lotka–Volterra equations to the labour market. The employment rate v plays the prey and the wage share u the predator. Wages grow faster when employment is high (a Phillips curve): du/dt = u·(−γ + ρ·v − α). Profits (1 − u) are all invested, so output and jobs grow with them: dv/dt = v·((1 − u)/σ − α − β), with α productivity growth, β labour force growth and σ the capital–output ratio.",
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
     "ask": "Why does Employment rate v change like this?",
     "object": {
      "type": "chart",
      "variable": "employment"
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
     "text": "Try these:\n\n1. How long is one cycle? Read it from the employment line.\n2. Which peaks first, employment or the wage share? Explain with predator and prey.\n3. Is the cycle damped? Look closely: Euler's method adds a little each turn."
    }
   ]
  }
 }
}
