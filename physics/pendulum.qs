{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "pendulum",
 "title": "Pendulum: small angles and large swings",
 "version": 1,
 "field": "physics",
 "description": "Two pendulums side by side: the exact one and the small-angle approximation that textbooks use. For small swings they agree; for large ones the real pendulum is slower. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "angle"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze. Leiden",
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
      "angle",
      "stock",
      "start_angle",
      "swing",
      "",
      "",
      "Exact",
      "rad",
      "Angle of the real pendulum"
     ],
     [
      "angular_velocity",
      "stock",
      "0",
      "angular_acceleration",
      "",
      "",
      "Exact",
      "rad/s",
      "Angular velocity of the real pendulum"
     ],
     [
      "swing",
      "flow",
      "angular_velocity",
      "",
      "",
      "",
      "Exact",
      "rad/s",
      "The angle changes by the angular velocity"
     ],
     [
      "angular_acceleration",
      "flow",
      "- g / length * sine(angle)",
      "",
      "",
      "",
      "Exact",
      "rad/s²",
      "Restoring force: g/L · sin θ"
     ],
     [
      "angle_small",
      "stock",
      "start_angle",
      "swing_small",
      "",
      "",
      "Approximation",
      "rad",
      "Angle with the small-angle approximation"
     ],
     [
      "angular_velocity_small",
      "stock",
      "0",
      "angular_acceleration_small",
      "",
      "",
      "Approximation",
      "rad/s",
      "Angular velocity, approximation"
     ],
     [
      "swing_small",
      "flow",
      "angular_velocity_small",
      "",
      "",
      "",
      "Approximation",
      "rad/s",
      "The angle changes by the angular velocity"
     ],
     [
      "angular_acceleration_small",
      "flow",
      "- g / length * angle_small",
      "",
      "",
      "",
      "Approximation",
      "rad/s²",
      "Restoring force with sin θ ≈ θ"
     ],
     [
      "angle_degrees",
      "aux",
      "angle * 180 / 3.14159265",
      "",
      "",
      "",
      "Exact",
      "°",
      "Angle of the real pendulum in degrees"
     ],
     [
      "small_angle_period",
      "aux",
      "2 * 3.14159265 * SQRT(length / g)",
      "",
      "",
      "",
      "Approximation",
      "s",
      "Period by the textbook formula"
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
      "g",
      9.81,
      "Acceleration of gravity (m/s²)"
     ],
     [
      "length",
      1,
      "Length of the pendulum (m)"
     ],
     [
      "start_angle",
      1.0472,
      "Starting angle (rad); 1.0472 rad = 60°"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed: the sine)",
   "embedded": {
    "columns": [
     "table",
     "x",
     "y"
    ],
    "rows": [
     [
      "sine",
      -3.141593,
      -0.0
     ],
     [
      "sine",
      -3.063053,
      -0.078459
     ],
     [
      "sine",
      -2.984513,
      -0.156434
     ],
     [
      "sine",
      -2.905973,
      -0.233445
     ],
     [
      "sine",
      -2.827433,
      -0.309017
     ],
     [
      "sine",
      -2.748894,
      -0.382683
     ],
     [
      "sine",
      -2.670354,
      -0.45399
     ],
     [
      "sine",
      -2.591814,
      -0.522499
     ],
     [
      "sine",
      -2.513274,
      -0.587785
     ],
     [
      "sine",
      -2.434734,
      -0.649448
     ],
     [
      "sine",
      -2.356194,
      -0.707107
     ],
     [
      "sine",
      -2.277655,
      -0.760406
     ],
     [
      "sine",
      -2.199115,
      -0.809017
     ],
     [
      "sine",
      -2.120575,
      -0.85264
     ],
     [
      "sine",
      -2.042035,
      -0.891007
     ],
     [
      "sine",
      -1.963495,
      -0.92388
     ],
     [
      "sine",
      -1.884956,
      -0.951057
     ],
     [
      "sine",
      -1.806416,
      -0.97237
     ],
     [
      "sine",
      -1.727876,
      -0.987688
     ],
     [
      "sine",
      -1.649336,
      -0.996917
     ],
     [
      "sine",
      -1.570796,
      -1.0
     ],
     [
      "sine",
      -1.492257,
      -0.996917
     ],
     [
      "sine",
      -1.413717,
      -0.987688
     ],
     [
      "sine",
      -1.335177,
      -0.97237
     ],
     [
      "sine",
      -1.256637,
      -0.951057
     ],
     [
      "sine",
      -1.178097,
      -0.92388
     ],
     [
      "sine",
      -1.099557,
      -0.891007
     ],
     [
      "sine",
      -1.021018,
      -0.85264
     ],
     [
      "sine",
      -0.942478,
      -0.809017
     ],
     [
      "sine",
      -0.863938,
      -0.760406
     ],
     [
      "sine",
      -0.785398,
      -0.707107
     ],
     [
      "sine",
      -0.706858,
      -0.649448
     ],
     [
      "sine",
      -0.628319,
      -0.587785
     ],
     [
      "sine",
      -0.549779,
      -0.522499
     ],
     [
      "sine",
      -0.471239,
      -0.45399
     ],
     [
      "sine",
      -0.392699,
      -0.382683
     ],
     [
      "sine",
      -0.314159,
      -0.309017
     ],
     [
      "sine",
      -0.235619,
      -0.233445
     ],
     [
      "sine",
      -0.15708,
      -0.156434
     ],
     [
      "sine",
      -0.07854,
      -0.078459
     ],
     [
      "sine",
      0.0,
      0.0
     ],
     [
      "sine",
      0.07854,
      0.078459
     ],
     [
      "sine",
      0.15708,
      0.156434
     ],
     [
      "sine",
      0.235619,
      0.233445
     ],
     [
      "sine",
      0.314159,
      0.309017
     ],
     [
      "sine",
      0.392699,
      0.382683
     ],
     [
      "sine",
      0.471239,
      0.45399
     ],
     [
      "sine",
      0.549779,
      0.522499
     ],
     [
      "sine",
      0.628319,
      0.587785
     ],
     [
      "sine",
      0.706858,
      0.649448
     ],
     [
      "sine",
      0.785398,
      0.707107
     ],
     [
      "sine",
      0.863938,
      0.760406
     ],
     [
      "sine",
      0.942478,
      0.809017
     ],
     [
      "sine",
      1.021018,
      0.85264
     ],
     [
      "sine",
      1.099557,
      0.891007
     ],
     [
      "sine",
      1.178097,
      0.92388
     ],
     [
      "sine",
      1.256637,
      0.951057
     ],
     [
      "sine",
      1.335177,
      0.97237
     ],
     [
      "sine",
      1.413717,
      0.987688
     ],
     [
      "sine",
      1.492257,
      0.996917
     ],
     [
      "sine",
      1.570796,
      1.0
     ],
     [
      "sine",
      1.649336,
      0.996917
     ],
     [
      "sine",
      1.727876,
      0.987688
     ],
     [
      "sine",
      1.806416,
      0.97237
     ],
     [
      "sine",
      1.884956,
      0.951057
     ],
     [
      "sine",
      1.963495,
      0.92388
     ],
     [
      "sine",
      2.042035,
      0.891007
     ],
     [
      "sine",
      2.120575,
      0.85264
     ],
     [
      "sine",
      2.199115,
      0.809017
     ],
     [
      "sine",
      2.277655,
      0.760406
     ],
     [
      "sine",
      2.356194,
      0.707107
     ],
     [
      "sine",
      2.434734,
      0.649448
     ],
     [
      "sine",
      2.513274,
      0.587785
     ],
     [
      "sine",
      2.591814,
      0.522499
     ],
     [
      "sine",
      2.670354,
      0.45399
     ],
     [
      "sine",
      2.748894,
      0.382683
     ],
     [
      "sine",
      2.827433,
      0.309017
     ],
     [
      "sine",
      2.905973,
      0.233445
     ],
     [
      "sine",
      2.984513,
      0.156434
     ],
     [
      "sine",
      3.063053,
      0.078459
     ],
     [
      "sine",
      3.141593,
      0.0
     ]
    ]
   }
  }
 },
 "variants": {
  "small": {
   "of": "constants",
   "title": "Small swing of 10°",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_angle"
     },
     "column": "value",
     "value": 0.1745,
     "was": 1.0472
    }
   ]
  },
  "large": {
   "of": "constants",
   "title": "Large swing of 150°",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_angle"
     },
     "column": "value",
     "value": 2.618,
     "was": 1.0472
    }
   ]
  }
 },
 "scenarios": {
  "small": {
   "title": "Small swing of 10°",
   "variants": [
    "small"
   ]
  },
  "large": {
   "title": "Large swing of 150°",
   "variants": [
    "large"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "pendulum",
  "title": "Pendulum: small angles and large swings",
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
     "stop": 12,
     "dt": 0.0005,
     "save_every": 120
    }
   },
   {
    "id": "start_deg",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Angle in degrees",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "degrees",
     "expr": "angle_degrees"
    }
   },
   {
    "id": "deg",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Angle by the schoolbook, degrees",
    "inputs": {
     "data": "start_deg.data"
    },
    "params": {
     "name": "book",
     "expr": "angle_small * 180 / 3.14159265"
    }
   },
   {
    "id": "c_book",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Schoolbook, degrees",
    "inputs": {
     "data": "deg.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "book"
     ],
     "type": "line",
     "names": [
      {
       "column": "book",
       "name": "Schoolbook, degrees"
      }
     ],
     "colours": [
      {
       "name": "book",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Angle by the schoolbook, degrees"
    }
   },
   {
    "id": "c_real",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Real pendulum, degrees",
    "inputs": {
     "data": "deg.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "degrees"
     ],
     "type": "line",
     "names": [
      {
       "column": "degrees",
       "name": "Real pendulum, degrees"
      }
     ],
     "colours": [
      {
       "name": "degrees",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Angle of the real pendulum, degrees"
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Two pendulums",
    "inputs": {
     "data": "deg.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "degrees",
      "book"
     ],
     "type": "lines",
     "names": [
      {
       "column": "degrees",
       "name": "Real pendulum"
      },
      {
       "column": "book",
       "name": "Schoolbook"
      }
     ],
     "colours": [
      {
       "name": "degrees",
       "colour": "blue"
      },
      {
       "name": "book",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Angle, degrees, per second"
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
    "title": "Exact and small-angle pendulum",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "angle",
      "angle_small",
      "angle_degrees"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A pendulum of length L obeys d²θ/dt² = −(g/L)·sin θ. For small angles sin θ ≈ θ, which gives harmonic motion with period T = 2π·√(L/g), independent of the amplitude: Galileo's isochronism.\n\nFor larger swings the restoring force is weaker than the approximation assumes, so the period grows: about 7 % longer at 60°, and without bound towards 180°. The model computes sin θ from a lookup table (a graphical function) so both versions can run side by side.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.\n\nReferences: Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze. Leiden; Huygens, C. (1673). Horologium Oscillatorium. Paris; Baker, G. L., & Blackburn, J. A. (2005). The Pendulum: A Case Study in Physics. Oxford University Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "A pendulum of length L obeys d²θ/dt² = −(g/L)·sin θ. For small angles sin θ ≈ θ, which gives harmonic motion with period T = 2π·√(L/g), independent of the amplitude: Galileo's isochronism.\n\nFor larger swings the restoring force is weaker than the approximation assumes, so the period grows: about 7 % longer at 60°, and without bound towards 180°. The model computes sin θ from a lookup table (a graphical function) so both versions can run side by side.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.",
  "references": [
   "Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze. Leiden",
   "Huygens, C. (1673). Horologium Oscillatorium. Paris",
   "Baker, G. L., & Blackburn, J. A. (2005). The Pendulum: A Case Study in Physics. Oxford University Press"
  ],
  "exercises": [
   "With a 10° swing, do the two lines still differ after 12 seconds?",
   "Measure the period at 150° and compare with 2π·√(L/g) = 2.01 s.",
   "Make the pendulum 4 times longer. How much longer is the period?"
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
    "id": "start_angle",
    "label": "Angle at the start",
    "cell": {
     "data": "constants",
     "row": {
      "name": "start_angle"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 2.6,
    "step": 0.05,
    "unit": "rad",
    "note": "1 radian is 57 degrees. So 0.15 is about nine degrees and 2.6 almost straight up.",
    "min_text": "6 degrees",
    "max_text": "149 degrees"
   },
   {
    "id": "length",
    "label": "Length",
    "cell": {
     "data": "constants",
     "row": {
      "name": "length"
     },
     "column": "value"
    },
    "min": 0.25,
    "max": 4,
    "step": 0.05,
    "unit": "m",
    "note": "From the pivot to the middle of the weight."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Does a large swing take longer?\n\n*This example was made with AI. It is for educational purposes only.*\n\nGalileo is said to have watched a lamp swing in the cathedral of Pisa and timed it with his pulse. Large swing or small swing, it seemed to take the same time. Every schoolbook gives his rule. This model lets a real pendulum swing next to the one from the schoolbook, both from {{start_deg.degrees | time = 0 | decimals 0 | thousands}} degrees.\n\n**What you learn here:** what sets the rhythm of a pendulum, and when a simple formula is good enough."
   },
   {
    "type": "chart",
    "step": "c_both"
   },
   {
    "type": "text",
    "text": "They start together. After a few swings the real one falls behind."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nGravity pulls the pendulum back to the middle. How hard depends on the angle:\n\n- **Real pendulum:** pull = g ÷ length × sin(angle)\n- **Schoolbook:** pull = g ÷ length × angle\n\nFor small angles sin(angle) and the angle are nearly the same number, in radians. For large angles the sine is smaller, so the real pull is weaker and the swing takes longer.\n\nThe schoolbook gives the time of one swing there and back, the **period**: 2π × √(length ÷ g). Here that is {{sim.data.small_angle_period | time = last | decimals 2 | thousands}} seconds.\n\nThe computer takes small steps in time. In each step it works out the changes and adds them up. This is called **Euler's method**. "
   },
   {
    "type": "text",
    "text": "## Give it a push\n\nPredict first, then move the sliders.\n\n1. Start with a small angle. Do the two still drift apart?\n2. Start almost straight up. What does the real one do that the schoolbook does not?\n3. Make it four times as long. What happens to the period?"
   },
   {
    "type": "sliders",
    "text": "**Period by the schoolbook:** {{sim.data.small_angle_period | time = last | decimals 2 | thousands}} seconds, with your choices **{{sim.data.small_angle_period | time = last | choices | decimals 2 | thousands}} seconds**\n\n**Real angle after 12 seconds:** {{deg.degrees | time = 12 | decimals 0 | thousands}}°, with your choices **{{deg.degrees | time = 12 | choices | decimals 0 | thousands}}°**\n\n**Schoolbook angle after 12 seconds:** {{deg.book | time = 12 | decimals 0 | thousands}}°, with your choices **{{deg.book | time = 12 | choices | decimals 0 | thousands}}°**"
   },
   {
    "type": "chart",
    "step": "c_real"
   },
   {
    "type": "chart",
    "step": "c_book"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nAt ten degrees the two lines nearly coincide. Almost straight up the real pendulum hangs still for a while before it falls, and a swing takes far longer. At sixty degrees a real swing takes about 7% longer. Four times the length gives twice the period, and the mass plays no part at all."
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
    "text": "## Work it out yourself\n\n1. **Do it:** tie a weight to a string of one metre. Time ten swings from ten degrees and ten from sixty degrees.\n2. **By hand:** how long must a pendulum be to take one second for a full swing? *(About 25 centimetres.)*\n3. **Measure:** use your pendulum to work out g, from g = 4π² × length ÷ period²."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThere is no friction, so it never stops. The string is stiff and weighs nothing. The sine comes from a table in this model, which is why you can compare the two versions."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Galilei, G. (1638). *Discorsi e dimostrazioni matematiche intorno a due nuove scienze*. Leiden.\n- Huygens, C. (1673). *Horologium Oscillatorium*. Paris.\n\n**The theory**\n\n- OpenStax University Physics, [Pendulums](https://openstax.org/books/university-physics-volume-1/pages/15-4-pendulums). The formula and where it comes from.\n\n**Going further**\n\n- Baker, G. L., & Blackburn, J. A. (2005). *The Pendulum: A Case Study in Physics*. Oxford University Press."
   }
  ],
  "questions": [
   {
    "question": "Was Galileo wrong?",
    "answer": "A little. His rule holds for small swings, and those are the ones he saw. Huygens showed later that a pendulum keeps perfect time only when it follows a special curve, a cycloid."
   },
   {
    "question": "Why does the mass not matter?",
    "answer": "A heavier weight is pulled harder, but it is also harder to set in motion. The two cancel out exactly."
   },
   {
    "question": "When is a simple formula good enough?",
    "answer": "When the error is smaller than you care about. For a clock that swings four degrees it is fine: the error is less than a thousandth. Yet a clock maker does correct it, because it adds up to seconds a day."
   }
  ],
  "tour": {
   "title": "Pendulum: small angles and large swings: a short tour",
   "steps": [
    {
     "title": "Pendulum: small angles and large swings",
     "text": "Two pendulums side by side: the exact one and the small-angle approximation that textbooks use. For small swings they agree; for large ones the real pendulum is slower.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A pendulum of length L obeys d²θ/dt² = −(g/L)·sin θ. For small angles sin θ ≈ θ, which gives harmonic motion with period T = 2π·√(L/g), independent of the amplitude: Galileo's isochronism.",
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
     "ask": "Why does Angle of the real pendulum [rad] change like this?",
     "object": {
      "type": "chart",
      "variable": "angle"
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
     "text": "Try these:\n\n1. With a 10° swing, do the two lines still differ after 12 seconds?\n2. Measure the period at 150° and compare with 2π·√(L/g) = 2.01 s.\n3. Make the pendulum 4 times longer. How much longer is the period?"
    }
   ]
  }
 }
}
