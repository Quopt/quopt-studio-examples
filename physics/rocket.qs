{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "rocket",
 "title": "Rocket: the rocket equation",
 "version": 1,
 "field": "physics",
 "description": "A rocket burns fuel and gets lighter, so the same thrust accelerates it ever faster. The model shows Tsiolkovsky's rocket equation and why rockets have stages. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "velocity"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Tsiolkovsky, K. E. (1903). Exploration of outer space by means of reaction devices. Nauchnoye Obozreniye, 5",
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
      "fuel",
      "stock",
      "start_fuel",
      "",
      "burn",
      "",
      "Mass",
      "kg",
      "Fuel left"
     ],
     [
      "velocity",
      "stock",
      "0",
      "acceleration",
      "",
      "",
      "Motion",
      "m/s",
      "Upward speed"
     ],
     [
      "altitude",
      "stock",
      "0",
      "climb",
      "",
      "",
      "Motion",
      "m",
      "Height above the launch pad"
     ],
     [
      "burn",
      "flow",
      "IF fuel > 0 THEN burn_rate ELSE 0",
      "",
      "",
      "",
      "Mass",
      "kg/s",
      "Fuel burned per second, until the tank is empty"
     ],
     [
      "mass",
      "aux",
      "dry_mass + fuel",
      "",
      "",
      "",
      "Mass",
      "kg",
      "Rocket and the fuel still on board"
     ],
     [
      "thrust",
      "aux",
      "exhaust_speed * burn",
      "",
      "",
      "",
      "Motion",
      "N",
      "Thrust: exhaust speed times fuel burned per second"
     ],
     [
      "acceleration",
      "flow",
      "IF altitude >= 0 THEN thrust / mass - g ELSE 0",
      "",
      "",
      "",
      "Motion",
      "m/s²",
      "Thrust per kg minus gravity"
     ],
     [
      "climb",
      "flow",
      "velocity",
      "",
      "",
      "",
      "Motion",
      "m/s",
      "Altitude changes by the velocity"
     ],
     [
      "ideal_delta_v",
      "aux",
      "exhaust_speed * LN((dry_mass + start_fuel) / dry_mass)",
      "",
      "",
      "",
      "Motion",
      "m/s",
      "Tsiolkovsky: speed gained without gravity"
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
      "dry_mass",
      1000,
      "Rocket without fuel (kg)"
     ],
     [
      "start_fuel",
      9000,
      "Fuel at launch (kg)"
     ],
     [
      "burn_rate",
      90,
      "Fuel burned per second (kg/s)"
     ],
     [
      "exhaust_speed",
      2500,
      "Speed of the exhaust gas (m/s)"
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
  "double_fuel": {
   "of": "constants",
   "title": "Twice the fuel",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "start_fuel"
     },
     "column": "value",
     "value": 18000,
     "was": 9000
    },
    {
     "match": {
      "name": "burn_rate"
     },
     "column": "value",
     "value": 180,
     "was": 90
    }
   ]
  },
  "slow_burn": {
   "of": "constants",
   "title": "Half the burn rate",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "burn_rate"
     },
     "column": "value",
     "value": 45,
     "was": 90
    }
   ]
  }
 },
 "scenarios": {
  "double_fuel": {
   "title": "Twice the fuel",
   "variants": [
    "double_fuel"
   ]
  },
  "slow_burn": {
   "title": "Half the burn rate",
   "variants": [
    "slow_burn"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "rocket",
  "title": "Rocket: the rocket equation",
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
     "stop": 200,
     "dt": 0.05,
     "save_every": 20
    }
   },
   {
    "id": "km",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Height in kilometres",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "name": "altitude_km",
     "expr": "altitude / 1000"
    }
   },
   {
    "id": "tonnes",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Mass in tonnes",
    "inputs": {
     "data": "km.data"
    },
    "params": {
     "name": "mass_t",
     "expr": "mass / 1000"
    }
   },
   {
    "id": "fast",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The highest speed",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "velocity",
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
    "title": "Speed, height and mass of the rocket",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "velocity",
      "altitude",
      "mass",
      "ideal_delta_v"
     ]
    }
   },
   {
    "id": "c_v",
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
      "velocity"
     ],
     "type": "line",
     "names": [
      {
       "column": "velocity",
       "name": "Speed, m/s"
      }
     ],
     "colours": [
      {
       "name": "velocity",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Speed, metres a second, per second"
    }
   },
   {
    "id": "c_h",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Height, km",
    "inputs": {
     "data": "tonnes.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "altitude_km"
     ],
     "type": "line",
     "names": [
      {
       "column": "altitude_km",
       "name": "Height, km"
      }
     ],
     "colours": [
      {
       "name": "altitude_km",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Height, kilometres"
    }
   },
   {
    "id": "c_mass",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Mass, tonnes",
    "inputs": {
     "data": "tonnes.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "mass_t"
     ],
     "type": "area",
     "names": [
      {
       "column": "mass_t",
       "name": "Mass, tonnes"
      }
     ],
     "colours": [
      {
       "name": "mass_t",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Mass of the rocket, tonnes"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Thrust is the exhaust speed times the mass of fuel burned per second: F = u·ṁ. With gravity: dv/dt = u·ṁ/m − g, while the mass m falls by ṁ every second.\n\nWithout gravity this integrates to Tsiolkovsky's equation Δv = u·ln(m₀/m₁): the speed gained depends on the logarithm of the mass ratio. Doubling the fuel does not double the speed, which is why rockets drop empty tanks (stages). Gravity costs g·t of speed during the burn, so a fast burn wastes less.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.\n\nReferences: Tsiolkovsky, K. E. (1903). Exploration of outer space by means of reaction devices. Nauchnoye Obozreniye, 5; Sutton, G. P., & Biblarz, O. (2016). Rocket Propulsion Elements (9th ed.), ch. 4. Wiley; Taylor, J. R. (2005). Classical Mechanics, ch. 3.2 (rockets). University Science Books\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Thrust is the exhaust speed times the mass of fuel burned per second: F = u·ṁ. With gravity: dv/dt = u·ṁ/m − g, while the mass m falls by ṁ every second.\n\nWithout gravity this integrates to Tsiolkovsky's equation Δv = u·ln(m₀/m₁): the speed gained depends on the logarithm of the mass ratio. Doubling the fuel does not double the speed, which is why rockets drop empty tanks (stages). Gravity costs g·t of speed during the burn, so a fast burn wastes less.\n\nThe app integrates with Euler's method: every step of dt it computes the flows and moves the stocks. A smaller dt is more accurate and slower; halve dt and compare to see whether the result has settled.",
  "references": [
   "Tsiolkovsky, K. E. (1903). Exploration of outer space by means of reaction devices. Nauchnoye Obozreniye, 5",
   "Sutton, G. P., & Biblarz, O. (2016). Rocket Propulsion Elements (9th ed.), ch. 4. Wiley",
   "Taylor, J. R. (2005). Classical Mechanics, ch. 3.2 (rockets). University Science Books"
  ],
  "exercises": [
   "Compare the speed at burn-out with the ideal Δv. How much did gravity cost?",
   "With twice the fuel, is the final speed twice as high? Explain with the logarithm.",
   "Why does the slow burn reach a lower speed with the same fuel?"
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
    "id": "start_fuel",
    "label": "Fuel",
    "cell": {
     "data": "constants",
     "row": {
      "name": "start_fuel"
     },
     "column": "value"
    },
    "min": 1000,
    "max": 18000,
    "step": 500,
    "unit": "kg",
    "note": "The rocket itself weighs 1,000 kg."
   },
   {
    "id": "exhaust_speed",
    "label": "Speed of the gas",
    "cell": {
     "data": "constants",
     "row": {
      "name": "exhaust_speed"
     },
     "column": "value"
    },
    "min": 2400,
    "max": 4500,
    "step": 100,
    "unit": "m/s",
    "note": "Solid fuel about 2,500, hydrogen with oxygen about 4,400."
   },
   {
    "id": "burn_rate",
    "label": "Fuel burned a second",
    "cell": {
     "data": "constants",
     "row": {
      "name": "burn_rate"
     },
     "column": "value"
    },
    "min": 90,
    "max": 300,
    "step": 10,
    "unit": "kg/s",
    "note": "Fast burning means a strong push for a short time."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why a rocket is mostly fuel\n\n*This example was made with AI. It is for educational purposes only.*\n\nThis rocket weighs ten tonnes, and nine of those are fuel. It burns for a hundred seconds and then goes at {{sim.data.velocity | time = 100 | decimals 0 | thousands}} metres a second. To reach an orbit around the Earth you need almost 8,000. More fuel then? That helps less than you would think.\n\n**What you learn here:** how a rocket pushes itself off, what the rocket equation says, and why rockets have stages."
   },
   {
    "type": "chart",
    "step": "c_v"
   },
   {
    "type": "chart",
    "step": "c_mass"
   },
   {
    "type": "text",
    "text": "The engine pushes just as hard all the time. Still the line bends upwards: the rocket gets lighter, so the same push gives more and more speed. When the tank is empty, gravity slows it down."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nA rocket throws gas out at the back and is pushed forward by that. It needs no air to push against.\n\n- **Push** = speed of the gas × kilos burned a second\n- **Speed gained a second** = push ÷ mass − gravity\n\nWithout gravity you can add this up in one formula, the **rocket equation** of Tsiolkovsky:\n\n**speed gained = speed of the gas × ln(mass with fuel ÷ mass without fuel)**\n\nHere that gives {{sim.data.ideal_delta_v | time = last | decimals 0 | thousands}} m/s. The rocket reaches less, because gravity pulls it back during the whole burn."
   },
   {
    "type": "text",
    "text": "## Build a better rocket\n\nPredict first, then move the sliders.\n\n1. Double the fuel to 18,000 kg. Does the speed double?\n2. Same fuel, but burn it twice as fast. Where does the extra speed come from?\n3. Which helps more: twice the fuel, or gas that goes half as fast again?"
   },
   {
    "type": "sliders",
    "text": "**Highest speed:** {{fast.velocity | decimals 0 | thousands}} m/s, with your choices **{{fast.velocity | choices | decimals 0 | thousands}} m/s**\n\n**Without gravity it would be:** {{sim.data.ideal_delta_v | time = last | decimals 0 | thousands}} m/s, with your choices **{{sim.data.ideal_delta_v | time = last | choices | decimals 0 | thousands}} m/s**\n\n**Height after 200 seconds:** {{km.altitude_km | time = 200 | decimals 0 | thousands}} km, with your choices **{{km.altitude_km | time = 200 | choices | decimals 0 | thousands}} km**"
   },
   {
    "type": "chart",
    "step": "c_v"
   },
   {
    "type": "chart",
    "step": "c_h"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nTwice the fuel gives far from twice the speed: most of the extra fuel is spent on lifting the extra fuel. Faster gas helps in full. And a fast burn wastes less on gravity."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 2500 × ln(10,000 ÷ 1,000). *(5,756 m/s.)*\n2. **By hand:** the same rocket in two stages. Stage one goes from 10,000 to 3,000 kg, then you drop 500 kg, and stage two goes from 2,500 to 500 kg. How much speed in total? *(3,010 + 4,024 = 7,034 m/s.)*\n3. **Do it:** blow up a balloon, tape a straw to it and let it go along a string."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThere is no air resistance, gravity is the same at every height, and the rocket flies straight up. A real rocket soon leans over, because an orbit asks for speed sideways."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Tsiolkovsky, K. E. (1903). Exploration of outer space by means of reaction devices. *Nauchnoye Obozreniye*, 5.\n\n**The theory**\n\n- NASA, [Ideal rocket equation](https://www1.grc.nasa.gov/beginners-guide-to-aeronautics/ideal-rocket-equation/). The formula step by step.\n\n**Going further**\n\n- Taylor, J. R. (2005). *Classical Mechanics*, section 3.2. University Science Books.\n- Sutton, G. P., & Biblarz, O. (2016). *Rocket Propulsion Elements* (9th ed.), chapter 4. Wiley."
   }
  ],
  "questions": [
   {
    "question": "Why do rockets have stages?",
    "answer": "An empty tank is dead weight. If you drop it, the engine has less to push. The mass ratio starts afresh with each stage, and the speeds add up."
   },
   {
    "question": "Does a rocket push against the ground?",
    "answer": "No. It pushes against its own gas. Stand on a skateboard and throw a heavy ball: you roll backwards, and you would do so on the Moon too."
   },
   {
    "question": "Why is it hard to leave the Earth?",
    "answer": "You need nearly 8 kilometres a second for an orbit, and with losses more than 9. With gas of 3 to 4 kilometres a second, about 90% of the rocket has to be fuel. Little is left for the rocket itself and the load."
   }
  ],
  "tour": {
   "title": "Rocket: the rocket equation: a short tour",
   "steps": [
    {
     "title": "Rocket: the rocket equation",
     "text": "A rocket burns fuel and gets lighter, so the same thrust accelerates it ever faster. The model shows Tsiolkovsky's rocket equation and why rockets have stages.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Thrust is the exhaust speed times the mass of fuel burned per second: F = u·ṁ. With gravity: dv/dt = u·ṁ/m − g, while the mass m falls by ṁ every second.",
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
     "ask": "Why does Upward speed [m/s] change like this?",
     "object": {
      "type": "chart",
      "variable": "velocity"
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
     "text": "Try these:\n\n1. Compare the speed at burn-out with the ideal Δv. How much did gravity cost?\n2. With twice the fuel, is the final speed twice as high? Explain with the logarithm.\n3. Why does the slow burn reach a lower speed with the same fuel?"
    }
   ]
  }
 }
}
