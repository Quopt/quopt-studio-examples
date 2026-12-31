{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "spring-damper",
 "title": "Mass on a spring: oscillation and damping",
 "version": 1,
 "field": "physics",
 "description": "A mass on a spring bounces up and down, and a damper makes the swing die out. The model shows harmonic motion, the role of damping and how Euler's method can add energy that should not be there. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "position"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Hooke, R. (1678). Lectures de Potentia Restitutiva, or of Spring. London",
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
      "position",
      "stock",
      "start_position",
      "move",
      "",
      "",
      "Motion",
      "m",
      "Position of the mass (0 = rest)"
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
      "Velocity of the mass"
     ],
     [
      "move",
      "flow",
      "velocity",
      "",
      "",
      "",
      "Motion",
      "m/s",
      "The position moves by the velocity"
     ],
     [
      "acceleration",
      "flow",
      "(- k * position - c * velocity) / mass",
      "",
      "",
      "",
      "Motion",
      "m/s²",
      "Spring and damper force per kg"
     ],
     [
      "energy",
      "aux",
      "0.5 * mass * velocity ^ 2 + 0.5 * k * position ^ 2",
      "",
      "",
      "",
      "Energy",
      "J",
      "Kinetic plus spring energy"
     ],
     [
      "critical_damping",
      "aux",
      "2 * SQRT(k * mass)",
      "",
      "",
      "",
      "Energy",
      "N·s/m",
      "Damping that returns fastest without overshoot"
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
      "mass",
      1,
      "Mass (kg)"
     ],
     [
      "k",
      4,
      "Spring constant (N/m): period 2π/√(k/m) = 3.14 s"
     ],
     [
      "c",
      0.4,
      "Damping (N·s/m)"
     ],
     [
      "start_position",
      0.5,
      "Pulled down at the start (m)"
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
  "undamped": {
   "of": "constants",
   "title": "No damping",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "c"
     },
     "column": "value",
     "value": 0,
     "was": 0.4
    }
   ]
  },
  "critical": {
   "of": "constants",
   "title": "Critical damping",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "c"
     },
     "column": "value",
     "value": 4,
     "was": 0.4
    }
   ]
  },
  "heavy": {
   "of": "constants",
   "title": "Over-damped",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "c"
     },
     "column": "value",
     "value": 10,
     "was": 0.4
    }
   ]
  }
 },
 "scenarios": {
  "undamped": {
   "title": "No damping",
   "variants": [
    "undamped"
   ]
  },
  "critical": {
   "title": "Critical damping",
   "variants": [
    "critical"
   ]
  },
  "heavy": {
   "title": "Over-damped",
   "variants": [
    "heavy"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "spring-damper",
  "title": "Mass on a spring: oscillation and damping",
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
     "dt": 0.005,
     "save_every": 20
    }
   },
   {
    "id": "c_energy",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Energy, joule",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "energy"
     ],
     "type": "area",
     "names": [
      {
       "column": "energy",
       "name": "Energy, joule"
      }
     ],
     "colours": [
      {
       "name": "energy",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Energy in the swing, joule"
    }
   },
   {
    "id": "c_pos",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Position, m",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "position"
     ],
     "type": "line",
     "names": [
      {
       "column": "position",
       "name": "Position, m"
      }
     ],
     "colours": [
      {
       "name": "position",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Position of the weight, metres (0 is rest), per second"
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
    "title": "Position, velocity and energy",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "position",
      "velocity",
      "energy"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Hooke's law gives a spring force −k·x; a damper gives −c·v. Newton: m·dv/dt = −k·x − c·v, dx/dt = v. Without damping the mass oscillates with angular frequency ω = √(k/m), period T = 2π/ω.\n\nDamping sets the character: under-damped (c < 2√(k·m)) swings that shrink, critically damped (c = 2√(k·m)) the fastest return without overshoot, over-damped a slow creep back. Two stocks that feed each other with a minus sign make an oscillator; the same structure appears in inventories, predator and prey and business cycles.\n\nEuler's method adds a little energy every step to an undamped oscillator, so without damping the swing slowly grows. Watch the energy line; a smaller dt makes the drift smaller.\n\nReferences: Hooke, R. (1678). Lectures de Potentia Restitutiva, or of Spring. London; Taylor, J. R. (2005). Classical Mechanics, ch. 5 (oscillations). University Science Books; Sterman, J. D. (2000). Business Dynamics, ch. 4.3 (oscillation from two stocks). McGraw-Hill\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Hooke's law gives a spring force −k·x; a damper gives −c·v. Newton: m·dv/dt = −k·x − c·v, dx/dt = v. Without damping the mass oscillates with angular frequency ω = √(k/m), period T = 2π/ω.\n\nDamping sets the character: under-damped (c < 2√(k·m)) swings that shrink, critically damped (c = 2√(k·m)) the fastest return without overshoot, over-damped a slow creep back. Two stocks that feed each other with a minus sign make an oscillator; the same structure appears in inventories, predator and prey and business cycles.\n\nEuler's method adds a little energy every step to an undamped oscillator, so without damping the swing slowly grows. Watch the energy line; a smaller dt makes the drift smaller.",
  "references": [
   "Hooke, R. (1678). Lectures de Potentia Restitutiva, or of Spring. London",
   "Taylor, J. R. (2005). Classical Mechanics, ch. 5 (oscillations). University Science Books",
   "Sterman, J. D. (2000). Business Dynamics, ch. 4.3 (oscillation from two stocks). McGraw-Hill"
  ],
  "exercises": [
   "Measure the period between two peaks and compare with 2π·√(m/k).",
   "In the scenario without damping the energy should stay constant. Does it? What happens when you halve dt?",
   "Which scenario returns to rest fastest?"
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
    "label": "Damping (c)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "c"
     },
     "column": "value"
    },
    "min": 0,
    "max": 10,
    "step": 0.1,
    "unit": "",
    "note": "0 is no damping. In thick syrup it is high.",
    "min_text": "none",
    "max_text": "syrup"
   },
   {
    "id": "k",
    "label": "Stiffness of the spring (k)",
    "cell": {
     "data": "constants",
     "row": {
      "name": "k"
     },
     "column": "value"
    },
    "min": 1,
    "max": 16,
    "step": 0.5,
    "unit": "N/m",
    "note": "A stiff spring pulls harder at the same distance."
   },
   {
    "id": "mass",
    "label": "Mass",
    "cell": {
     "data": "constants",
     "row": {
      "name": "mass"
     },
     "column": "value"
    },
    "min": 0.25,
    "max": 4,
    "step": 0.25,
    "unit": "kg",
    "note": "The weight on the spring."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Bounce, and come to rest\n\n*This example was made with AI. It is for educational purposes only.*\n\nYou pull a weight on a spring half a metre down and let go. It swings up, down and up again. After ten seconds the swing is much smaller, and after twenty seconds hardly anything is left. The same happens in the wheels of a car, a building in the wind and a door with a closer.\n\n**What you learn here:** where a swing comes from, what damping does, and which damping is best."
   },
   {
    "type": "chart",
    "step": "c_pos"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nTwo forces work on the weight.\n\n- **The spring** pulls it back to the middle: force = −k × position. Further away means harder.\n- **The damper** works against the movement: force = −c × speed. Faster means harder.\n\nIn the middle the spring does not pull, but there the weight has its highest speed. So it shoots past, and the spring pulls it back from the other side. That is where the swing comes from.\n\nWithout damping one full swing takes 2π × √(mass ÷ k), here 3.14 seconds. The computer takes small steps in time. In each step it works out the changes and adds them up. This is called **Euler's method**. "
   },
   {
    "type": "text",
    "text": "## Tune the shock absorber\n\nPredict first, then move the sliders.\n\n1. Look for the damping at which the weight comes to rest fastest, without swinging past the middle.\n2. Give more damping than that. Does it get even faster?\n3. Make the mass four times as large. What happens to the time of one swing?"
   },
   {
    "type": "sliders",
    "text": "**Position after 5 seconds:** {{sim.data.position | time = 5 | decimals 3 | thousands}} m, with your choices **{{sim.data.position | time = 5 | choices | decimals 3 | thousands}} m**\n\n**The damping that is just enough:** {{sim.data.critical_damping | time = last | decimals 1 | thousands}}, with your choices **{{sim.data.critical_damping | time = last | choices | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_pos"
   },
   {
    "type": "chart",
    "step": "c_energy"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThere is a best damping: 2 × √(k × mass), here 4. Below it the weight swings past, above it the weight creeps back slowly. That best value is called **critical damping**. The shock absorbers of a car sit below it, because that is more comfortable."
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
    "text": "## Work it out yourself\n\n1. **By hand:** the time of a swing for a mass of 1 kg and k = 4. *(2π × √(1 ÷ 4) = 3.14 seconds.)* Check it in the chart.\n2. **Do it:** hang a weight on an elastic band and time ten swings. Then hang on four times the weight.\n3. **Think:** what plays the part of the spring in a water bed? And of the damper?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe spring stays perfect, however far you pull it. A real spring gets stiffer or stays stretched, and there is always some friction."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Hooke, R. (1678). *Lectures de Potentia Restitutiva, or of Spring*. London.\n\n**The theory**\n\n- PhET, [Masses and springs: basics](https://phet.colorado.edu/en/simulations/masses-and-springs-basics). A free simulation to play with.\n- Feynman and others (1963). [The harmonic oscillator](https://www.feynmanlectures.caltech.edu/I_21.html). *The Feynman Lectures on Physics*, vol. I, chapter 21. Free to read.\n\n**Going further**\n\n- Taylor, J. R. (2005). *Classical Mechanics*, chapter 5. University Science Books.\n- Sterman, J. D. (2000). *Business Dynamics*, section 4.3. McGraw-Hill. The same swing in stocks and staff."
   }
  ],
  "questions": [
   {
    "question": "Where does the energy go?",
    "answer": "The damper turns it into heat. A shock absorber gets warm on a bumpy road."
   },
   {
    "question": "What happens without damping?",
    "answer": "In reality the swing would go on for ever, with the same energy. In this model it even grows very slowly. That is an error of the calculation in steps: each step adds a tiny bit of energy. Smaller steps make the error smaller."
   },
   {
    "question": "What is resonance?",
    "answer": "If you push a swing in its own rhythm, each push adds up. That is why soldiers break step on a bridge, and why tall buildings have a damper at the top."
   }
  ],
  "tour": {
   "title": "Mass on a spring: oscillation and damping: a short tour",
   "steps": [
    {
     "title": "Mass on a spring: oscillation and damping",
     "text": "A mass on a spring bounces up and down, and a damper makes the swing die out. The model shows harmonic motion, the role of damping and how Euler's method can add energy that should not be there.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Hooke's law gives a spring force −k·x; a damper gives −c·v. Newton: m·dv/dt = −k·x − c·v, dx/dt = v. Without damping the mass oscillates with angular frequency ω = √(k/m), period T = 2π/ω.",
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
     "ask": "Why does Position of the mass (0 = rest) [m] change like this?",
     "object": {
      "type": "chart",
      "variable": "position"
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
     "text": "Try these:\n\n1. Measure the period between two peaks and compare with 2π·√(m/k).\n2. In the scenario without damping the energy should stay constant. Does it? What happens when you halve dt?\n3. Which scenario returns to rest fastest?"
    }
   ]
  }
 }
}
