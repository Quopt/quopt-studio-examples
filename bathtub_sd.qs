{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "bathtub-sd",
 "title": "Bathtub: when is it full?",
 "version": 1,
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model (ADR-0024).",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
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
      "water",
      "stock",
      "0",
      "tap",
      "drain",
      "",
      "Bath",
      "litre",
      "Water in the bath"
     ],
     [
      "tap",
      "flow",
      "tap_flow",
      "",
      "",
      "",
      "Bath",
      "litre/minute",
      "Water from the tap"
     ],
     [
      "drain",
      "flow",
      "drain_rate * water",
      "",
      "",
      "",
      "Bath",
      "litre/minute",
      "Water down the drain: more pressure when the bath is fuller"
     ],
     [
      "room_left",
      "aux",
      "capacity - water",
      "",
      "",
      "",
      "Bath",
      "litre",
      "How much still fits before the bath overflows"
     ]
    ]
   }
  },
  "constants": {
   "title": "Constants",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "value",
     "doc"
    ],
    "rows": [
     [
      "tap_flow",
      12,
      "Litres per minute from the tap"
     ],
     [
      "drain_rate",
      0.05,
      "Share of the water that drains away per minute"
     ],
     [
      "capacity",
      150,
      "Litres the bath holds"
     ]
    ]
   }
  },
  "tables": {
   "title": "Graphical functions",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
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
  "slow_tap": {
   "of": "constants",
   "title": "Tap half open",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "tap_flow"
     },
     "column": "value",
     "value": 6,
     "was": 12
    }
   ]
  }
 },
 "scenarios": {
  "slow_tap": {
   "title": "tap half open",
   "variants": [
    "slow_tap"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "bathtub",
  "title": "Bathtub: when is it full?",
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
    "id": "goal_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where the water wants to go",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "level",
     "expr": "tap_flow / drain_rate if drain_rate > 0 else 0 / 0"
    }
   },
   {
    "id": "goal",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where the water wants to go",
    "inputs": {
     "data": "goal_1.data"
    },
    "params": {
     "name": "minutes",
     "expr": "log(20) / drain_rate if drain_rate > 0 else 0 / 0"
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
     "stop": 60,
     "dt": 0.0625,
     "save_every": 16
    }
   },
   {
    "id": "with_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the constants",
    "inputs": {
     "left": "sim.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "full_mark",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The bath is full",
    "inputs": {
     "data": "with_k.data"
    },
    "params": {
     "name": "at",
     "expr": "time if water >= capacity else 0 / 0"
    }
   },
   {
    "id": "full",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The bath is full: the first moment",
    "inputs": {
     "data": "full_mark.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "at",
       "name": "at"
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
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "water",
      "room_left"
     ],
     "title": "Water in the bath"
    }
   },
   {
    "id": "c_flows",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "In and out",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "tap",
      "drain"
     ],
     "type": "lines",
     "names": [
      {
       "column": "tap",
       "name": "In: tap"
      },
      {
       "column": "drain",
       "name": "Out: drain"
      }
     ],
     "colours": [
      {
       "name": "tap",
       "colour": "blue"
      },
      {
       "name": "drain",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Water in and out, litres a minute"
    }
   },
   {
    "id": "c_water",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Water in the bath, litres",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "water"
     ],
     "type": "line",
     "names": [
      {
       "column": "water",
       "name": "Water in the bath, litres"
      }
     ],
     "colours": [
      {
       "name": "water",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Water in the bath, litres, by the number of minutes"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The first stock and flow (STEP_CATALOGUE §9.1). Water runs in from the tap at a fixed rate and out through the drain faster as the bath fills, so the level rises towards tap / drain_rate. Written for Quopt Studio; numbers are illustrative."
 },
 "description": "The first stock and flow. Water runs in from the tap at a fixed rate, and out through the drain faster as the bath fills. When is it full, and does it always overflow? This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "tap_flow",
    "label": "Water from the tap",
    "cell": {
     "data": "constants",
     "row": {
      "name": "tap_flow"
     },
     "column": "value"
    },
    "min": 0,
    "max": 25,
    "step": 0.5,
    "unit": "litres a minute",
    "note": "Start value 12."
   },
   {
    "id": "drain_rate",
    "label": "Share that drains away per minute",
    "cell": {
     "data": "constants",
     "row": {
      "name": "drain_rate"
     },
     "column": "value"
    },
    "min": 0.01,
    "max": 0.2,
    "step": 0.005,
    "unit": "",
    "note": "Start value 0.05: 5% of the water every minute."
   },
   {
    "id": "capacity",
    "label": "Size of the bath",
    "cell": {
     "data": "constants",
     "row": {
      "name": "capacity"
     },
     "column": "value"
    },
    "min": 80,
    "max": 300,
    "step": 10,
    "unit": "litres",
    "note": "Start value 150."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# When does the bath overflow?\n\n*This example was made with AI. It is for educational purposes only.*\n\nYou turn on the tap, but the plug leaks. Every minute {{k_row.tap_flow | decimals 0 | thousands}} litres run in, and part of the water runs away again. After {{full.at | decimals 0 | thousands}} minutes the bath of {{k_row.capacity | decimals 0 | thousands}} litres overflows. With half as much water from the tap it never does. Why not?\n\n**What you learn here:** the difference between a stock and a flow, and why something can come to rest while everything keeps flowing."
   },
   {
    "type": "chart",
    "step": "c_water"
   },
   {
    "type": "text",
    "text": "At first the water rises fast, and then more and more slowly. As if it is getting tired. But the tap runs just as hard all the time."
   },
   {
    "type": "chart",
    "step": "c_flows"
   },
   {
    "type": "text",
    "text": "This is why. The fuller the bath, the harder the water presses on the drain, and the more runs away. The rise is the difference between the two lines."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThere are two kinds of things in this model.\n\n- A **stock** is what is there now: the water in the bath, in litres. You can take a photograph of it.\n- A **flow** is what comes in or goes out per minute. You cannot photograph that; you need a film.\n\n**new water = old water + (in − out) × time**\n\nOut is {{k_row.drain_rate | percent | decimals 0 | thousands}} of the water per minute. So the bath looks for a level at which out equals in: 12 ÷ 0.05 = {{goal.level | decimals 0 | thousands}} litres. That is called **equilibrium**. It lies above the edge, and so it overflows. The computer takes small steps in time. In each step it works out the changes and adds them up. This is called **Euler's method**. "
   },
   {
    "type": "text",
    "text": "## Turn the tap\n\nPredict first, then move the sliders.\n\n1. Set the tap to 6. Where does the water stop?\n2. At which tap does the bath just not overflow? First work it out: edge × share that drains away.\n3. Make the leak twice as large and the tap also twice as large. Does the level change? What does change?"
   },
   {
    "type": "sliders",
    "text": "**The water moves towards:** {{goal.level | decimals 0 | thousands}} litres, with your choices **{{goal.level | choices | decimals 0 | thousands}} litres**\n\n**In the bath after an hour:** {{sim.data.water | time = last | decimals 0 | thousands}} litres, with your choices **{{sim.data.water | time = last | choices | decimals 0 | thousands}} litres**\n\n**Edge of the bath:** {{k_row.capacity | decimals 0 | thousands}} litres, with your choices **{{k_row.capacity | choices | decimals 0 | thousands}} litres**"
   },
   {
    "type": "chart",
    "step": "c_water"
   },
   {
    "type": "chart",
    "step": "c_flows"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nAt rest does not mean that nothing happens. Just as much comes in as goes out. The level depends on **both** flows, and the drain decides how fast it gets there. If you want less water in the bath, you can turn down the tap or open the drain further."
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
    "text": "## Work it out yourself\n\n1. **By hand:** in 10 litres a minute, out 4. How much is in the bath after 15 minutes, if it was empty? *(90 litres.)*\n2. **By hand:** tap 8, leak 10% per minute. Where does the water come to rest? *(80 litres.)*\n3. **Do it:** make a hole in the bottom of a plastic bottle, hold it under the tap and draw the level every ten seconds."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nIn a real bath the water runs out with the square root of the height, not in proportion. Then the shape changes a little, but not the story."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Meadows, D. H. (2008). *Thinking in Systems: A Primer*, chapter 1. Chelsea Green.\n\n**The theory**\n\n- The Systems Thinker, [A weighty take on stocks and flows](https://thesystemsthinker.com/a-weighty-take-on-stocks-and-flows/). The same idea with body weight.\n\n**Going further**\n\n- Sterman, J. D., & Booth Sweeney, L. (2000). [Bathtub dynamics](https://proceedings.systemdynamics.org/2000/PDFs/sweeney4.pdf). How often highly educated people get this wrong, with the test to do yourself."
   }
  ],
  "questions": [
   {
    "question": "The tap runs slower. Can the water still rise?",
    "answer": "Yes, as long as more comes in than goes out. Many people get this wrong, even students at top universities. A flow that decreases is not the same as a stock that decreases."
   },
   {
    "question": "Where do you meet such baths?",
    "answer": "Money in an account, people in a country, CO₂ in the air, knowledge in your head. For CO₂ this matters a lot: if we emit less, there is still more in the air every year, until emissions are as low as what nature takes up."
   },
   {
    "question": "Does the bath in the model not overflow?",
    "answer": "The model simply counts on above the edge. So you see how far the water would like to go."
   }
  ]
 }
}
