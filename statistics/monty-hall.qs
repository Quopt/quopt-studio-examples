{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "monty-hall",
 "title": "The Monty Hall problem",
 "version": 1,
 "field": "statistics",
 "description": "A car is behind one of three doors. You pick one, the host opens another door with a goat, and offers you to switch. Should you? Thousands of simulated games settle the argument: switching wins two times out of three. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_variable": "car_door"
 },
 "data": {
  "equations": {
   "title": "Equations",
   "description": "One row per variable of the stock-and-flow model.",
   "licence": "LicenseRef-Facts",
   "attribution": "Selvin, S. (1975). A problem in probability (letter). The American Statistician, 29(1), 67",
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
      "car_door",
      "aux",
      "IF car < 1 THEN 1 ELSE IF car < 2 THEN 2 ELSE 3",
      "",
      "",
      "",
      "Game",
      "",
      "The door with the car (1, 2 or 3)"
     ],
     [
      "pick_door",
      "aux",
      "IF pick < 1 THEN 1 ELSE IF pick < 2 THEN 2 ELSE 3",
      "",
      "",
      "",
      "Game",
      "",
      "The door you pick first"
     ],
     [
      "stay_wins",
      "aux",
      "IF car_door = pick_door THEN 1 ELSE 0",
      "",
      "",
      "",
      "Game",
      "",
      "1 if staying wins the car"
     ],
     [
      "switch_wins",
      "aux",
      "1 - stay_wins",
      "",
      "",
      "",
      "Game",
      "",
      "1 if switching wins: the host has opened the other goat door"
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
      "car",
      1.5,
      "Drawn uniformly from 0 to 3: which door hides the car"
     ],
     [
      "pick",
      1.5,
      "Drawn uniformly from 0 to 3: your first pick"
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
   "description": "The number of doors, the number of games and what the host knows.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "doors",
      3
     ],
     [
      "games",
      2000
     ],
     [
      "forgets",
      0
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
  "id": "monty-hall",
  "title": "The Monty Hall problem",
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
     "stop": 1,
     "dt": 1,
     "save_every": 1
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The Monty Hall problem",
    "inputs": {
     "data": "sim.data",
     "labels": "sim.structure"
    },
    "params": {
     "x": "time",
     "primary": [
      "car_door",
      "pick_door",
      "stay_wins"
     ]
    }
   },
   {
    "id": "mc",
    "module": "sim.monte_carlo",
    "version": "1.0.0",
    "title": "2000 random trials",
    "inputs": {
     "model": "sim.data"
    },
    "params": {
     "draws": [
      {
       "name": "car",
       "distribution": "uniform",
       "min": 0,
       "max": 3
      },
      {
       "name": "pick",
       "distribution": "uniform",
       "min": 0,
       "max": 3
      }
     ],
     "runs": 2000,
     "sampling": "random",
     "seed": 7,
     "outputs": [
      "stay_wins",
      "switch_wins"
     ],
     "confidence": 0.95
    }
   },
   {
    "id": "game_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "mc.draws",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "game_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_c.data"
    },
    "params": {
     "name": "car_at",
     "expr": "floor(car / 3 * doors)"
    }
   },
   {
    "id": "game_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_1.data"
    },
    "params": {
     "name": "pick_at",
     "expr": "floor(pick / 3 * doors)"
    }
   },
   {
    "id": "game_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_2.data"
    },
    "params": {
     "name": "luck",
     "expr": "car * 1000 - floor(car * 1000)"
    }
   },
   {
    "id": "game_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_3.data"
    },
    "params": {
     "name": "luck_2",
     "expr": "pick * 1000 - floor(pick * 1000)"
    }
   },
   {
    "id": "game_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_4.data"
    },
    "params": {
     "name": "blind",
     "expr": "1 if luck_2 * 100 < forgets else 0"
    }
   },
   {
    "id": "game_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_5.data"
    },
    "params": {
     "name": "stay",
     "expr": "1 if car_at == pick_at else 0"
    }
   },
   {
    "id": "game_7",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_6.data"
    },
    "params": {
     "name": "void",
     "expr": "1 if blind == 1 and stay == 0 and luck > 1 / (doors - 1) else 0"
    }
   },
   {
    "id": "game_8",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_7.data"
    },
    "params": {
     "name": "counts",
     "expr": "1 if void == 0 and run <= games else 0"
    }
   },
   {
    "id": "game_9",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_8.data"
    },
    "params": {
     "name": "won_stay",
     "expr": "stay * counts"
    }
   },
   {
    "id": "game",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Every game with your rules",
    "inputs": {
     "data": "game_9.data"
    },
    "params": {
     "name": "won_switch",
     "expr": "(1 - stay) * counts"
    }
   },
   {
    "id": "end_s",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "All games together",
    "inputs": {
     "data": "game.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "counts",
       "name": "n"
      },
      {
       "fn": "sum",
       "column": "won_stay",
       "name": "stay_n"
      },
      {
       "fn": "sum",
       "column": "won_switch",
       "name": "switch_n"
      },
      {
       "fn": "sum",
       "column": "void",
       "name": "void_n"
      }
     ]
    }
   },
   {
    "id": "end_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "end_s.data"
    },
    "params": {
     "name": "switch_pct",
     "expr": "100 * switch_n / n"
    }
   },
   {
    "id": "end",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In percentages",
    "inputs": {
     "data": "end_1.data"
    },
    "params": {
     "name": "stay_pct",
     "expr": "100 * stay_n / n"
    }
   },
   {
    "id": "both",
    "module": "data.unpivot",
    "version": "1.0.0",
    "title": "The two ways next to each other",
    "inputs": {
     "data": "end.data"
    },
    "params": {
     "keep": [
      "n"
     ],
     "columns": [
      "switch_pct",
      "stay_pct"
     ],
     "key_name": "way",
     "value_name": "won"
    }
   },
   {
    "id": "both_n",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "With clear names",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "column": "way",
     "mapping": [
      {
       "from": "switch_pct",
       "to": "Switch"
      },
      {
       "from": "stay_pct",
       "to": "Stay"
      }
     ],
     "into": "choice"
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Games won, %",
    "inputs": {
     "data": "both_n.data"
    },
    "params": {
     "x": "choice",
     "primary": [
      "won"
     ],
     "type": "column",
     "names": [
      {
       "column": "won",
       "name": "Games won, %"
      }
     ],
     "colours": [
      {
       "name": "won",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Games won in the end, %"
    }
   },
   {
    "id": "sum_n",
    "module": "data.window",
    "version": "1.0.0",
    "title": "Games so far",
    "inputs": {
     "data": "game.data"
    },
    "params": {
     "order_by": "run",
     "column": "counts",
     "function": "running_total",
     "into": "n"
    }
   },
   {
    "id": "sum_w",
    "module": "data.window",
    "version": "1.0.0",
    "title": "Won by switching so far",
    "inputs": {
     "data": "sum_n.data"
    },
    "params": {
     "order_by": "run",
     "column": "won_switch",
     "function": "running_total",
     "into": "w"
    }
   },
   {
    "id": "run__1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Shares so far",
    "inputs": {
     "data": "sum_w.data"
    },
    "params": {
     "name": "switch_pct",
     "expr": "100 * w / n if n > 0 and run <= games else 0 / 0"
    }
   },
   {
    "id": "run_",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Shares so far",
    "inputs": {
     "data": "run__1.data"
    },
    "params": {
     "name": "stay_pct",
     "expr": "100 - switch_pct"
    }
   },
   {
    "id": "c_run",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Games won",
    "inputs": {
     "data": "run_.data"
    },
    "params": {
     "x": "run",
     "primary": [
      "switch_pct",
      "stay_pct"
     ],
     "type": "lines",
     "names": [
      {
       "column": "switch_pct",
       "name": "Switch"
      },
      {
       "column": "stay_pct",
       "name": "Stay"
      }
     ],
     "colours": [
      {
       "name": "switch_pct",
       "colour": "blue"
      },
      {
       "name": "stay_pct",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Games won so far, %, by the number of games"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Your first pick is right with chance 1/3. The host knows where the car is and always opens a goat door you did not pick, so his choice gives no information about your door: it stays at 1/3. The remaining closed door therefore has chance 2/3.\n\nThe puzzle became famous when Marilyn vos Savant answered it in Parade (1990) and thousands of readers, many with PhDs, wrote that she was wrong. It is a lesson in conditional probability and Bayes' rule, and in how a simulation can convince where an argument does not.\n\nReferences: Selvin, S. (1975). A problem in probability (letter). The American Statistician, 29(1), 67; vos Savant, M. (1990). Ask Marilyn. Parade Magazine, 9 September 1990, 16; Rosenhouse, J. (2009). The Monty Hall Problem. Oxford University Press\n\nData: The model makes its own numbers; the constants are illustrative values of a realistic order, chosen for teaching.",
  "theory": "Your first pick is right with chance 1/3. The host knows where the car is and always opens a goat door you did not pick, so his choice gives no information about your door: it stays at 1/3. The remaining closed door therefore has chance 2/3.\n\nThe puzzle became famous when Marilyn vos Savant answered it in Parade (1990) and thousands of readers, many with PhDs, wrote that she was wrong. It is a lesson in conditional probability and Bayes' rule, and in how a simulation can convince where an argument does not.",
  "references": [
   "Selvin, S. (1975). A problem in probability (letter). The American Statistician, 29(1), 67",
   "vos Savant, M. (1990). Ask Marilyn. Parade Magazine, 9 September 1990, 16",
   "Rosenhouse, J. (2009). The Monty Hall Problem. Oxford University Press"
  ],
  "exercises": [
   "What share of the games does switching win? Is it close to 2/3?",
   "Why does the host's choice not change the chance of your first door?",
   "Suppose the host opens a door at random and it happens to show a goat. Is switching still better? (Hint: no, then it is 1/2.)"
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
    "id": "doors",
    "label": "Number of doors",
    "cell": {
     "data": "choices",
     "row": {
      "name": "doors"
     },
     "column": "value"
    },
    "min": 3,
    "max": 50,
    "step": 1,
    "unit": "doors",
    "note": "Start value 3. The host opens all doors except yours and one other."
   },
   {
    "id": "games",
    "label": "Number of games",
    "cell": {
     "data": "choices",
     "row": {
      "name": "games"
     },
     "column": "value"
    },
    "min": 10,
    "max": 2000,
    "step": 10,
    "unit": "games",
    "note": "Start value 2,000."
   },
   {
    "id": "forgets",
    "label": "Games in which the host has forgotten where the car is",
    "cell": {
     "data": "choices",
     "row": {
      "name": "forgets"
     },
     "column": "value"
    },
    "min": 0,
    "max": 100,
    "step": 5,
    "unit": "%",
    "note": "Start value 0. He then opens doors blindly. If the car appears, the game does not count."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Switch or stay?\n\n*This example was made with AI. It is for educational purposes only.*\n\nThree doors. Behind one is a car, behind the others a goat. You choose a door. The host, who knows where the car is, opens another door and shows a goat. Do you want to switch? 'Makes no difference,' nearly everybody says, '50–50.' The computer played it 2,000 times: whoever switches wins **{{end.switch_pct | decimals 0 | thousands}}%** of the games.\n\n**What you learn here:** how information changes a chance, and why it matters what the host knows."
   },
   {
    "type": "chart",
    "step": "c_run"
   },
   {
    "type": "text",
    "text": "In the first games it swings up and down. After a few hundred it settles down: two out of three for switching, one out of three for staying."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nYour first choice is right one time in three. That does not change when the host opens a door, because he can **always** show you a goat. So two times out of three the car is behind one of the other doors. The host removes the wrong one of those. What is left gets the whole two thirds.\n\nIn the computer: draw a door for the car, draw a door for you. Are they the same? Then staying wins. Are they different? Then the host has only one door left to open, and switching wins."
   },
   {
    "type": "text",
    "text": "## Change the rules\n\nPredict first, then move the sliders.\n\n1. Take 50 doors. The host opens 48 of them, all goats. Would you switch now?\n2. Set the number of games to 20 and to 50. Would you have been convinced after so few games?\n3. Back to 3 doors and 2,000 games. Now the host forgets everything: 100%. How much does switching win now?"
   },
   {
    "type": "sliders",
    "text": "**Won by switching:** {{end.switch_pct | decimals 0 | thousands}}%, with your choices **{{end.switch_pct | choices | decimals 0 | thousands}}%**\n\n**Won by staying:** {{end.stay_pct | decimals 0 | thousands}}%, with your choices **{{end.stay_pct | choices | decimals 0 | thousands}}%**\n\n**Games that count:** {{end.n | decimals 0 | thousands}}, with your choices **{{end.n | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_run"
   },
   {
    "type": "chart",
    "step": "c_both"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nWith 50 doors everybody feels it: your first choice was almost certainly wrong, and the host shows you where the car is. With three doors it is the same story. But if the host opens a door blindly and there **happens** to be a goat, it really is 50–50. What you see is the same. How it came about is different, and that counts."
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
    "text": "## Work it out yourself\n\n1. **By hand:** write down all nine cases (car behind 1, 2 or 3; you choose 1, 2 or 3). In how many does switching win? *(6 of 9.)*\n2. **By hand:** 100 doors, the host opens 98. What is the chance if you switch? *(99%.)*\n3. **Do it:** play it in pairs with three playing cards, 30 times. One is the host and knows the cards."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe host always opens a door and always offers a switch. A real quiz master could do that only when you were right. Then switching would be stupid."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Selvin, S. (1975). A problem in probability (letter). *The American Statistician*, 29(1), 67.\n- vos Savant, M. (1990). Ask Marilyn. *Parade Magazine*, 9 September 1990.\n\n**The theory**\n\n- Encyclopedia of Mathematics, [Monty Hall problem](https://encyclopediaofmath.org/wiki/Monty_hall_problem).\n\n**Going further**\n\n- Tierney, J. (1991). [Behind Monty Hall's doors](https://www3.nd.edu/~rwilliam/stats1/appendices/Monty-NYTimes.pdf). *The New York Times*. Monty Hall himself plays the game with a reporter.\n- Rosenhouse, J. (2009). *The Monty Hall Problem*. Oxford University Press."
   }
  ],
  "questions": [
   {
    "question": "Why do so many people get it wrong?",
    "answer": "You see two closed doors and think: equal chances. But two possibilities are not automatically equally likely. In 1990 Marilyn vos Savant gave the right answer in a magazine. She got thousands of angry letters, also from professors of mathematics."
   },
   {
    "question": "What does the blind host change?",
    "answer": "If your door is wrong, he often reveals the car by accident, and that game does not count. So of the games that are left, more are games in which you were right from the start."
   },
   {
    "question": "Where do you meet this in real life?",
    "answer": "Everywhere where you see something that somebody has selected. A review on a website, a result in the news: ask who chose what you got to see, and why."
   }
  ],
  "tour": {
   "title": "The Monty Hall problem: a short tour",
   "steps": [
    {
     "title": "The Monty Hall problem",
     "text": "A car is behind one of three doors. You pick one, the host opens another door with a goat, and offers you to switch. Should you? Thousands of simulated games settle the argument: switching wins two times out of three.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Your first pick is right with chance 1/3. The host knows where the car is and always opens a goat door you did not pick, so his choice gives no information about your door: it stays at 1/3. The remaining closed door therefore has chance 2/3.",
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
     "ask": "Why does The door with the car (1, 2 or 3) change like this?",
     "object": {
      "type": "chart",
      "variable": "car_door"
     },
     "needs_run": true
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. What share of the games does switching win? Is it close to 2/3?\n2. Why does the host's choice not change the chance of your first door?\n3. Suppose the host opens a door at random and it happens to show a goat. Is switching still better? (Hint: no, then it is 1/2.)"
    }
   ]
  }
 }
}
