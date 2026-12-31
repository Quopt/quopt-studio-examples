{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "birthday-problem",
 "title": "The birthday problem",
 "version": 1,
 "field": "statistics",
 "description": "How many people must be in a room before two of them probably share a birthday? Only 23. The model adds people one by one and tracks the chance that all birthdays are still different. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "shared"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "von Mises, R. (1939). Über Aufteilungs- und Besetzungswahrscheinlichkeiten. Revue de la Faculté des Sciences de l'Université d'Istanbul, 4, 145–163",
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
      "all_different",
      "stock",
      "1",
      "",
      "new_match",
      "",
      "Room",
      "",
      "Chance that all birthdays in the room differ"
     ],
     [
      "people",
      "aux",
      "TIME + 1",
      "",
      "",
      "",
      "Room",
      "people",
      "People in the room"
     ],
     [
      "new_match",
      "flow",
      "all_different * people / days",
      "",
      "",
      "",
      "Room",
      "1/person",
      "The next person must miss all birthdays already taken"
     ],
     [
      "shared",
      "aux",
      "1 - all_different",
      "",
      "",
      "",
      "Room",
      "",
      "Chance that at least two share a birthday"
     ],
     [
      "pairs",
      "aux",
      "people * (people - 1) / 2",
      "",
      "",
      "",
      "Room",
      "pairs",
      "Pairs of people in the room"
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
      "days",
      365,
      "Days in the year"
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
  "choices": {
   "title": "Your choices",
   "description": "The size of your group.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "people_here",
      23
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "variants": {
  "mars": {
   "of": "constants",
   "title": "A year of 687 days (Mars)",
   "key": [
    "name"
   ],
   "changes": [
    {
     "match": {
      "name": "days"
     },
     "column": "value",
     "value": 687,
     "was": 365
    }
   ]
  }
 },
 "scenarios": {
  "mars": {
   "title": "A year of 687 days (Mars)",
   "variants": [
    "mars"
   ]
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "birthday-problem",
  "title": "The birthday problem",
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
     "stop": 70,
     "dt": 1,
     "save_every": 1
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
    "id": "sim_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "sim.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "sim_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the length of the year",
    "inputs": {
     "left": "sim_c.data",
     "right": "k_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "sim_k.data"
    },
    "params": {
     "name": "shared_pct",
     "expr": "100 * shared"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "mine_pct",
     "expr": "100 * (1 - (1 - 1 / days) ** (people - 1))"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "at_half",
     "expr": "people if shared >= 0.5 else 0 / 0"
    }
   },
   {
    "id": "own_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "at_sure",
     "expr": "people if shared >= 0.99 else 0 / 0"
    }
   },
   {
    "id": "own_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "own_4.data"
    },
    "params": {
     "name": "here",
     "expr": "shared_pct if people == people_here else 0 / 0"
    }
   },
   {
    "id": "own_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "own_5.data"
    },
    "params": {
     "name": "here_mine",
     "expr": "mine_pct if people == people_here else 0 / 0"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "own_6.data"
    },
    "params": {
     "name": "here_pairs",
     "expr": "pairs if people == people_here else 0 / 0"
    }
   },
   {
    "id": "group",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Your own group",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "here",
       "name": "chance"
      },
      {
       "fn": "max",
       "column": "here_mine",
       "name": "mine"
      },
      {
       "fn": "max",
       "column": "here_pairs",
       "name": "pairs"
      }
     ]
    }
   },
   {
    "id": "sure",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The first group with a chance of 99%",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "at_sure",
       "name": "at"
      }
     ]
    }
   },
   {
    "id": "half",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The first group with a chance of 50%",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "min",
       "column": "at_half",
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
    "title": "Chance of a shared birthday by number of people",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "shared",
      "all_different"
     ]
    }
   },
   {
    "id": "c_pairs",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Pairs of people",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "people",
     "primary": [
      "pairs"
     ],
     "type": "line",
     "names": [
      {
       "column": "pairs",
       "name": "Pairs of people"
      }
     ],
     "colours": [
      {
       "name": "pairs",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Pairs you can make, by the number of people"
    }
   },
   {
    "id": "c_chance",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The chance of a match",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "people",
     "primary": [
      "shared_pct",
      "mine_pct"
     ],
     "type": "lines",
     "names": [
      {
       "column": "shared_pct",
       "name": "Any two people share a birthday"
      },
      {
       "column": "mine_pct",
       "name": "Somebody shares yours"
      }
     ],
     "colours": [
      {
       "name": "shared_pct",
       "colour": "blue"
      },
      {
       "name": "mine_pct",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "The chance of a match, %, by the number of people"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "With n people the chance that all birthdays differ is (365/365)·(364/365)·…·((365 − n + 1)/365). Each new person must miss all the birthdays already taken. The chance of a shared birthday passes 50 % at n = 23 and 99 % at n = 57.\n\nIt feels too small because we think of matches with our own birthday, while the number of pairs grows as n(n − 1)/2: 23 people make 253 pairs. The same reasoning sets the 'birthday bound' in cryptography: hash collisions appear after about √N tries.\n\nReferences: von Mises, R. (1939). Über Aufteilungs- und Besetzungswahrscheinlichkeiten. Revue de la Faculté des Sciences de l'Université d'Istanbul, 4, 145–163; Feller, W. (1968). An Introduction to Probability Theory and Its Applications, vol. 1 (3rd ed.), ch. II.3. Wiley\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "With n people the chance that all birthdays differ is (365/365)·(364/365)·…·((365 − n + 1)/365). Each new person must miss all the birthdays already taken. The chance of a shared birthday passes 50 % at n = 23 and 99 % at n = 57.\n\nIt feels too small because we think of matches with our own birthday, while the number of pairs grows as n(n − 1)/2: 23 people make 253 pairs. The same reasoning sets the 'birthday bound' in cryptography: hash collisions appear after about √N tries.",
  "references": [
   "von Mises, R. (1939). Über Aufteilungs- und Besetzungswahrscheinlichkeiten. Revue de la Faculté des Sciences de l'Université d'Istanbul, 4, 145–163",
   "Feller, W. (1968). An Introduction to Probability Theory and Its Applications, vol. 1 (3rd ed.), ch. II.3. Wiley"
  ],
  "exercises": [
   "At how many people does the chance of a shared birthday pass 50 %? And 90 %?",
   "How many pairs do 23 people make?",
   "On Mars, with 687 days, how many people do you need for 50 %? Compare with √687 × 1.18."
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
    "id": "people_here",
    "label": "People in the room",
    "cell": {
     "data": "choices",
     "row": {
      "name": "people_here"
     },
     "column": "value"
    },
    "min": 2,
    "max": 70,
    "step": 1,
    "unit": "people",
    "note": "Start value 23."
   },
   {
    "id": "days",
    "label": "Days in the year",
    "cell": {
     "data": "constants",
     "row": {
      "name": "days"
     },
     "column": "value"
    },
    "min": 30,
    "max": 700,
    "step": 1,
    "unit": "days",
    "note": "Start value 365. On Mars a year has 687 days. With 30 it is about the day of the month only."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Two birthdays on one day\n\n*This example was made with AI. It is for educational purposes only.*\n\nHow many people must there be in a room before two of them probably share a birthday? Most people guess about 180, half a year. The answer is {{half.at | decimals 0 | thousands}}. With {{sure.at | decimals 0 | thousands}} people it is 99% certain.\n\n**What you learn here:** why coincidence is much more common than it feels, and how to work with the chance that something does **not** happen."
   },
   {
    "type": "chart",
    "step": "c_chance"
   },
   {
    "type": "text",
    "text": "The blue line shoots up. The orange line, the chance that somebody shares **your** birthday, hardly leaves the floor. That is where our feeling goes wrong: we think of ourselves, but the question is about everybody."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nLet the people come in one by one, and ask each time: is this birthday still free?\n\n1. The first person is always right.\n2. The second must miss one day: 364 out of 365.\n3. The third must miss two days: 363 out of 365. And so on.\n\nMultiply all those chances and you know how likely it is that everybody has a different day. What is left of 100% is the chance of a match:\n\n**chance of a match = 1 − (364/365 × 363/365 × …)**\n\nEvery new person forms a pair with everybody who is already there. With 23 people there are 253 pairs, and each pair is a small chance of a match."
   },
   {
    "type": "text",
    "text": "## Another room, another planet\n\nPredict first, then move the sliders.\n\n1. Set the number of people in your class. How likely is a match? Go round and check.\n2. On Mars a year has 687 days. That is almost twice as long. Do you need twice as many people for 50%?\n3. Set the year to 30 days: do two people have a birthday on the same day of the month? How many people do you need now?"
   },
   {
    "type": "sliders",
    "text": "**Chance of a match in this room:** {{group.chance | decimals 0 | thousands}}%, with your choices **{{group.chance | choices | decimals 0 | thousands}}%**\n\n**Chance that somebody shares yours:** {{group.mine | decimals 1 | thousands}}%, with your choices **{{group.mine | choices | decimals 1 | thousands}}%**\n\n**Pairs in this room:** {{group.pairs | decimals 0 | thousands}}, with your choices **{{group.pairs | choices | decimals 0 | thousands}}**\n\n**People needed for 50%:** {{half.at | decimals 0 | thousands}}, with your choices **{{half.at | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_pairs"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe number of pairs grows much faster than the number of people. Twice as many people give about four times as many pairs. That is why a year that is four times as long needs only twice as many people. As a rule of thumb you need about **1.2 × the square root of the number of days**."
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
    "text": "## Work it out yourself\n\n1. **By hand:** what is the chance that three people have three different birthdays? *(364/365 × 363/365 = 99.2%.)*\n2. **By hand:** how many pairs can you make with 10 people? *(10 × 9 ÷ 2 = 45.)*\n3. **Do it:** football teams have 11 players each. Look up the birthdays of 22 players plus the referee in ten matches. In how many is there a match?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nEvery day is equally likely, there are no twins in the room, and 29 February does not exist."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- von Mises, R. (1939). Über Aufteilungs- und Besetzungswahrscheinlichkeiten. *Revue de la Faculté des Sciences de l'Université d'Istanbul*, 4, 145–163.\n\n**The theory**\n\n- Feller, W. (1968). *An Introduction to Probability Theory and Its Applications*, vol. 1 (3rd ed.), chapter 2. Wiley.\n- [Seeing Theory](https://seeing-theory.brown.edu/), Brown University. Probability in moving pictures.\n\n**Going further**\n\n- Diaconis, P., & Mosteller, F. (1989). [Methods for studying coincidences](https://www.stat.berkeley.edu/users/aldous/157/Papers/diaconis_mosteller.pdf). *Journal of the American Statistical Association*, 84(408), 853–861."
   }
  ],
  "questions": [
   {
    "question": "But is each day equally likely?",
    "answer": "No, in real life more children are born in some months than in others. That makes a match a little **more** likely, not less."
   },
   {
    "question": "Why do we work with the chance that nothing happens?",
    "answer": "Because 'at least one match' can happen in countless ways: one pair, two pairs, three people on one day. 'No match at all' is only one case. Work that out and subtract it from 100%."
   },
   {
    "question": "What use is this?",
    "answer": "A computer gives files a short code. Two files with the same code are a problem, and this sum tells how soon that happens. It also warns you: with many people and many things to compare, you will always find a striking coincidence."
   }
  ],
  "tour": {
   "title": "The birthday problem: a short tour",
   "steps": [
    {
     "title": "The birthday problem",
     "text": "How many people must be in a room before two of them probably share a birthday? Only 23. The model adds people one by one and tracks the chance that all birthdays are still different.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "With n people the chance that all birthdays differ is (365/365)·(364/365)·…·((365 − n + 1)/365). Each new person must miss all the birthdays already taken. The chance of a shared birthday passes 50 % at n = 23 and 99 % at n = 57.",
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
     "ask": "Why does Chance that at least two share a birthday change like this?",
     "object": {
      "type": "chart",
      "variable": "shared"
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
     "text": "Try these:\n\n1. At how many people does the chance of a shared birthday pass 50 %? And 90 %?\n2. How many pairs do 23 people make?\n3. On Mars, with 687 days, how many people do you need for 50 %? Compare with √687 × 1.18."
    }
   ]
  }
 }
}
