{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "hubbert-peak",
 "title": "Peak oil: Hubbert's curve",
 "version": 1,
 "field": "earth",
 "description": "Oil is discovered, then produced. Because the resource is finite, production rises, peaks and declines in a bell curve that follows the discoveries with a lag. Hubbert predicted the US peak this way in 1956. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "production"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Hubbert, M. K. (1956). Nuclear energy and the fossil fuels. Drilling and Production Practice, American Petroleum Institute, 7–25",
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
      "undiscovered",
      "stock",
      "ultimate - 1",
      "",
      "discovery",
      "",
      "Resource",
      "Gbarrel",
      "Oil not yet found"
     ],
     [
      "reserves",
      "stock",
      "1",
      "discovery",
      "production",
      "",
      "Resource",
      "Gbarrel",
      "Known reserves"
     ],
     [
      "produced",
      "stock",
      "0",
      "production",
      "",
      "",
      "Resource",
      "Gbarrel",
      "Cumulative production"
     ],
     [
      "discovery",
      "flow",
      "discovery_rate * undiscovered * (reserves + produced) / ultimate",
      "",
      "",
      "",
      "Resource",
      "Gbarrel/year",
      "Finds: more exploration as the industry grows, fewer finds as the field is searched"
     ],
     [
      "production",
      "flow",
      "production_rate * reserves",
      "",
      "",
      "",
      "Resource",
      "Gbarrel/year",
      "Production: a share of known reserves each year"
     ],
     [
      "half_produced",
      "aux",
      "IF produced >= ultimate / 2 THEN 1 ELSE 0",
      "",
      "",
      "",
      "Resource",
      "",
      "1 once half the resource is produced"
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
      "ultimate",
      200,
      "Ultimately recoverable oil (Gbarrel)"
     ],
     [
      "discovery_rate",
      0.12,
      "Discovery growth rate per year"
     ],
     [
      "production_rate",
      0.08,
      "Share of reserves produced per year"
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
  "bigger_field": {
   "of": "constants",
   "title": "Twice the resource",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "ultimate"
     },
     "column": "value",
     "value": 400,
     "was": 200
    }
   ]
  },
  "faster_pumping": {
   "of": "constants",
   "title": "Faster production",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "production_rate"
     },
     "column": "value",
     "value": 0.15,
     "was": 0.08
    }
   ]
  }
 },
 "scenarios": {
  "bigger_field": {
   "title": "Twice the resource",
   "variants": [
    "bigger_field"
   ]
  },
  "faster_pumping": {
   "title": "Faster production",
   "variants": [
    "faster_pumping"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "hubbert-peak",
  "title": "Peak oil: Hubbert's curve",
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
     "start": 1900,
     "stop": 2050,
     "dt": 0.1,
     "save_every": 8
    }
   },
   {
    "id": "c_cum",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pumped up in total",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "produced"
     ],
     "type": "line",
     "names": [
      {
       "column": "produced",
       "name": "Pumped up in total"
      }
     ],
     "colours": [
      {
       "name": "produced",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Pumped up in total, billion barrels"
    }
   },
   {
    "id": "c_r",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Known reserves, billion barrels",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "reserves"
     ],
     "type": "line",
     "names": [
      {
       "column": "reserves",
       "name": "Known reserves, billion barrels"
      }
     ],
     "colours": [
      {
       "name": "reserves",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Known reserves, billion barrels"
    }
   },
   {
    "id": "c_p",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pumped up, billion barrels a year",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "production"
     ],
     "type": "area",
     "names": [
      {
       "column": "production",
       "name": "Pumped up, billion barrels a year"
      }
     ],
     "colours": [
      {
       "name": "production",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Pumped up, billion barrels a year"
    }
   },
   {
    "id": "c_two",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Found and pumped up",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "discovery",
      "production"
     ],
     "type": "lines",
     "names": [
      {
       "column": "discovery",
       "name": "Found"
      },
      {
       "column": "production",
       "name": "Pumped up"
      }
     ],
     "colours": [
      {
       "name": "discovery",
       "colour": "grey"
      },
      {
       "name": "production",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Billion barrels a year"
    }
   },
   {
    "id": "find",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The year with the most finds",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "discovery",
     "n": 1
    }
   },
   {
    "id": "top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The year with the most production",
    "inputs": {
     "data": "sim.data"
    },
    "params": {
     "order_by": "production",
     "n": 1
    }
   },
   {
    "id": "topk",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the constants",
    "inputs": {
     "left": "top.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross",
     "suffix": "_constant"
    }
   },
   {
    "id": "half",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Share used at the peak",
    "inputs": {
     "data": "topk.data"
    },
    "params": {
     "name": "share",
     "expr": "produced / ultimate"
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
    "title": "Discoveries and production",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "production",
      "discovery",
      "reserves",
      "produced"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Hubbert (1956) observed that the production of a finite resource follows a bell-shaped curve: easy finds come first, production grows with investment, and as the remaining resource shrinks, finding and producing more gets harder.\n\nHere discoveries depend on exploration effort and on what is still undiscovered (a logistic pattern), and production draws down the known reserves. The production peak comes years after the discovery peak, roughly when half the resource has been produced. Prices and technology move the curve in reality, but the stock-and-flow logic of depletion stays.\n\nReferences: Hubbert, M. K. (1956). Nuclear energy and the fossil fuels. Drilling and Production Practice, American Petroleum Institute, 7–25; Deffeyes, K. S. (2001). Hubbert's Peak: The Impending World Oil Shortage. Princeton University Press; Sterman, J. D., & Richardson, G. P. (1985). An experiment to evaluate methods for estimating fossil fuel resources. Journal of Forecasting, 4(2), 197–226\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Hubbert (1956) observed that the production of a finite resource follows a bell-shaped curve: easy finds come first, production grows with investment, and as the remaining resource shrinks, finding and producing more gets harder.\n\nHere discoveries depend on exploration effort and on what is still undiscovered (a logistic pattern), and production draws down the known reserves. The production peak comes years after the discovery peak, roughly when half the resource has been produced. Prices and technology move the curve in reality, but the stock-and-flow logic of depletion stays.",
  "references": [
   "Hubbert, M. K. (1956). Nuclear energy and the fossil fuels. Drilling and Production Practice, American Petroleum Institute, 7–25",
   "Deffeyes, K. S. (2001). Hubbert's Peak: The Impending World Oil Shortage. Princeton University Press",
   "Sterman, J. D., & Richardson, G. P. (1985). An experiment to evaluate methods for estimating fossil fuel resources. Journal of Forecasting, 4(2), 197–226"
  ],
  "exercises": [
   "How many years separate the discovery peak and the production peak?",
   "Is production at its peak when about half the oil is produced?",
   "Twice the resource: by how many years does the peak move?"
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
    "id": "ultimate",
    "label": "Oil in the ground",
    "cell": {
     "data": "constants",
     "row": {
      "name": "ultimate"
     },
     "column": "value"
    },
    "min": 50,
    "max": 500,
    "step": 25,
    "unit": "billion barrels",
    "note": "Start value 200, about what Hubbert assumed for the United States."
   },
   {
    "id": "discovery_rate",
    "label": "How fast it is found",
    "cell": {
     "data": "constants",
     "row": {
      "name": "discovery_rate"
     },
     "column": "value"
    },
    "min": 0.06,
    "max": 0.2,
    "step": 0.01,
    "unit": "a year",
    "note": "Better technology for exploring."
   },
   {
    "id": "production_rate",
    "label": "Share of the reserves pumped up each year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "production_rate"
     },
     "column": "value"
    },
    "min": 0.02,
    "max": 0.2,
    "step": 0.01,
    "unit": "",
    "note": "Start value 0.08."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Why oil production has a peak\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn 1956 geologist M. King Hubbert told a room full of oil people that American oil production would peak around 1970 and then go down. They laughed at him. In 1970 it peaked. How could he know that, without knowing what a barrel would cost?\n\n**What you learn here:** why the use of something that runs out goes up and comes down again, and what Hubbert saw and did not see."
   },
   {
    "type": "chart",
    "step": "c_two"
   },
   {
    "type": "text",
    "text": "First come the finds, then the pumping. You can only pump up what has been found. The most was found in {{find.time | decimals 0}}, the most was pumped up in {{top.time | decimals 0}}. So whoever keeps an eye on the finds sees the peak coming."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThere are two tanks. In one is the oil that nobody has found yet, in the other the known reserves.\n\n- **Finding** starts slowly, because nobody knows where to look. The more people have learned, the faster it goes. But the less there is left, the harder it gets.\n- **Pumping** is a share of what is known: {{k_row.production_rate | percent | decimals 0 | thousands}} a year.\n\nTogether that gives a hill. First the learning wins, then the running out. The area under the hill is all the oil there is: {{k_row.ultimate | decimals 0 | thousands}} billion barrels here."
   },
   {
    "type": "text",
    "text": "## Find more oil, or pump faster\n\nPredict first, then move the sliders.\n\n1. Twice as much oil in the ground: 400. Guess first how many years later the peak comes.\n2. Pump twice as fast. What do you gain, and what do you lose?\n3. At which share of all the oil is the peak? Does that change much when you move the sliders?"
   },
   {
    "type": "sliders",
    "text": "**Year of the peak:** {{top.time | decimals 0}}, with your choices **{{top.time | choices | decimals 0}}**\n\n**Production then, billion barrels a year:** {{top.production | decimals 1 | thousands}}, with your choices **{{top.production | choices | decimals 1 | thousands}}**\n\n**Share used up at the peak:** {{half.share | percent | decimals 0 | thousands}}, with your choices **{{half.share | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_p"
   },
   {
    "type": "chart",
    "step": "c_r"
   },
   {
    "type": "chart",
    "step": "c_cum"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nTwice as much oil postpones the peak by only a few years, because the growth goes on longer and ends higher. That is what makes growth so treacherous: a doubled supply is gone almost as fast. The peak comes a little before half of it has been used, and earlier still if you pump slowly."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 200 billion barrels and 5 billion used a year. How long will it last? *(40 years.)*\n2. **By hand:** and if the use grows by 7% a year? Then it doubles every ten years: 5, 10, 20 … *(About 19 years.)*\n3. **Look it up:** American oil production from 1950 until now. Draw the peak of 1970 and see what came after."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe numbers are round ones for an example. So the peak is not in 1970, as in the United States. Price, technology, wars and policy are missing. High prices make it worth looking further, and new technology makes the total itself larger. That is where most forecasts with this curve go wrong."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Hubbert, M. K. (1956). [Nuclear energy and the fossil fuels](https://www.resilience.org/stories/2006-03-08/nuclear-energy-and-fossil-fuels/). *Drilling and Production Practice*, American Petroleum Institute, 7–25.\n\n**The theory**\n\n- AAPG Explorer, [Hubbert's curve piqued interest](https://explorer.aapg.org/story/articleid/3296/hubberts-curve-piqued-interest). The story of that talk.\n\n**Going further**\n\n- Sterman, J. D., & Richardson, G. P. (1985). An experiment to evaluate methods for estimating fossil fuel resources. *Journal of Forecasting*, 4(2), 197–226. This model with prices and technology."
   }
  ],
  "questions": [
   {
    "question": "So Hubbert was right?",
    "answer": "For the United States until about 2008, astonishingly so. Then shale oil came in. Production doubled again and passed the peak of 1970. Oil that did not count for him, because it could not be extracted, became worth the trouble."
   },
   {
    "question": "Will the oil run out?",
    "answer": "Probably not. We are more likely to stop because something else is cheaper or because of the climate. As an oil minister put it: the Stone Age did not end because we ran out of stones."
   },
   {
    "question": "Where else do you see this curve?",
    "answer": "With whales in the nineteenth century, with coal in Britain, gold in California and many fishing grounds. The example with the fishery has one difference: fish grow back."
   }
  ],
  "tour": {
   "title": "Peak oil: Hubbert's curve: a short tour",
   "steps": [
    {
     "title": "Peak oil: Hubbert's curve",
     "text": "Oil is discovered, then produced. Because the resource is finite, production rises, peaks and declines in a bell curve that follows the discoveries with a lag. Hubbert predicted the US peak this way in 1956.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Hubbert (1956) observed that the production of a finite resource follows a bell-shaped curve: easy finds come first, production grows with investment, and as the remaining resource shrinks, finding and producing more gets harder.",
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
     "ask": "Why does Production: a share of known reserves each year [Gbarrel/year] change like this?",
     "object": {
      "type": "chart",
      "variable": "production"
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
     "text": "Try these:\n\n1. How many years separate the discovery peak and the production peak?\n2. Is production at its peak when about half the oil is produced?\n3. Twice the resource: by how many years does the peak move?"
    }
   ]
  }
 }
}
