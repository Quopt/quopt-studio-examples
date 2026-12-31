{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "cobweb-market",
 "title": "Cobweb market: price cycles in farming",
 "version": 1,
 "field": "economics",
 "description": "Farmers decide how much to plant on last year's price. A high price brings a big harvest and a low price, which brings a small harvest and a high price again. The model shows the cobweb cycle and when it settles. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "price"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Ezekiel, M. (1938). The cobweb theorem. Quarterly Journal of Economics, 52(2), 255–280",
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
      "expected_price",
      "stock",
      "start_price",
      "learning",
      "",
      "",
      "Expectations",
      "€/tonne",
      "Price farmers expect when they plant"
     ],
     [
      "supply",
      "aux",
      "supply_base + supply_slope * expected_price",
      "",
      "",
      "",
      "Market",
      "tonnes",
      "Harvest planted on the expected price"
     ],
     [
      "price",
      "aux",
      "MAX((demand_base - supply) / demand_slope, 0)",
      "",
      "",
      "",
      "Market",
      "€/tonne",
      "Price at which the harvest sells"
     ],
     [
      "learning",
      "flow",
      "adjustment * (price - expected_price) / DT",
      "",
      "",
      "",
      "Expectations",
      "€/tonne/year",
      "Expectations move towards the last price"
     ],
     [
      "equilibrium_price",
      "aux",
      "(demand_base - supply_base) / (demand_slope + supply_slope)",
      "",
      "",
      "",
      "Theory",
      "€/tonne",
      "Price where supply equals demand"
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
      "demand_base",
      1000,
      "Demand at a price of 0 (tonnes)"
     ],
     [
      "demand_slope",
      4,
      "Less demand per € of price"
     ],
     [
      "supply_base",
      100,
      "Supply at an expected price of 0 (tonnes)"
     ],
     [
      "supply_slope",
      3,
      "More supply per € of expected price"
     ],
     [
      "start_price",
      100,
      "Expected price in the first year (€/tonne)"
     ],
     [
      "adjustment",
      1,
      "1 = naive: expect last year's price; smaller = adaptive"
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
   "title": "Supply reacts strongly (b > d)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "supply_slope"
     },
     "column": "value",
     "value": 4.5,
     "was": 3
    }
   ]
  },
  "adaptive": {
   "of": "constants",
   "title": "Adaptive expectations",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "adjustment"
     },
     "column": "value",
     "value": 0.5,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "explosive": {
   "title": "Supply reacts strongly (b > d)",
   "variants": [
    "explosive"
   ]
  },
  "adaptive": {
   "title": "Adaptive expectations",
   "variants": [
    "adaptive"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "cobweb-market",
  "title": "Cobweb market: price cycles in farming",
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
    "id": "ratio_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Supply against demand",
    "inputs": {
     "data": "k_row.data"
    },
    "params": {
     "name": "r",
     "expr": "supply_slope / demand_slope"
    }
   },
   {
    "id": "ratio",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Supply against demand",
    "inputs": {
     "data": "ratio_1.data"
    },
    "params": {
     "name": "calm",
     "expr": "(demand_base - supply_base) / (demand_slope + supply_slope)"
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
     "stop": 30,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "k2",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the constants",
    "inputs": {
     "left": "sim.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "gap",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Distance to the calm price",
    "inputs": {
     "data": "k2.data"
    },
    "params": {
     "name": "gap",
     "expr": "abs(price - equilibrium_price)"
    }
   },
   {
    "id": "tail",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The last ten years",
    "inputs": {
     "data": "gap.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": ">=",
       "value": 21
      },
      {
       "column": "time",
       "op": "<=",
       "value": 30
      }
     ]
    }
   },
   {
    "id": "late",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest price in the last ten years",
    "inputs": {
     "data": "tail.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "price",
       "name": "top"
      },
      {
       "fn": "min",
       "column": "price",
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
    "title": "Price and harvest year by year",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "price",
      "supply",
      "equilibrium_price"
     ]
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Expected and real price",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "expected_price",
      "price"
     ],
     "type": "lines",
     "names": [
      {
       "column": "expected_price",
       "name": "What farmers expect"
      },
      {
       "column": "price",
       "name": "What they get"
      }
     ],
     "colours": [
      {
       "name": "expected_price",
       "colour": "blue"
      },
      {
       "name": "price",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Price, € a tonne, per year"
    }
   },
   {
    "id": "c_s",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Harvest, tonnes",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "supply"
     ],
     "type": "line",
     "names": [
      {
       "column": "supply",
       "name": "Harvest, tonnes"
      }
     ],
     "colours": [
      {
       "name": "supply",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Harvest, tonnes, per year"
    }
   },
   {
    "id": "c_p",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Price, € a tonne",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "price"
     ],
     "type": "line",
     "names": [
      {
       "column": "price",
       "name": "Price, € a tonne"
      }
     ],
     "colours": [
      {
       "name": "price",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Price, € a tonne, per year"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "In the cobweb model (Kaldor 1934, Ezekiel 1938) supply this year depends on the price expected at planting: S = a + b·p_expected. The price then clears the market: D = c − d·p. With naive expectations (expected price = last year's price) the price jumps above and below the equilibrium every year.\n\nThe cycle dampens when supply reacts less than demand (b < d) and explodes when it reacts more. Adaptive expectations, which move only part of the way towards the last price, calm the cycle: a first lesson in how expectations shape markets. The model runs in whole years (dt = 1).\n\nReferences: Ezekiel, M. (1938). The cobweb theorem. Quarterly Journal of Economics, 52(2), 255–280; Kaldor, N. (1934). A classificatory note on the determinateness of equilibrium. Review of Economic Studies, 1(2), 122–136; Hommes, C. (2013). Behavioral Rationality and Heterogeneous Expectations in Complex Economic Systems, ch. 2. Cambridge University Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "In the cobweb model (Kaldor 1934, Ezekiel 1938) supply this year depends on the price expected at planting: S = a + b·p_expected. The price then clears the market: D = c − d·p. With naive expectations (expected price = last year's price) the price jumps above and below the equilibrium every year.\n\nThe cycle dampens when supply reacts less than demand (b < d) and explodes when it reacts more. Adaptive expectations, which move only part of the way towards the last price, calm the cycle: a first lesson in how expectations shape markets. The model runs in whole years (dt = 1).",
  "references": [
   "Ezekiel, M. (1938). The cobweb theorem. Quarterly Journal of Economics, 52(2), 255–280",
   "Kaldor, N. (1934). A classificatory note on the determinateness of equilibrium. Review of Economic Studies, 1(2), 122–136",
   "Hommes, C. (2013). Behavioral Rationality and Heterogeneous Expectations in Complex Economic Systems, ch. 2. Cambridge University Press"
  ],
  "exercises": [
   "Does the price settle at the equilibrium price? How fast?",
   "When supply reacts more strongly than demand, what happens to the cycle?",
   "Do adaptive expectations stop the explosive cycle? Combine both scenarios on the Scenarios page."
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
    "id": "supply_slope",
    "label": "Tonnes extra that farmers sow per euro",
    "cell": {
     "data": "constants",
     "row": {
      "name": "supply_slope"
     },
     "column": "value"
    },
    "min": 1,
    "max": 4.8,
    "step": 0.2,
    "unit": "",
    "note": "Start value 3."
   },
   {
    "id": "demand_slope",
    "label": "Tonnes extra that buyers take per euro less",
    "cell": {
     "data": "constants",
     "row": {
      "name": "demand_slope"
     },
     "column": "value"
    },
    "min": 2,
    "max": 8,
    "step": 0.2,
    "unit": "",
    "note": "Start value 4."
   },
   {
    "id": "adjustment",
    "label": "How much farmers trust last year's price",
    "cell": {
     "data": "constants",
     "row": {
      "name": "adjustment"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 1,
    "step": 0.1,
    "unit": "",
    "note": "1: they expect last year's price. 0.3: they mostly keep to what they thought.",
    "min_text": "cautious",
    "max_text": "follow the last price"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why farmers always seem to be too late\n\n*This example was made with AI. It is for educational purposes only.*\n\nPigs are expensive this year. So all farmers keep more pigs. A year later there are far too many, and the price collapses. So everyone stops, and the year after they are expensive again. In the 1920s economists found exactly this up and down in the price of pork. Nobody did anything stupid, and still it goes wrong. Why?\n\n**What you learn here:** how prices can swing because everyone looks back at the same moment, and what calms a market down."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "The farmers expect last year's price. They are wrong every year, and always to the other side. Here the mistakes get smaller, and in the end the price settles at {{ratio.calm | decimals 0 | thousands}} euros."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThree steps, every year:\n\n1. **Expect.** Farmers think that the price will be the same as last year.\n2. **Sow.** The higher the expected price, the more they sow: {{k_row.supply_slope | decimals 0 | thousands}} tonnes extra for every euro.\n3. **Sell.** The harvest has to go. Every euro less brings buyers for {{k_row.demand_slope | decimals 0 | thousands}} tonnes more. A large harvest therefore sells only at a low price.\n\nWhether it calms down depends on who reacts more strongly. If the **buyers** do, a small change in price is enough to sell the harvest, and the swings die out. If the **farmers** do, every mistake is made larger."
   },
   {
    "type": "text",
    "text": "## Change the market\n\nPredict first, then move the sliders.\n\n1. Set the farmers to 4, as strong as the buyers. What do the swings do now?\n2. Set them to 4.4. How does this end?\n3. Leave it at 4.4 and make the farmers more cautious: 0.5. What happens? Why does it help to learn slowly here?"
   },
   {
    "type": "sliders",
    "text": "**Price at which the market is calm:** {{ratio.calm | decimals 0 | thousands}} euros, with your choices **{{ratio.calm | choices | decimals 0 | thousands}} euros**\n\n**Farmers' reaction ÷ buyers' reaction:** {{ratio.r | decimals 2 | thousands}}, with your choices **{{ratio.r | choices | decimals 2 | thousands}}**\n\n**Price in the last ten years, from:** {{late.low | decimals 0 | thousands}} euros, with your choices **{{late.low | choices | decimals 0 | thousands}} euros**\n\n**To:** {{late.top | decimals 0 | thousands}} euros, with your choices **{{late.top | choices | decimals 0 | thousands}} euros**"
   },
   {
    "type": "chart",
    "step": "c_p"
   },
   {
    "type": "chart",
    "step": "c_s"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nBelow 1 the swings die out, at 1 they go on for ever, above 1 they grow until something breaks. If you give the last price less weight, you also react less to chance. That calms the whole market down, and in the end every farmer earns more regular money."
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
    "text": "## Work it out yourself\n\n1. **By hand:** farmers expect 100. How much do they harvest, and what will the price be? *(100 + 3 × 100 = 400 tonnes. (1,000 − 400) ÷ 4 = 150 euros.)*\n2. **By hand:** do the next two years as well. *(550 tonnes and 112.50; 437.5 tonnes and 140.63.)*\n3. **Draw it:** plot harvest against price, and draw lines from step to step. Now you see why it is called a cobweb."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo weather, no stocks, no trade with abroad, and all farmers think alike. In practice sellers also stop at a price below their costs."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Ezekiel, M. (1938). [The cobweb theorem](https://econpapers.repec.org/RePEc:oup:qjecon:v:52:y:1938:i:2:p:255-280.). *Quarterly Journal of Economics*, 52(2), 255–280.\n- Kaldor, N. (1934). A classificatory note on the determinateness of equilibrium. *Review of Economic Studies*, 1(2), 122–136. He gave it its name.\n\n**The theory**\n\n- QuantEcon, [The cobweb model](https://intro.quantecon.org/cobweb.html). With several ways to form expectations, and Python code.\n\n**Going further**\n\n- Poitras, G. (2022). [Cobweb theory, market stability, and price expectations](https://www.cambridge.org/core/product/EF014F2F0378CB5CE259E12E5CDD5C2D/core-reader). *Journal of the History of Economic Thought*. The history of the idea.\n- Hommes, C. (2013). *Behavioral Rationality and Heterogeneous Expectations in Complex Economic Systems*. Cambridge University Press."
   }
  ],
  "questions": [
   {
    "question": "Can't a clever farmer earn from this?",
    "answer": "Yes, by growing pigs when everyone stops. If enough farmers do that, the swings disappear. That is why economists doubted this model: people learn. John Muth wrote in 1961 that expectations are on average right. The debate is still going on."
   },
   {
    "question": "Do you still see it?",
    "answer": "In markets where making takes time: coffee, onions, ships, chips and flats. And with studies: a shortage of teachers draws students, and five years later there are too many."
   },
   {
    "question": "What do farmers do about it?",
    "answer": "They agree on a price before they sow, with a contract or on the futures market. Or they store the harvest. That is also why countries built up stocks of grain."
   }
  ],
  "tour": {
   "title": "Cobweb market: price cycles in farming: a short tour",
   "steps": [
    {
     "title": "Cobweb market: price cycles in farming",
     "text": "Farmers decide how much to plant on last year's price. A high price brings a big harvest and a low price, which brings a small harvest and a high price again. The model shows the cobweb cycle and when it settles.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "In the cobweb model (Kaldor 1934, Ezekiel 1938) supply this year depends on the price expected at planting: S = a + b·p_expected. The price then clears the market: D = c − d·p. With naive expectations (expected price = last year's price) the price jumps above and below the equilibrium every year.",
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
     "ask": "Why does Price at which the harvest sells [€/tonne] change like this?",
     "object": {
      "type": "chart",
      "variable": "price"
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
     "text": "Try these:\n\n1. Does the price settle at the equilibrium price? How fast?\n2. When supply reacts more strongly than demand, what happens to the cycle?\n3. Do adaptive expectations stop the explosive cycle? Combine both scenarios on the Scenarios page."
    }
   ]
  }
 }
}
