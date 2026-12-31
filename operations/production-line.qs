{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "production-line",
 "title": "Production line: the bottleneck",
 "version": 1,
 "field": "operations",
 "description": "Parts go through cutting, welding and painting. Welding is the slowest station, so work piles up in front of it and the line produces no more than welding can handle. Adding capacity elsewhere does nothing. This example was made with AI. It is for educational purposes only.",
 "data": {
  "sources": {
   "title": "Arrivals",
   "description": "Where the entities come from: the time between two arrivals.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "process",
     "interarrival",
     "first",
     "limit",
     "doc"
    ],
    "rows": [
     [
      "part",
      "exp(5)",
      0,
      null,
      "A part every 5 minutes"
     ]
    ]
   }
  },
  "resources": {
   "title": "Resources",
   "description": "Staff, machines and desks with their capacity.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "name",
     "capacity",
     "doc"
    ],
    "rows": [
     [
      "cutter",
      1,
      "Cutting machine"
     ],
     [
      "welder",
      1,
      "Welding station: the slowest"
     ],
     [
      "painter",
      1,
      "Paint booth"
     ]
    ]
   }
  },
  "processes": {
   "title": "Processes",
   "description": "The script every entity follows, one row per step.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "process",
     "step",
     "action",
     "resource",
     "amount",
     "duration",
     "next",
     "probability",
     "doc"
    ],
    "rows": [
     [
      "part",
      "wait_cut",
      "seize",
      "cutter",
      1,
      null,
      null,
      null,
      "Wait for the cutter"
     ],
     [
      "part",
      "cut",
      "hold",
      null,
      null,
      "exp(3)",
      null,
      null,
      "Cutting: 3 minutes on average"
     ],
     [
      "part",
      "done_cut",
      "release",
      "cutter",
      1,
      null,
      null,
      null,
      "Cutter free"
     ],
     [
      "part",
      "wait_weld",
      "seize",
      "welder",
      1,
      null,
      null,
      null,
      "Wait for the welder"
     ],
     [
      "part",
      "weld",
      "hold",
      null,
      null,
      "exp(4.5)",
      null,
      null,
      "Welding: 4.5 minutes on average"
     ],
     [
      "part",
      "done_weld",
      "release",
      "welder",
      1,
      null,
      null,
      null,
      "Welder free"
     ],
     [
      "part",
      "wait_paint",
      "seize",
      "painter",
      1,
      null,
      null,
      null,
      "Wait for the paint booth"
     ],
     [
      "part",
      "paint",
      "hold",
      null,
      null,
      "exp(3.5)",
      null,
      null,
      "Painting: 3.5 minutes on average"
     ],
     [
      "part",
      "done_paint",
      "release",
      "painter",
      1,
      null,
      null,
      null,
      "Paint booth free"
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "How fast the parts come and how long each job takes.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "gap",
      5
     ],
     [
      "cut",
      3
     ],
     [
      "weld",
      4.5
     ],
     [
      "paint",
      3.5
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "second_welder": {
   "of": "resources",
   "title": "A second welder",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "welder"
     },
     "column": "capacity",
     "value": 2,
     "was": 1
    }
   ]
  },
  "second_painter": {
   "of": "resources",
   "title": "A second painter",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "painter"
     },
     "column": "capacity",
     "value": 2,
     "was": 1
    }
   ]
  }
 },
 "scenarios": {
  "second_welder": {
   "title": "A second welder",
   "variants": [
    "second_welder"
   ]
  },
  "second_painter": {
   "title": "A second painter",
   "variants": [
    "second_painter"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "production-line",
  "title": "Production line: the bottleneck",
  "steps": [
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
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "sources"
    }
   },
   {
    "id": "src_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Parts with your choices: the choices next to it",
    "inputs": {
     "left": "src.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "src_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Parts with your choices",
    "inputs": {
     "data": "src_ready_c.data"
    },
    "params": {
     "name": "interarrival",
     "expr": "concat('exp(', gap, ')')"
    }
   },
   {
    "id": "src_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Parts with your choices",
    "inputs": {
     "data": "src_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "process"
      },
      {
       "column": "interarrival"
      },
      {
       "column": "first"
      },
      {
       "column": "limit"
      },
      {
       "column": "doc"
      }
     ]
    }
   },
   {
    "id": "res",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "resources"
    }
   },
   {
    "id": "proc",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "processes"
    }
   },
   {
    "id": "proc_ready_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Jobs with your choices: the choices next to it",
    "inputs": {
     "left": "proc.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "proc_ready_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Jobs with your choices",
    "inputs": {
     "data": "proc_ready_c.data"
    },
    "params": {
     "name": "duration",
     "expr": "concat('exp(', cut, ')') if step == 'cut' else (concat('exp(', weld, ')') if step == 'weld' else (concat('exp(', paint, ')') if step == 'paint' else duration))"
    }
   },
   {
    "id": "proc_ready",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Jobs with your choices",
    "inputs": {
     "data": "proc_ready_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "process"
      },
      {
       "column": "step"
      },
      {
       "column": "action"
      },
      {
       "column": "resource"
      },
      {
       "column": "amount"
      },
      {
       "column": "duration"
      },
      {
       "column": "next"
      },
      {
       "column": "probability"
      },
      {
       "column": "doc"
      }
     ]
    }
   },
   {
    "id": "des",
    "module": "sim.discrete_event",
    "version": "1.0.0",
    "inputs": {
     "sources": "src_ready.data",
     "resources": "res.data",
     "processes": "proc_ready.data"
    },
    "params": {
     "stop": 2400,
     "warmup": 240,
     "seed": 2,
     "save_every": 10,
     "entity": "parts",
     "time_unit": "minute"
    }
   },
   {
    "id": "c_weld",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Parts in front of the welder",
    "inputs": {
     "data": "des.timeline"
    },
    "params": {
     "x": "time",
     "primary": [
      "welder_queue"
     ],
     "type": "line",
     "names": [
      {
       "column": "welder_queue",
       "name": "Parts in front of the welder"
      }
     ],
     "colours": [
      {
       "name": "welder_queue",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Parts waiting in front of the welder, 40 hours, per 10 minutes"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Queues in front of each station",
    "inputs": {
     "data": "des.timeline",
     "labels": "des.labels"
    },
    "params": {
     "x": "time",
     "primary": [
      "welder_queue",
      "cutter_queue",
      "painter_queue",
      "in_system"
     ]
    }
   },
   {
    "id": "days",
    "module": "sim.replications",
    "version": "1.0.0",
    "title": "20 runs: the mean with a 95 % interval",
    "inputs": {
     "model": "des.summary"
    },
    "params": {
     "replications": 20,
     "seed": 1,
     "outputs": [
      "mean_wait",
      "count",
      "utilisation"
     ],
     "confidence": 0.95,
     "precision": 0.1
    }
   },
   {
    "id": "of_line",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The averages of all repetitions",
    "inputs": {
     "data": "days.summary"
    },
    "params": {
     "rows": [
      "kind",
      "name"
     ],
     "key": "variable",
     "values": "mean",
     "fn": "first"
    }
   },
   {
    "id": "stations",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The three machines",
    "inputs": {
     "data": "of_line.data"
    },
    "params": {
     "where": [
      {
       "column": "kind",
       "op": "==",
       "value": "resource"
      }
     ]
    }
   },
   {
    "id": "stations_n_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The three machines, readable",
    "inputs": {
     "data": "stations.data"
    },
    "params": {
     "name": "order",
     "expr": "1 if name == 'cutter' else (2 if name == 'welder' else 3)"
    }
   },
   {
    "id": "stations_n_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The three machines, readable",
    "inputs": {
     "data": "stations_n_1.data"
    },
    "params": {
     "name": "machine",
     "expr": "'Cutting' if name == 'cutter' else ('Welding' if name == 'welder' else 'Painting')"
    }
   },
   {
    "id": "stations_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The three machines, readable",
    "inputs": {
     "data": "stations_n_2.data"
    },
    "params": {
     "name": "busy",
     "expr": "100 * utilisation"
    }
   },
   {
    "id": "bottle",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The busiest machine",
    "inputs": {
     "data": "stations_n.data"
    },
    "params": {
     "order_by": "utilisation",
     "n": 1
    }
   },
   {
    "id": "stations_s",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In the order of the line",
    "inputs": {
     "data": "stations_n.data"
    },
    "params": {
     "by": [
      {
       "column": "order"
      }
     ]
    }
   },
   {
    "id": "c_wait",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Minutes waiting",
    "inputs": {
     "data": "stations_s.data"
    },
    "params": {
     "x": "machine",
     "primary": [
      "mean_wait"
     ],
     "type": "bar",
     "names": [
      {
       "column": "mean_wait",
       "name": "Minutes waiting"
      }
     ],
     "colours": [
      {
       "name": "mean_wait",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Minutes a part lies waiting in front of each machine"
    }
   },
   {
    "id": "c_busy",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Busy, % of the time",
    "inputs": {
     "data": "stations_s.data"
    },
    "params": {
     "x": "machine",
     "primary": [
      "busy"
     ],
     "type": "bar",
     "names": [
      {
       "column": "busy",
       "name": "Busy, % of the time"
      }
     ],
     "colours": [
      {
       "name": "busy",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "How busy the machines are, % of the time"
    }
   },
   {
    "id": "painter",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The last machine",
    "inputs": {
     "data": "of_line.data"
    },
    "params": {
     "where": [
      {
       "column": "name",
       "op": "==",
       "value": "painter"
      }
     ]
    }
   },
   {
    "id": "done",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Parts that reach the end",
    "inputs": {
     "data": "painter.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "count",
       "rename": "finished"
      }
     ]
    }
   },
   {
    "id": "line",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The whole line",
    "inputs": {
     "data": "of_line.data"
    },
    "params": {
     "where": [
      {
       "column": "kind",
       "op": "==",
       "value": "process"
      }
     ]
    }
   },
   {
    "id": "line_d",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The whole line with what comes out",
    "inputs": {
     "left": "line.data",
     "right": "done.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "line_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "The whole line with your choices",
    "inputs": {
     "left": "line_d.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "mean_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Averages for the line",
    "inputs": {
     "data": "line_c.data"
    },
    "params": {
     "name": "total",
     "expr": "mean_wait + cut + weld + paint"
    }
   },
   {
    "id": "mean_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Averages for the line",
    "inputs": {
     "data": "mean_1.data"
    },
    "params": {
     "name": "per_hour",
     "expr": "finished / 36"
    }
   },
   {
    "id": "mean",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Averages for the line",
    "inputs": {
     "data": "mean_2.data"
    },
    "params": {
     "name": "in_line",
     "expr": "total * count / 36 / 60"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "A serial line's throughput is set by its bottleneck, the station with the highest utilisation. Little's law ties the averages together: work in process = throughput × lead time. Variability in arrivals and process times adds queues in front of busy stations (Kingman's formula: waiting grows with utilisation/(1 − utilisation) times the variability).\n\nGoldratt's theory of constraints says: find the bottleneck, exploit it, subordinate everything else to it, then elevate it. In the scenarios a second welder doubles the bottleneck's capacity, while a second painter changes almost nothing.\n\nReferences: Goldratt, E. M., & Cox, J. (1984). The Goal. North River Press; Little, J. D. C. (1961). A proof for the queuing formula L = λW. Operations Research, 9(3), 383–387; Hopp, W. J., & Spearman, M. L. (2011). Factory Physics (3rd ed.). Waveland Press, ch. 7–8\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "A serial line's throughput is set by its bottleneck, the station with the highest utilisation. Little's law ties the averages together: work in process = throughput × lead time. Variability in arrivals and process times adds queues in front of busy stations (Kingman's formula: waiting grows with utilisation/(1 − utilisation) times the variability).\n\nGoldratt's theory of constraints says: find the bottleneck, exploit it, subordinate everything else to it, then elevate it. In the scenarios a second welder doubles the bottleneck's capacity, while a second painter changes almost nothing.",
  "references": [
   "Goldratt, E. M., & Cox, J. (1984). The Goal. North River Press",
   "Little, J. D. C. (1961). A proof for the queuing formula L = λW. Operations Research, 9(3), 383–387",
   "Hopp, W. J., & Spearman, M. L. (2011). Factory Physics (3rd ed.). Waveland Press, ch. 7–8"
  ],
  "exercises": [
   "Which station has the highest utilisation? Is that where the queue is?",
   "Check Little's law with the summary: work in process against throughput times time in the system.",
   "Compare a second welder with a second painter. Which one pays?"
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
    "id": "cutter",
    "label": "Cutting machines",
    "cell": {
     "data": "resources",
     "row": {
      "name": "cutter"
     },
     "column": "capacity"
    },
    "min": 1,
    "max": 3,
    "step": 1,
    "unit": "",
    "note": "Start value 1."
   },
   {
    "id": "welder",
    "label": "Welding stations",
    "cell": {
     "data": "resources",
     "row": {
      "name": "welder"
     },
     "column": "capacity"
    },
    "min": 1,
    "max": 3,
    "step": 1,
    "unit": "",
    "note": "Start value 1."
   },
   {
    "id": "painter",
    "label": "Paint booths",
    "cell": {
     "data": "resources",
     "row": {
      "name": "painter"
     },
     "column": "capacity"
    },
    "min": 1,
    "max": 3,
    "step": 1,
    "unit": "",
    "note": "Start value 1."
   },
   {
    "id": "gap",
    "label": "Minutes between two parts",
    "cell": {
     "data": "choices",
     "row": {
      "name": "gap"
     },
     "column": "value"
    },
    "min": 1.5,
    "max": 10,
    "step": 0.1,
    "unit": "",
    "note": "Start value 5. Smaller: more orders."
   },
   {
    "id": "weld",
    "label": "Minutes to weld a part",
    "cell": {
     "data": "choices",
     "row": {
      "name": "weld"
     },
     "column": "value"
    },
    "min": 1,
    "max": 8,
    "step": 0.1,
    "unit": "",
    "note": "Start value 4.5."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# The slowest one decides\n\n*This example was made with AI. It is for educational purposes only.*\n\nThree machines in a row: cutting, welding, painting. A part comes in every {{choice_row.gap | decimals 0 | thousands}} minutes. Together the work takes eleven minutes, but a part is on its way for {{mean.total | decimals 0 | thousands}} minutes on average. More than half of that time it is lying in front of one machine.\n\n**What you learn here:** what a bottleneck is, how you find it, and why money for the other machines is wasted."
   },
   {
    "type": "chart",
    "step": "c_busy"
   },
   {
    "type": "chart",
    "step": "c_wait"
   },
   {
    "type": "text",
    "text": "Welding is not even one and a half times as busy as the others. But in the waiting time the difference is huge. If you walk through a factory you do not need a computer: look for the largest pile."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEach part goes through the same line: wait until the machine is free, be worked on, go on to the next. Both the arrivals and the working times vary: sometimes a job takes one minute, sometimes ten.\n\nThe machine that needs the most time per part is the **bottleneck**. Now that is welding, with {{choice_row.weld | decimals 1 | thousands}} minutes. The line can never make more than 60 ÷ {{choice_row.weld | decimals 1 | thousands}} parts an hour, whatever the others do.\n\nThere is also a law that always holds, **Little's law**:\n\n**parts in the line = parts per minute × minutes in the line**\n\nHere that is {{mean.in_line | decimals 1 | thousands}} parts. The model imitates 40 hours, twenty times."
   },
   {
    "type": "text",
    "text": "## Spend your money well\n\nPredict first, then move the sliders.\n\n1. Buy a second paint booth. How much faster does a part get through the line?\n2. Buy a second welding station instead. And now?\n3. More orders: a part every 3.4 minutes. How many parts an hour do you deliver with one welding station? And with two? Which machine is the bottleneck then?"
   },
   {
    "type": "sliders",
    "text": "**Minutes from start to finish:** {{mean.total | decimals 0 | thousands}}, with your choices **{{mean.total | choices | decimals 0 | thousands}}**\n\n**Parts finished an hour:** {{mean.per_hour | decimals 1 | thousands}}, with your choices **{{mean.per_hour | choices | decimals 1 | thousands}}**\n\n**Parts in the line:** {{mean.in_line | decimals 1 | thousands}}, with your choices **{{mean.in_line | choices | decimals 1 | thousands}}**\n\n**Busiest machine:** {{bottle.machine | decimals 0 | thousands}}, with your choices **{{bottle.machine | choices | decimals 0 | thousands}}**\n\n**Busy:** {{bottle.utilisation | percent | decimals 0 | thousands}}, with your choices **{{bottle.utilisation | choices | percent | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_busy"
   },
   {
    "type": "chart",
    "step": "c_wait"
   },
   {
    "type": "chart",
    "step": "c_weld"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nA second paint booth does not help: the small difference you see is chance. A second welding station more than halves the time. Everything you improve elsewhere only makes a pile somewhere else. And as soon as you solve the bottleneck, another machine becomes the bottleneck. So the search never ends."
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
    "text": "## Work it out yourself\n\n1. **By hand:** jobs of 2, 6 and 3 minutes. How many parts an hour at most? *(10.)*\n2. **By hand:** 12 parts an hour, each 45 minutes in the line. How many parts are lying there? *(12 × 0.75 = 9.)*\n3. **Do it:** make sandwiches or paper aeroplanes with a team in three steps. Where does the pile form?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nNo breakdowns, no change-overs and unlimited space between the machines. In a real factory a full floor stops the machine before it."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Goldratt, E. M., & Cox, J. (1984). *The Goal*. North River Press. A novel about a factory; still the best explanation.\n\n**The theory**\n\n- Little, J. D. C. (2011). [Little's law as viewed on its 50th anniversary](https://projectproduction.org/journal/reprint-littles-law-as-viewed-on-its-50th-anniversary/). *Operations Research*, 59(3), 536–549.\n- Lean Production, [Theory of constraints](https://leanproduction.com/theory-of-constraints). The five steps, clearly explained.\n\n**Going further**\n\n- Hopp, W. J., & Spearman, M. L. (2011). *Factory Physics* (3rd ed.), chapters 7–8. Waveland Press."
   }
  ],
  "questions": [
   {
    "question": "Why is there a queue if welding is fast enough on average?",
    "answer": "Because of the variation. Welding takes 4.5 minutes and parts come every 5. That fits, but with only 10% to spare, a few long jobs in a row make a pile that takes hours to disappear."
   },
   {
    "question": "Must all machines work all the time?",
    "answer": "No, on the contrary. If cutting goes on while welding cannot keep up, you only build a larger pile. Let the bottleneck work all the time and the others follow it."
   },
   {
    "question": "What is the cheapest way to help a bottleneck?",
    "answer": "Often not a machine. See to it that it never stands still: no lunch break at the same time, no bad parts in it, no long change-overs."
   }
  ],
  "tour": {
   "title": "Production line: the bottleneck: a short tour",
   "steps": [
    {
     "title": "Production line: the bottleneck",
     "text": "Parts go through cutting, welding and painting. Welding is the slowest station, so work piles up in front of it and the line produces no more than welding can handle. Adding capacity elsewhere does nothing.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "A serial line's throughput is set by its bottleneck, the station with the highest utilisation. Little's law ties the averages together: work in process = throughput × lead time. Variability in arrivals and process times adds queues in front of busy stations (Kingman's formula: waiting grows with utilisation/(1 − utilisation) times the variability).",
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
      "id": "des"
     }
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
     "text": "Try these:\n\n1. Which station has the highest utilisation? Is that where the queue is?\n2. Check Little's law with the summary: work in process against throughput times time in the system.\n3. Compare a second welder with a second painter. Which one pays?"
    }
   ]
  }
 }
}
