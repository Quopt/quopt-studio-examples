{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "brusselator",
 "title": "Oscillating reaction: the Brusselator",
 "version": 1,
 "field": "chemistry",
 "description": "Some reactions do not settle but oscillate, as the Belousov–Zhabotinsky reaction does in the lab. The Brusselator is the simplest model of such a chemical clock. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "x"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Prigogine, I., & Lefever, R. (1968). Symmetry breaking instabilities in dissipative systems II. Journal of Chemical Physics, 48(4), 1695–1700",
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
      "x",
      "stock",
      "1",
      "x_change",
      "",
      "",
      "Reaction",
      "mol/L",
      "Concentration of X"
     ],
     [
      "y",
      "stock",
      "1",
      "y_change",
      "",
      "",
      "Reaction",
      "mol/L",
      "Concentration of Y"
     ],
     [
      "x_change",
      "flow",
      "a - (b + 1) * x + x ^ 2 * y",
      "",
      "",
      "",
      "Reaction",
      "mol/(L·s)",
      "Net production of X"
     ],
     [
      "y_change",
      "flow",
      "b * x - x ^ 2 * y",
      "",
      "",
      "",
      "Reaction",
      "mol/(L·s)",
      "Net production of Y"
     ],
     [
      "threshold",
      "aux",
      "1 + a ^ 2",
      "",
      "",
      "",
      "Reaction",
      "",
      "B above this oscillates"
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
      "a",
      1,
      "Concentration of A, held constant"
     ],
     [
      "b",
      3,
      "Concentration of B, held constant"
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
  "stable": {
   "of": "constants",
   "title": "B below the threshold",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "b"
     },
     "column": "value",
     "value": 1.5,
     "was": 3
    }
   ]
  },
  "strong": {
   "of": "constants",
   "title": "B far above the threshold",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "b"
     },
     "column": "value",
     "value": 4.5,
     "was": 3
    }
   ]
  }
 },
 "scenarios": {
  "stable": {
   "title": "B below the threshold",
   "variants": [
    "stable"
   ]
  },
  "strong": {
   "title": "B far above the threshold",
   "variants": [
    "strong"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "brusselator",
  "title": "Oscillating reaction: the Brusselator",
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
     "stop": 50,
     "dt": 0.005,
     "save_every": 50
    }
   },
   {
    "id": "late",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The last twenty seconds",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">=",
       "value": 30
      }
     ]
    }
   },
   {
    "id": "swing",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest X in the last twenty seconds",
    "inputs": {
     "data": "late.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "x",
       "name": "top"
      },
      {
       "fn": "min",
       "column": "x",
       "name": "low"
      }
     ]
    }
   },
   {
    "id": "c_loop_small",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Small dots for the way",
    "inputs": {
     "data": "sim.data"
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
     "data": "sim.data"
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
    "title": "X and Y over time",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "x",
      "y"
     ]
    }
   },
   {
    "id": "c_loop",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Y against X",
    "inputs": {
     "data": "c_loop_const.data"
    },
    "params": {
     "x": "x",
     "primary": [
      "y"
     ],
     "type": "bubble",
     "size": "size",
     "moment": "b",
     "axis_start": "data",
     "legend": "hide",
     "chart_size": "medium",
     "colours": [
      {
       "name": "y",
       "colour": "purple"
      }
     ],
     "names": [
      {
       "column": "y",
       "name": "Y against X"
      }
     ],
     "title": "Y (upwards) against X (to the right), for a concentration of B in mol/L"
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "X and Y",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "x",
      "y"
     ],
     "type": "lines",
     "names": [
      {
       "column": "x",
       "name": "X"
      },
      {
       "column": "y",
       "name": "Y"
      }
     ],
     "colours": [
      {
       "name": "x",
       "colour": "blue"
      },
      {
       "name": "y",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Concentration, mol/L, per second"
    }
   },
   {
    "id": "c_y",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Y, mol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "y"
     ],
     "type": "line",
     "names": [
      {
       "column": "y",
       "name": "Y, mol/L"
      }
     ],
     "colours": [
      {
       "name": "y",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Concentration of Y, mol/L, per second"
    }
   },
   {
    "id": "c_x",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "X, mol/L",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "x"
     ],
     "type": "line",
     "names": [
      {
       "column": "x",
       "name": "X, mol/L"
      }
     ],
     "colours": [
      {
       "name": "x",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Concentration of X, mol/L, per second"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Prigogine and Lefever (1968) proposed four steps: A → X, B + X → Y + D, 2X + Y → 3X, X → E. With A and B held constant this gives dX/dt = A − (B + 1)·X + X²·Y and dY/dt = B·X − X²·Y. The step 2X + Y → 3X is autocatalytic: X speeds up its own production.\n\nThe fixed point X = A, Y = B/A is stable when B < 1 + A². Above that threshold it loses stability (a Hopf bifurcation) and the concentrations cycle on a limit cycle, whatever the start. Far from equilibrium, chemistry can keep time: the basis of Prigogine's work on dissipative structures (Nobel Prize 1977).\n\nReferences: Prigogine, I., & Lefever, R. (1968). Symmetry breaking instabilities in dissipative systems II. Journal of Chemical Physics, 48(4), 1695–1700; Strogatz, S. H. (2015). Nonlinear Dynamics and Chaos (2nd ed.), ch. 8 (Hopf bifurcations, exercise on the Brusselator). Westview Press; Zhabotinsky, A. M. (1964). Periodic processes of malonic acid oxidation in a liquid phase. Biofizika, 9, 306–311\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Prigogine and Lefever (1968) proposed four steps: A → X, B + X → Y + D, 2X + Y → 3X, X → E. With A and B held constant this gives dX/dt = A − (B + 1)·X + X²·Y and dY/dt = B·X − X²·Y. The step 2X + Y → 3X is autocatalytic: X speeds up its own production.\n\nThe fixed point X = A, Y = B/A is stable when B < 1 + A². Above that threshold it loses stability (a Hopf bifurcation) and the concentrations cycle on a limit cycle, whatever the start. Far from equilibrium, chemistry can keep time: the basis of Prigogine's work on dissipative structures (Nobel Prize 1977).",
  "references": [
   "Prigogine, I., & Lefever, R. (1968). Symmetry breaking instabilities in dissipative systems II. Journal of Chemical Physics, 48(4), 1695–1700",
   "Strogatz, S. H. (2015). Nonlinear Dynamics and Chaos (2nd ed.), ch. 8 (Hopf bifurcations, exercise on the Brusselator). Westview Press",
   "Zhabotinsky, A. M. (1964). Periodic processes of malonic acid oxidation in a liquid phase. Biofizika, 9, 306–311"
  ],
  "exercises": [
   "With B = 1.5, where do X and Y settle? Compare with X = A, Y = B/A.",
   "Measure the period of the oscillation at B = 3 and at B = 4.5.",
   "Change the starting values of X and Y: does the cycle end up the same?"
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
    "id": "b",
    "label": "Concentration of B",
    "cell": {
     "data": "constants",
     "row": {
      "name": "b"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 5,
    "step": 0.1,
    "unit": "mol/L",
    "note": "The fuel for the swings.",
    "min_text": "calm",
    "max_text": "wild"
   },
   {
    "id": "a",
    "label": "Concentration of A",
    "cell": {
     "data": "constants",
     "row": {
      "name": "a"
     },
     "column": "value"
    },
    "min": 0.5,
    "max": 2,
    "step": 0.1,
    "unit": "mol/L",
    "note": "More A makes the resting point more stable."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# A chemical clock\n\n*This example was made with AI. It is for educational purposes only.*\n\nMix some substances and wait. You expect the mixture to settle down. In 1951 Boris Belousov saw one that did not: it changed colour, changed back, and kept going for an hour. Nobody believed him. This model is the simplest reaction that ticks like that.\n\n**What you learn here:** how a reaction that speeds itself up can keep time, and where the border lies between settling down and swinging for ever."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "Y builds up slowly. Then X shoots up, eats the Y away, and collapses. After that it all starts again, in the same rhythm."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nTwo substances, A and B, are kept at a fixed level. From them two others are made, X and Y, in four steps:\n\n1. A turns into X\n2. B and X turn into Y\n3. two X and one Y turn into **three X**\n4. X disappears\n\nStep 3 is the special one. X helps to make more X: the more there is, the faster it goes. That is called **autocatalysis**. But each time it uses up one Y, and when Y runs out, the fire goes out. Then Y builds up again.\n\nThere is a resting point: X = A and Y = B ÷ A. If B is smaller than 1 + A², the reaction finds it. If B is larger, it circles around it for ever."
   },
   {
    "type": "text",
    "text": "## Find the border\n\nPredict first, then move the sliders.\n\n1. Lower B in small steps. Between which values do the swings die out?\n2. With A at 1.5, what must B be to swing? Work out 1 + A² first, then test it.\n3. Raise B to 5. Do the peaks come faster or slower?"
   },
   {
    "type": "sliders",
    "text": "**Border: B has to be above this:** {{sim.data.threshold | time = last | decimals 2 | thousands}}, with your choices **{{sim.data.threshold | time = last | choices | decimals 2 | thousands}}**\n\n**X in the last twenty seconds, highest:** {{swing.top | decimals 2 | thousands}} mol/L, with your choices **{{swing.top | choices | decimals 2 | thousands}} mol/L**\n\n**Lowest:** {{swing.low | decimals 2 | thousands}} mol/L, with your choices **{{swing.low | choices | decimals 2 | thousands}} mol/L**"
   },
   {
    "type": "chart",
    "step": "c_x"
   },
   {
    "type": "chart",
    "step": "c_y"
   },
   {
    "type": "chart",
    "step": "c_loop"
   },
   {
    "type": "text",
    "text": "In the last chart time is not on an axis. Each dot is a moment. A closed loop means that the same states return again and again. This is called a **limit cycle**: wherever you start, you end up on the same loop."
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nCrossing the border does not make the reaction a little different. It changes the kind of behaviour, from rest to rhythm. Mathematicians call such a border a **bifurcation**, this one a **Hopf bifurcation**."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the resting point for A = 1 and B = 3. *(X = 1, Y = 3.)*\n2. **By hand:** for A = 2, above which B does the swinging start? *(Above 5.)*\n3. **Measure it:** read the time between two peaks from the chart. Repeat with another B."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe mixture is the same everywhere here. In a dish without stirring the substances also spread, and then you get rings and spirals. The amounts of A and B do not run out, and the reaction cannot go backwards."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Prigogine, I., & Lefever, R. (1968). Symmetry breaking instabilities in dissipative systems II. *Journal of Chemical Physics*, 48(4), 1695–1700.\n- Zhabotinsky, A. M. (1964). Periodic processes of malonic acid oxidation in a liquid phase. *Biofizika*, 9, 306–311.\n\n**The theory**\n\n- Strogatz, S. H. (2015). *Nonlinear Dynamics and Chaos* (2nd ed.), chapter 8. Westview Press. The Brusselator is one of the exercises.\n\n**Going further**\n\n- Scholarpedia, [Reaction-diffusion systems](https://www.scholarpedia.org/article/Reaction-diffusion_systems). What happens when the substances also spread: stripes, spots and spirals."
   }
  ],
  "questions": [
   {
    "question": "Does this break the laws of nature?",
    "answer": "That is what people told Belousov. A closed bottle does indeed settle down in the end. The clock runs only as long as A and B are supplied, just as a real clock needs a spring or a battery."
   },
   {
    "question": "Does the Brusselator exist?",
    "answer": "Not as a real reaction. It was thought up in Brussels to understand the principle with as few steps as possible. The real reaction of Belousov and Zhabotinsky has dozens of steps."
   },
   {
    "question": "Why does it matter?",
    "answer": "Living cells are full of such clocks. Your day and night rhythm rests on substances that slow down and speed up their own making."
   }
  ],
  "tour": {
   "title": "Oscillating reaction: the Brusselator: a short tour",
   "steps": [
    {
     "title": "Oscillating reaction: the Brusselator",
     "text": "Some reactions do not settle but oscillate, as the Belousov–Zhabotinsky reaction does in the lab. The Brusselator is the simplest model of such a chemical clock.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Prigogine and Lefever (1968) proposed four steps: A → X, B + X → Y + D, 2X + Y → 3X, X → E. With A and B held constant this gives dX/dt = A − (B + 1)·X + X²·Y and dY/dt = B·X − X²·Y. The step 2X + Y → 3X is autocatalytic: X speeds up its own production.",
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
     "ask": "Why does Concentration of X [mol/L] change like this?",
     "object": {
      "type": "chart",
      "variable": "x"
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
     "text": "Try these:\n\n1. With B = 1.5, where do X and Y settle? Compare with X = A, Y = B/A.\n2. Measure the period of the oscillation at B = 3 and at B = 4.5.\n3. Change the starting values of X and Y: does the cycle end up the same?"
    }
   ]
  }
 }
}
