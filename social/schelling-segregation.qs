{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "schelling-segregation",
 "title": "Schelling's segregation model",
 "version": 1,
 "field": "social",
 "description": "Two groups live on a grid. Each person is content as long as at least a third of the neighbours are of their own group, and moves otherwise. Even this mild preference sorts the town into separate neighbourhoods. This example was made with AI. It is for educational purposes only.",
 "data": {
  "agents": {
   "title": "Agents",
   "description": "How many agents start in each state.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "state",
     "count"
    ],
    "rows": [
     [
      "red",
      1100
     ],
     [
      "blue",
      1100
     ],
     [
      "empty",
      300
     ]
    ]
   }
  },
  "rules": {
   "title": "Rules",
   "description": "The chance per step to change state; with a contact state, per neighbour in that state.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability",
     "contact"
    ],
    "rows": []
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "The town and its inhabitants.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "wanted",
      34
     ],
     [
      "empty",
      12
     ],
     [
      "red",
      50
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "schelling-segregation",
  "title": "Schelling's segregation model",
  "steps": [
   {
    "id": "ag",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "agents"
    }
   },
   {
    "id": "choices",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your choices",
    "params": {
     "data": "choices"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your choices, in one row",
    "inputs": {
     "data": "choices.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "ag_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Inhabitants with your choices: the choices next to it",
    "inputs": {
     "left": "ag.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "ag_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Inhabitants with your choices",
    "inputs": {
     "data": "ag_ready_c.data"
    },
    "params": {
     "name": "count",
     "expr": "round(25 * empty) if state == 'empty' else (round((2500 - round(25 * empty)) * red / 100) if state == 'red' else 2500 - round(25 * empty) - round((2500 - round(25 * empty)) * red / 100))"
    }
   },
   {
    "id": "ag_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Inhabitants with your choices",
    "inputs": {
     "data": "ag_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "state"
      },
      {
       "column": "count"
      }
     ]
    }
   },
   {
    "id": "ru",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "rules"
    }
   },
   {
    "id": "t74",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "The same town, content from 74%",
    "inputs": {
     "agents": "ag_ready.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 60,
     "width": 50,
     "move_threshold": 0.74,
     "seed": 1
    }
   },
   {
    "id": "m74",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Town with 74%",
    "inputs": {
     "data": "t74.data"
    },
    "params": {
     "name": "limit",
     "expr": "74"
    }
   },
   {
    "id": "t64",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "The same town, content from 64%",
    "inputs": {
     "agents": "ag_ready.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 60,
     "width": 50,
     "move_threshold": 0.64,
     "seed": 1
    }
   },
   {
    "id": "m64",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Town with 64%",
    "inputs": {
     "data": "t64.data"
    },
    "params": {
     "name": "limit",
     "expr": "64"
    }
   },
   {
    "id": "t54",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "The same town, content from 54%",
    "inputs": {
     "agents": "ag_ready.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 60,
     "width": 50,
     "move_threshold": 0.54,
     "seed": 1
    }
   },
   {
    "id": "m54",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Town with 54%",
    "inputs": {
     "data": "t54.data"
    },
    "params": {
     "name": "limit",
     "expr": "54"
    }
   },
   {
    "id": "t44",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "The same town, content from 44%",
    "inputs": {
     "agents": "ag_ready.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 60,
     "width": 50,
     "move_threshold": 0.44,
     "seed": 1
    }
   },
   {
    "id": "m44",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Town with 44%",
    "inputs": {
     "data": "t44.data"
    },
    "params": {
     "name": "limit",
     "expr": "44"
    }
   },
   {
    "id": "t24",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "The same town, content from 24%",
    "inputs": {
     "agents": "ag_ready.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 60,
     "width": 50,
     "move_threshold": 0.24,
     "seed": 1
    }
   },
   {
    "id": "m24",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Town with 24%",
    "inputs": {
     "data": "t24.data"
    },
    "params": {
     "name": "limit",
     "expr": "24"
    }
   },
   {
    "id": "t14",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "The same town, content from 14%",
    "inputs": {
     "agents": "ag_ready.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 60,
     "width": 50,
     "move_threshold": 0.14,
     "seed": 1
    }
   },
   {
    "id": "m14",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Town with 14%",
    "inputs": {
     "data": "t14.data"
    },
    "params": {
     "name": "limit",
     "expr": "14"
    }
   },
   {
    "id": "abm",
    "module": "sim.agent_based",
    "version": "1.0.0",
    "title": "Schelling's segregation model",
    "inputs": {
     "agents": "ag_ready.data",
     "rules": "ru.data"
    },
    "params": {
     "space": "grid",
     "steps": 60,
     "width": 50,
     "move_threshold": 0.34,
     "seed": 1
    }
   },
   {
    "id": "c_map_part",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "A corner of the board",
    "inputs": {
     "data": "abm.final"
    },
    "params": {
     "where": [
      {
       "column": "x",
       "op": "<",
       "value": 25
      },
      {
       "column": "y",
       "op": "<",
       "value": 25
      }
     ]
    }
   },
   {
    "id": "c_map_v_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In colours",
    "inputs": {
     "data": "c_map_part.data"
    },
    "params": {
     "name": "colour",
     "expr": "1 if state == 'blue' else (-1 if state == 'red' else 0)"
    }
   },
   {
    "id": "c_map_v_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In colours",
    "inputs": {
     "data": "c_map_v_1.data"
    },
    "params": {
     "name": "column",
     "expr": "concat('c', '0' if x < 10 else '', x)"
    }
   },
   {
    "id": "c_map_v_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In colours",
    "inputs": {
     "data": "c_map_v_2.data"
    },
    "params": {
     "name": "street",
     "expr": "concat('row ', y + 1)"
    }
   },
   {
    "id": "c_map_v",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In colours",
    "inputs": {
     "data": "c_map_v_3.data"
    },
    "params": {
     "name": "row_no",
     "expr": "y"
    }
   },
   {
    "id": "c_map_w",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The board as a table",
    "inputs": {
     "data": "c_map_v.data"
    },
    "params": {
     "rows": [
      "street",
      "row_no"
     ],
     "key": "column",
     "values": "colour",
     "fn": "first"
    }
   },
   {
    "id": "c_map_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "From top to bottom",
    "inputs": {
     "data": "c_map_w.data"
    },
    "params": {
     "by": [
      {
       "column": "row_no"
      }
     ]
    }
   },
   {
    "id": "c_map",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "A quarter of the town after 60 rounds. Blue and red houses, pale is empty",
    "inputs": {
     "data": "c_map_s.data"
    },
    "params": {
     "x": "street",
     "type": "heatmap",
     "primary": [
      "c00",
      "c01",
      "c02",
      "c03",
      "c04",
      "c05",
      "c06",
      "c07",
      "c08",
      "c09",
      "c10",
      "c11",
      "c12",
      "c13",
      "c14",
      "c15",
      "c16",
      "c17",
      "c18",
      "c19",
      "c20",
      "c21",
      "c22",
      "c23",
      "c24"
     ],
     "names": [
      {
       "column": "c00",
       "name": "·"
      },
      {
       "column": "c01",
       "name": "·"
      },
      {
       "column": "c02",
       "name": "·"
      },
      {
       "column": "c03",
       "name": "·"
      },
      {
       "column": "c04",
       "name": "·"
      },
      {
       "column": "c05",
       "name": "·"
      },
      {
       "column": "c06",
       "name": "·"
      },
      {
       "column": "c07",
       "name": "·"
      },
      {
       "column": "c08",
       "name": "·"
      },
      {
       "column": "c09",
       "name": "·"
      },
      {
       "column": "c10",
       "name": "·"
      },
      {
       "column": "c11",
       "name": "·"
      },
      {
       "column": "c12",
       "name": "·"
      },
      {
       "column": "c13",
       "name": "·"
      },
      {
       "column": "c14",
       "name": "·"
      },
      {
       "column": "c15",
       "name": "·"
      },
      {
       "column": "c16",
       "name": "·"
      },
      {
       "column": "c17",
       "name": "·"
      },
      {
       "column": "c18",
       "name": "·"
      },
      {
       "column": "c19",
       "name": "·"
      },
      {
       "column": "c20",
       "name": "·"
      },
      {
       "column": "c21",
       "name": "·"
      },
      {
       "column": "c22",
       "name": "·"
      },
      {
       "column": "c23",
       "name": "·"
      },
      {
       "column": "c24",
       "name": "·"
      }
     ],
     "chart_size": "medium",
     "title": "A quarter of the town after 60 rounds. Blue and red houses, pale is empty"
    }
   },
   {
    "id": "m34",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Town with 34%",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "name": "limit",
     "expr": "34"
    }
   },
   {
    "id": "towns_1",
    "module": "data.stack",
    "version": "1.0.0",
    "title": "The first four towns together",
    "inputs": {
     "data": "m14.data",
     "data2": "m24.data",
     "data3": "m34.data",
     "data4": "m44.data"
    },
    "params": {}
   },
   {
    "id": "towns",
    "module": "data.stack",
    "version": "1.0.0",
    "title": "All towns together",
    "inputs": {
     "data": "towns_1.data",
     "data2": "m54.data",
     "data3": "m64.data",
     "data4": "m74.data"
    },
    "params": {}
   },
   {
    "id": "towns_p",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In per cent",
    "inputs": {
     "data": "towns.data"
    },
    "params": {
     "name": "pct",
     "expr": "100 * similarity"
    }
   },
   {
    "id": "mine_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "All towns and your choice",
    "inputs": {
     "left": "towns_p.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "mine_d",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Distance to your choice",
    "inputs": {
     "data": "mine_c.data"
    },
    "params": {
     "name": "apart",
     "expr": "abs(limit - wanted)"
    }
   },
   {
    "id": "mine_f",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Your town",
    "inputs": {
     "data": "mine_d.data"
    },
    "params": {
     "where": [
      {
       "column": "apart",
       "op": "<",
       "value": 0.5
      }
     ]
    }
   },
   {
    "id": "mine",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "Your town in order of time",
    "inputs": {
     "data": "mine_f.data"
    },
    "params": {
     "by": [
      {
       "column": "time"
      }
     ]
    }
   },
   {
    "id": "c_time",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Neighbours of one's own group, %",
    "inputs": {
     "data": "mine.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "pct",
       "name": "Neighbours of one's own group, %"
      }
     ],
     "colours": [
      {
       "name": "pct",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Neighbours of one's own group, %, per round"
    }
   },
   {
    "id": "mine_start",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Your town at the start",
    "inputs": {
     "data": "mine.data"
    },
    "params": {
     "order_by": "time",
     "n": 1,
     "largest": false
    }
   },
   {
    "id": "mine_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Your town at the end",
    "inputs": {
     "data": "mine.data"
    },
    "params": {
     "order_by": "time",
     "n": 1
    }
   },
   {
    "id": "ends",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Every town at the end",
    "inputs": {
     "data": "towns_p.data"
    },
    "params": {
     "where": [
      {
       "column": "time",
       "op": "==",
       "value": 60
      }
     ]
    }
   },
   {
    "id": "ends_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order of the wish",
    "inputs": {
     "data": "ends.data"
    },
    "params": {
     "by": [
      {
       "column": "limit"
      }
     ]
    }
   },
   {
    "id": "c_limit",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "In the end, %",
    "inputs": {
     "data": "ends_s.data"
    },
    "params": {
     "x": "limit",
     "primary": [
      "pct"
     ],
     "type": "line",
     "names": [
      {
       "column": "pct",
       "name": "In the end, %"
      }
     ],
     "colours": [
      {
       "name": "pct",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Neighbours of one's own group in the end, %, by what people want at least, %"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Share of like neighbours over time",
    "inputs": {
     "data": "abm.data"
    },
    "params": {
     "x": "time",
     "primary": [
      "similarity",
      "red",
      "blue"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Schelling (1971) placed two kinds of agents on a checkerboard with empty cells. An agent moves to a random empty cell when the share of like neighbours is below its threshold. With a threshold of only 1/3, so agents are content as a minority, the town ends up strongly segregated: around 75 % or more of neighbours alike.\n\nThe lesson: macro patterns need not reflect micro motives. Mild individual preferences can produce strong collective outcomes, a founding example of agent-based modelling and emergence. The output 'similarity' is the mean share of like neighbours.\n\nReferences: Schelling, T. C. (1971). Dynamic models of segregation. Journal of Mathematical Sociology, 1(2), 143–186; Schelling, T. C. (1978). Micromotives and Macrobehavior. W. W. Norton; Epstein, J. M., & Axtell, R. (1996). Growing Artificial Societies: Social Science from the Bottom Up. MIT Press\n\nData: The model makes its own agents and draws; no observed data.",
  "theory": "Schelling (1971) placed two kinds of agents on a checkerboard with empty cells. An agent moves to a random empty cell when the share of like neighbours is below its threshold. With a threshold of only 1/3, so agents are content as a minority, the town ends up strongly segregated: around 75 % or more of neighbours alike.\n\nThe lesson: macro patterns need not reflect micro motives. Mild individual preferences can produce strong collective outcomes, a founding example of agent-based modelling and emergence. The output 'similarity' is the mean share of like neighbours.",
  "references": [
   "Schelling, T. C. (1971). Dynamic models of segregation. Journal of Mathematical Sociology, 1(2), 143–186",
   "Schelling, T. C. (1978). Micromotives and Macrobehavior. W. W. Norton",
   "Epstein, J. M., & Axtell, R. (1996). Growing Artificial Societies: Social Science from the Bottom Up. MIT Press"
  ],
  "exercises": [
   "Where does the similarity start, and where does it end with a threshold of 1/3?",
   "Set the threshold to 0.5. How segregated does the town become?",
   "Remove most empty cells (counts 1240, 1240, 20). Does segregation still happen?"
  ],
  "data": "The model makes its own agents and draws; no observed data."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "wanted",
    "label": "At least this share of my own group",
    "cell": {
     "data": "choices",
     "row": {
      "name": "wanted"
     },
     "column": "value"
    },
    "min": 14,
    "max": 74,
    "step": 10,
    "unit": "%",
    "note": "Start value 34, about a third."
   },
   {
    "id": "empty",
    "label": "Empty houses",
    "cell": {
     "data": "choices",
     "row": {
      "name": "empty"
     },
     "column": "value"
    },
    "min": 2,
    "max": 40,
    "step": 1,
    "unit": "%",
    "note": "Start value 12."
   },
   {
    "id": "red",
    "label": "Red among the inhabitants",
    "cell": {
     "data": "choices",
     "row": {
      "name": "red"
     },
     "column": "value"
    },
    "min": 10,
    "max": 90,
    "step": 5,
    "unit": "%",
    "note": "Start value 50."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Nobody wanted this\n\n*This example was made with AI. It is for educational purposes only.*\n\nTwo groups, red and blue, live mixed in one town. Nobody hates anyone. Everyone is content as long as at least a third of the neighbours are of their own group; so being in the minority is fine. Yet the town falls apart into red and blue neighbourhoods. In the end {{mine_end.pct | decimals 0 | thousands}}% of the neighbours are of one's own group.\n\n**What you learn here:** how small preferences of people together lead to something that nobody chose."
   },
   {
    "type": "chart",
    "step": "c_map"
   },
   {
    "type": "text",
    "text": "Every square is a house. In the beginning red and blue were mixed at random. Now you see neighbourhoods. Nobody planned them."
   },
   {
    "type": "chart",
    "step": "c_time"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThe town is a board of 50 by 50 houses. Some are empty. Each round everyone looks at the eight houses around them:\n\n1. How many of my neighbours are of my own group?\n2. At least {{choice_row.wanted | decimals 0 | thousands}}%? Then I stay.\n3. Less? Then I move to an empty house at random.\n\nEach move changes the neighbourhood of others. If a red family leaves, the red neighbours that stay behind are a bit more alone. Perhaps they now want to leave as well. So one move sets off the next.\n\nThomas Schelling did this in 1971 with coins on a chessboard on the kitchen table. In 2005 he won the Nobel prize."
   },
   {
    "type": "text",
    "text": "## Change what people want\n\nPredict first, then move the sliders.\n\n1. Everyone is content with 14%. Does the town still separate?\n2. Now 54%: people want to be just in the majority. How separate does it become?\n3. And 74%? Look at the line over time. Does it get what it wants?\n4. Make 20% red and 80% blue, with the start wish of 34%. Then think: which group will have to move more, and why?"
   },
   {
    "type": "sliders",
    "text": "**Own group among the neighbours, at the start:** {{mine_start.pct | decimals 0 | thousands}}%, with your choices **{{mine_start.pct | choices | decimals 0 | thousands}}%**\n\n**In the end:** {{mine_end.pct | decimals 0 | thousands}}%, with your choices **{{mine_end.pct | choices | decimals 0 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_time"
   },
   {
    "type": "chart",
    "step": "c_limit"
   },
   {
    "type": "chart",
    "step": "c_map"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nPeople ask for a third and get three quarters. You cannot read from the result what people wanted: a separated town does not prove that people hate each other. But it is no excuse either. If people want nothing, nothing happens; and if people actively look for a **mix**, the town stays mixed."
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
    "text": "## Work it out yourself\n\n1. **By hand:** you have eight neighbours, two of your own group. Do you stay, with a limit of 34%? *(2 ÷ 8 = 25%: you move.)*\n2. **By hand:** which number of the eight do you need? *(3, because 3 ÷ 8 = 37.5%.)*\n3. **Do it:** take a chessboard and 25 coins each of two kinds. That leaves 14 empty squares. Play it by hand as Schelling did."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo money, no children, no history. There are only two groups, and moving is free. People choose an empty house at random and do not look first."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Schelling, T. C. (1971). [Dynamic models of segregation](https://www.stat.berkeley.edu/users/aldous/157/Papers/Schelling_Seg_Models.pdf). *Journal of Mathematical Sociology*, 1(2), 143–186.\n\n**The theory**\n\n- Hart, V., & Case, N. (2014). [Parable of the Polygons](https://en.wikipedia.org/wiki/Parable_of_the_Polygons). A playable story about this model; the page links to it.\n\n**Going further**\n\n- Schelling, T. C. (1978). *Micromotives and Macrobehavior*. W. W. Norton. Full of examples like this."
   }
  ],
  "questions": [
   {
    "question": "So is segregation innocent?",
    "answer": "No. In real towns laws, banks, landlords and prices have separated people, and those were deliberate choices. The model shows only that even without all that a small preference is enough."
   },
   {
    "question": "Why does 74% go wrong?",
    "answer": "If everyone is so demanding, almost nobody is ever content. Everyone keeps moving, and no neighbourhood gets the chance to form."
   },
   {
    "question": "Can you turn it back?",
    "answer": "In the model it hardly mixes again by itself, even if people become more tolerant: they are content where they are. That is why it matters what you do at the beginning."
   }
  ],
  "tour": {
   "title": "Schelling's segregation model: a short tour",
   "steps": [
    {
     "title": "Schelling's segregation model",
     "text": "Two groups live on a grid. Each person is content as long as at least a third of the neighbours are of their own group, and moves otherwise. Even this mild preference sorts the town into separate neighbourhoods.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Schelling (1971) placed two kinds of agents on a checkerboard with empty cells. An agent moves to a random empty cell when the share of like neighbours is below its threshold. With a threshold of only 1/3, so agents are content as a minority, the town ends up strongly segregated: around 75 % or more of neighbours alike.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "abm"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Where does the similarity start, and where does it end with a threshold of 1/3?\n2. Set the threshold to 0.5. How segregated does the town become?\n3. Remove most empty cells (counts 1240, 1240, 20). Does segregation still happen?"
    }
   ]
  }
 }
}
