{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "projectile-drag",
 "title": "Projectile: a throw with and without air",
 "version": 1,
 "field": "physics",
 "description": "A ball is launched at 50 m/s and 45°. Without air it flies a symmetric parabola; with air resistance it falls shorter and steeper. The model follows x and y step by step. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "y"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze, fourth day. Leiden",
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
      "0",
      "move_x",
      "",
      "",
      "Position",
      "m",
      "Horizontal distance"
     ],
     [
      "y",
      "stock",
      "0.001",
      "move_y",
      "",
      "",
      "Position",
      "m",
      "Height"
     ],
     [
      "vx",
      "stock",
      "v0 * cos_angle",
      "ax",
      "",
      "",
      "Velocity",
      "m/s",
      "Horizontal velocity"
     ],
     [
      "vy",
      "stock",
      "v0 * sin_angle",
      "ay",
      "",
      "",
      "Velocity",
      "m/s",
      "Vertical velocity"
     ],
     [
      "flying",
      "aux",
      "IF y > 0 THEN 1 ELSE 0",
      "",
      "",
      "",
      "Position",
      "",
      "1 while the ball is in the air"
     ],
     [
      "speed",
      "aux",
      "SQRT(vx ^ 2 + vy ^ 2)",
      "",
      "",
      "",
      "Velocity",
      "m/s",
      "Speed along the path"
     ],
     [
      "move_x",
      "flow",
      "flying * vx",
      "",
      "",
      "",
      "Position",
      "m/s",
      "x changes by vx while flying"
     ],
     [
      "move_y",
      "flow",
      "flying * vy",
      "",
      "",
      "",
      "Position",
      "m/s",
      "y changes by vy while flying"
     ],
     [
      "ax",
      "flow",
      "flying * (- k * speed * vx)",
      "",
      "",
      "",
      "Velocity",
      "m/s²",
      "Drag slows the horizontal motion"
     ],
     [
      "ay",
      "flow",
      "flying * (- g - k * speed * vy)",
      "",
      "",
      "",
      "Velocity",
      "m/s²",
      "Gravity and drag on the vertical motion"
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
      "v0",
      50,
      "Launch speed (m/s)"
     ],
     [
      "cos_angle",
      0.7071,
      "cos of the launch angle (45°)"
     ],
     [
      "sin_angle",
      0.7071,
      "sin of the launch angle (45°)"
     ],
     [
      "k",
      0.002,
      "Drag per kg, c/m (1/m), roughly a baseball"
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
  "angles": {
   "title": "Angles",
   "description": "The cosine and the sine of the angles you can choose. One row per angle.",
   "embedded": {
    "columns": [
     "angle",
     "cos",
     "sin"
    ],
    "rows": [
     [
      10,
      0.984808,
      0.173648
     ],
     [
      15,
      0.965926,
      0.258819
     ],
     [
      20,
      0.939693,
      0.34202
     ],
     [
      25,
      0.906308,
      0.422618
     ],
     [
      30,
      0.866025,
      0.5
     ],
     [
      35,
      0.819152,
      0.573576
     ],
     [
      40,
      0.766044,
      0.642788
     ],
     [
      45,
      0.707107,
      0.707107
     ],
     [
      50,
      0.642788,
      0.766044
     ],
     [
      55,
      0.573576,
      0.819152
     ],
     [
      60,
      0.5,
      0.866025
     ],
     [
      65,
      0.422618,
      0.906308
     ],
     [
      70,
      0.34202,
      0.939693
     ],
     [
      75,
      0.258819,
      0.965926
     ],
     [
      80,
      0.173648,
      0.984808
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "launch": {
   "title": "Your angle",
   "description": "The angle at which you hit the ball.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "launch_angle",
      45
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "vacuum": {
   "of": "constants",
   "title": "No air",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "k"
     },
     "column": "value",
     "value": 0,
     "was": 0.002
    }
   ]
  },
  "flat": {
   "of": "constants",
   "title": "Launched at 35°",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "cos_angle"
     },
     "column": "value",
     "value": 0.8192,
     "was": 0.7071
    },
    {
     "match": {
      "name": "sin_angle"
     },
     "column": "value",
     "value": 0.5736,
     "was": 0.7071
    }
   ]
  }
 },
 "scenarios": {
  "vacuum": {
   "title": "No air",
   "variants": [
    "vacuum"
   ]
  },
  "flat": {
   "title": "Launched at 35°",
   "variants": [
    "flat"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "projectile-drag",
  "title": "Projectile: a throw with and without air",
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
    "id": "angles",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Cosine and sine per angle",
    "params": {
     "data": "angles"
    }
   },
   {
    "id": "launch",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your angle",
    "params": {
     "data": "launch"
    }
   },
   {
    "id": "launch_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your angle in one row",
    "inputs": {
     "data": "launch.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "angle_choice",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every angle next to yours",
    "inputs": {
     "left": "angles.data",
     "right": "launch_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "angle_same",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The row of your angle",
    "inputs": {
     "data": "angle_choice.data"
    },
    "params": {
     "name": "same",
     "expr": "1 if angle == launch_angle else 0"
    }
   },
   {
    "id": "angle_row",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Only your angle",
    "inputs": {
     "data": "angle_same.data"
    },
    "params": {
     "where": [
      {
       "column": "same",
       "op": "==",
       "value": 1
      }
     ]
    }
   },
   {
    "id": "k_angle",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The constants with your angle",
    "inputs": {
     "left": "k.data",
     "right": "angle_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "k_value",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Cosine and sine of your angle",
    "inputs": {
     "data": "k_angle.data"
    },
    "params": {
     "name": "value",
     "expr": "cos if name == 'cos_angle' and angle != 45 else (sin if name == 'sin_angle' and angle != 45 else value)"
    }
   },
   {
    "id": "k_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The constants for the throw",
    "inputs": {
     "data": "k_value.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "name"
      },
      {
       "column": "value"
      }
     ]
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
    "title": "Step by step through the air",
    "inputs": {
     "equations": "eq.data",
     "constants": "k_ready.data",
     "tables": "lk.data"
    },
    "params": {
     "start": 0,
     "stop": 8,
     "dt": 0.002,
     "save_every": 20
    }
   },
   {
    "id": "c_path_small",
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
    "id": "c_path_end",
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
    "id": "c_path_dot",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "One large dot",
    "inputs": {
     "data": "c_path_end.data"
    },
    "params": {
     "name": "size",
     "expr": "25"
    }
   },
   {
    "id": "c_path_all",
    "module": "data.stack",
    "version": "1.0.0",
    "title": "Chart only: the way and the large dot",
    "inputs": {
     "data": "c_path_small.data",
     "data2": "c_path_dot.data"
    },
    "params": {}
   },
   {
    "id": "c_path_const",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Chart only: the way and the large dot, with the constants",
    "inputs": {
     "left": "c_path_all.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "high",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The highest point",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "y",
       "name": "height"
      },
      {
       "fn": "sum",
       "column": "flying",
       "name": "moments"
      }
     ]
    }
   },
   {
    "id": "flight",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Time in the air",
    "inputs": {
     "data": "high.data"
    },
    "params": {
     "name": "seconds",
     "expr": "moments * 0.04"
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
    "title": "Height and distance of the throw",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "y",
      "x",
      "speed"
     ]
    }
   },
   {
    "id": "c_speed",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Speed, m/s",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "speed"
     ],
     "type": "line",
     "names": [
      {
       "column": "speed",
       "name": "Speed, m/s"
      }
     ],
     "colours": [
      {
       "name": "speed",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Speed of the ball, metres a second, per second"
    }
   },
   {
    "id": "c_path",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Height, m",
    "inputs": {
     "data": "c_path_const.data"
    },
    "params": {
     "x": "x",
     "primary": [
      "y"
     ],
     "type": "bubble",
     "size": "size",
     "moment": "v0",
     "axis_start": "data",
     "legend": "hide",
     "chart_size": "medium",
     "colours": [
      {
       "name": "y",
       "colour": "blue"
      }
     ],
     "names": [
      {
       "column": "y",
       "name": "Height, m"
      }
     ],
     "title": "Path of the ball, metres, launch speed in m/s"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Without air the horizontal speed stays constant and the vertical speed falls by g every second, so the path is a parabola with range v₀²·sin(2α)/g (255 m here) and the best angle is 45°.\n\nAir resistance F = c·v² points against the motion, so per kg it is −k·|v|·vx and −k·|v|·vy with k = c/m. It couples the two directions, the path becomes asymmetric and the best angle drops below 45°. There is no closed formula; a simulation is the natural tool. The flows stop when the ball lands (y = 0).\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.\n\nReferences: Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze, fourth day. Leiden; Taylor, J. R. (2005). Classical Mechanics, ch. 2.4 (quadratic air resistance). University Science Books; Giordano, N. J., & Nakanishi, H. (2006). Computational Physics (2nd ed.), ch. 2 (realistic projectile motion). Pearson\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Without air the horizontal speed stays constant and the vertical speed falls by g every second, so the path is a parabola with range v₀²·sin(2α)/g (255 m here) and the best angle is 45°.\n\nAir resistance F = c·v² points against the motion, so per kg it is −k·|v|·vx and −k·|v|·vy with k = c/m. It couples the two directions, the path becomes asymmetric and the best angle drops below 45°. There is no closed formula; a simulation is the natural tool. The flows stop when the ball lands (y = 0).\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.",
  "references": [
   "Galilei, G. (1638). Discorsi e dimostrazioni matematiche intorno a due nuove scienze, fourth day. Leiden",
   "Taylor, J. R. (2005). Classical Mechanics, ch. 2.4 (quadratic air resistance). University Science Books",
   "Giordano, N. J., & Nakanishi, H. (2006). Computational Physics (2nd ed.), ch. 2 (realistic projectile motion). Pearson"
  ],
  "exercises": [
   "Without air, does the ball land at 255 m after 7.2 s, as the formulas say?",
   "With air, compare the throw at 45° with the throw at 35°: which goes further?",
   "Where is the speed lowest, and why is it not zero there?"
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
    "id": "launch_angle",
    "label": "Angle",
    "cell": {
     "data": "launch",
     "row": {
      "name": "launch_angle"
     },
     "column": "value"
    },
    "min": 10,
    "max": 80,
    "step": 5,
    "unit": "degrees",
    "note": "0 is flat over the ground, 90 straight up."
   },
   {
    "id": "v0",
    "label": "Launch speed",
    "cell": {
     "data": "constants",
     "row": {
      "name": "v0"
     },
     "column": "value"
    },
    "min": 10,
    "max": 70,
    "step": 1,
    "unit": "m/s",
    "note": "A hard-hit baseball leaves the bat at about 50 m/s, 180 km/h."
   },
   {
    "id": "k",
    "label": "Air resistance",
    "cell": {
     "data": "constants",
     "row": {
      "name": "k"
     },
     "column": "value"
    },
    "min": 0,
    "max": 0.02,
    "step": 0.001,
    "unit": "",
    "note": "0 is no air at all, as on the Moon. A baseball about 0.002, a table tennis ball far more.",
    "min_text": "no air",
    "max_text": "light ball"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# How far does the ball fly?\n\n*This example was made with AI. It is for educational purposes only.*\n\nYou hit a ball at {{k_row.v0 | decimals 0 | thousands}} metres a second, at an angle of 45 degrees. A schoolbook without air says it lands after 255 metres. In this model, with air, it lands after {{sim.data.x | time = last | decimals 0 | thousands}} metres.\n\n**What you learn here:** how a throw is built from two movements, and what air does to the best angle."
   },
   {
    "type": "chart",
    "step": "c_path"
   },
   {
    "type": "text",
    "text": "The large dot is where the ball lands. The way down is steeper than the way up: air slows the ball the whole time."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nA throw is two movements at the same time.\n\n- **Forward:** nothing pushes the ball any more. Without air the speed stays the same.\n- **Up and down:** gravity takes off 9.81 metres a second, every second. So the ball rises more and more slowly, stands still for a moment, and falls.\n\n**Air** pushes against the direction of flight, with k × speed². That slows down both movements. For a baseball k is about {{k_row.k | decimals 3 | thousands}}.\n\nWithout air there is a formula for the landing point. With air there is none, and you have to calculate step by step. The computer takes small steps in time. In each step it works out the changes and adds them up. This is called **Euler's method**. "
   },
   {
    "type": "text",
    "text": "## Take the shot\n\nPredict first, then move the sliders.\n\n1. Take the air away. Does the ball land at 255 metres?\n2. Look for the best angle, first without air and then with air.\n3. Double the speed from 25 to 50 m/s without air. How many times as far?"
   },
   {
    "type": "sliders",
    "text": "**Lands after:** {{sim.data.x | time = last | decimals 0 | thousands}} metres, with your choices **{{sim.data.x | time = last | choices | decimals 0 | thousands}} metres**\n\n**Highest point:** {{high.height | decimals 0 | thousands}} metres, with your choices **{{high.height | choices | decimals 0 | thousands}} metres**\n\n**Time in the air:** {{flight.seconds | decimals 1 | thousands}} seconds, with your choices **{{flight.seconds | choices | decimals 1 | thousands}} seconds**"
   },
   {
    "type": "chart",
    "step": "c_path"
   },
   {
    "type": "chart",
    "step": "c_speed"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWithout air 45 degrees is best, and twice the speed takes you four times as far. With air the best angle is lower, here some 42 degrees: the longer the ball is up, the longer the air can slow it down. Take k = 0.01 and it is lower still."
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
    "text": "## Work it out yourself\n\n1. **By hand:** without air the distance is speed² × sin(2 × angle) ÷ g. Work it out for 50 m/s and 45 degrees. *(2500 ÷ 9.81 = 255 metres.)*\n2. **Do it:** film a throw from the side and mark the ball in each frame. Is the path symmetric?\n3. **Try:** find two different angles that land at the same spot without air."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThere is no wind and no spin, and the ground is flat. A ball that is still in the air after eight seconds has not landed yet in this model."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Galilei, G. (1638). *Discorsi e dimostrazioni matematiche intorno a due nuove scienze*, fourth day. Leiden.\n\n**The theory**\n\n- PhET, [Projectile motion](https://phet.colorado.edu/en/simulations/projectile-motion). A free simulation in which you shoot with a cannon.\n- NASA, [Flight equations with drag](https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/flight-equations-with-drag/).\n\n**Going further**\n\n- Taylor, J. R. (2005). *Classical Mechanics*, section 2.4. University Science Books.\n- Giordano, N. J., & Nakanishi, H. (2006). *Computational Physics* (2nd ed.), chapter 2. Pearson."
   }
  ],
  "questions": [
   {
    "question": "Why is the speed never zero?",
    "answer": "At the top the ball stops rising, but it still moves forward. Only a ball that goes straight up stands still for a moment."
   },
   {
    "question": "Does a heavy ball fly further?",
    "answer": "Yes, at the same speed and size. Air pushes just as hard, but a heavy ball is harder to slow down. That is why you cannot throw a table tennis ball far."
   },
   {
    "question": "What do real players do?",
    "answer": "They hit at about 25 to 35 degrees. The ball leaves the bat faster at a lower angle, and backspin keeps it up a little longer. This model has no spin."
   }
  ],
  "tour": {
   "title": "Projectile: a throw with and without air: a short tour",
   "steps": [
    {
     "title": "Projectile: a throw with and without air",
     "text": "A ball is launched at 50 m/s and 45°. Without air it flies a symmetric parabola; with air resistance it falls shorter and steeper. The model follows x and y step by step.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Without air the horizontal speed stays constant and the vertical speed falls by g every second, so the path is a parabola with range v₀²·sin(2α)/g (255 m here) and the best angle is 45°.",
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
     "ask": "Why does Height [m] change like this?",
     "object": {
      "type": "chart",
      "variable": "y"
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
     "text": "Try these:\n\n1. Without air, does the ball land at 255 m after 7.2 s, as the formulas say?\n2. With air, compare the throw at 45° with the throw at 35°: which goes further?\n3. Where is the speed lowest, and why is it not zero there?"
    }
   ]
  }
 }
}
