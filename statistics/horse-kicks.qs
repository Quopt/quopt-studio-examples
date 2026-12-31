{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "horse-kicks",
 "title": "Deaths by horse kicks in the Prussian army",
 "version": 1,
 "field": "statistics",
 "description": "Bortkiewicz counted soldiers killed by a horse kick in 10 Prussian army corps over 20 years: 200 corps-years. Most years had no death, a few had several. The counts follow the Poisson distribution almost exactly. This example was made with AI. It is for educational purposes only.",
 "data": {
  "kicks": {
   "title": "Horse-kick deaths per corps-year",
   "description": "Number of corps-years (10 corps × 20 years, 1875–1894) with 0 to 4 deaths by a horse kick.",
   "attribution": "Bortkiewicz (1898), Das Gesetz der kleinen Zahlen (public domain)",
   "licence": "LicenseRef-Facts",
   "embedded": {
    "columns": [
     "deaths",
     "corps_years",
     "factorial"
    ],
    "rows": [
     [
      0,
      109,
      1
     ],
     [
      1,
      65,
      1
     ],
     [
      2,
      22,
      2
     ],
     [
      3,
      3,
      6
     ],
     [
      4,
      1,
      24
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "The average number of deaths per corps per year.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "average",
      0.61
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
  "id": "horse-kicks",
  "title": "Deaths by horse kicks in the Prussian army",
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
    "id": "later_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chances with your average",
    "inputs": {
     "data": "choice_row.data"
    },
    "params": {
     "name": "none",
     "expr": "exp(-average)"
    }
   },
   {
    "id": "later_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chances with your average",
    "inputs": {
     "data": "later_1.data"
    },
    "params": {
     "name": "some",
     "expr": "1 - none"
    }
   },
   {
    "id": "later_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chances with your average",
    "inputs": {
     "data": "later_2.data"
    },
    "params": {
     "name": "two",
     "expr": "1 - none * (1 + average)"
    }
   },
   {
    "id": "later",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chances with your average",
    "inputs": {
     "data": "later_3.data"
    },
    "params": {
     "name": "four",
     "expr": "1 - none * (1 + average + average ** 2 / 2 + average ** 3 / 6)"
    }
   },
   {
    "id": "src",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "kicks"
    }
   },
   {
    "id": "total",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Deaths in each class",
    "inputs": {
     "data": "src.data"
    },
    "params": {
     "name": "deaths_total",
     "expr": "deaths * corps_years"
    }
   },
   {
    "id": "expected",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Poisson expectation with λ = 0.61",
    "inputs": {
     "data": "total.data"
    },
    "params": {
     "name": "expected",
     "expr": "round(200 * exp(-0.61) * 0.61 ** deaths / factorial, 1)"
    }
   },
   {
    "id": "own_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "expected.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What chance gives with your average",
    "inputs": {
     "data": "own_c.data"
    },
    "params": {
     "name": "yours",
     "expr": "200 * exp(-average) * average ** deaths / factorial"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What chance gives with your average",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "yours_pct",
     "expr": "yours / 2"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What chance gives with your average",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "part",
     "expr": "(corps_years - yours) ** 2 / yours"
    }
   },
   {
    "id": "own_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What chance gives with your average",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "weighted",
     "expr": "corps_years * deaths"
    }
   },
   {
    "id": "own_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What chance gives with your average",
    "inputs": {
     "data": "own_4.data"
    },
    "params": {
     "name": "squared",
     "expr": "corps_years * deaths ** 2"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What chance gives with your average",
    "inputs": {
     "data": "own_5.data"
    },
    "params": {
     "name": "kick",
     "expr": "deaths"
    }
   },
   {
    "id": "own_s",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Your average in one number",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "part",
       "name": "chi"
      },
      {
       "fn": "sum",
       "column": "corps_years",
       "name": "n"
      },
      {
       "fn": "sum",
       "column": "weighted",
       "name": "d"
      },
      {
       "fn": "sum",
       "column": "squared",
       "name": "q"
      },
      {
       "fn": "sum",
       "column": "yours",
       "name": "covered"
      }
     ]
    }
   },
   {
    "id": "facts_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Average and variance",
    "inputs": {
     "data": "own_s.data"
    },
    "params": {
     "name": "mean",
     "expr": "d / n"
    }
   },
   {
    "id": "facts",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Average and variance",
    "inputs": {
     "data": "facts_1.data"
    },
    "params": {
     "name": "variance",
     "expr": "q / n - mean ** 2"
    }
   },
   {
    "id": "chi",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Contribution to chi-square",
    "inputs": {
     "data": "expected.data"
    },
    "params": {
     "name": "chi_part",
     "expr": "(corps_years - expected) ** 2 / expected"
    }
   },
   {
    "id": "fit",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Total deaths and chi-square",
    "inputs": {
     "data": "chi.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "sum",
       "column": "deaths_total",
       "name": "deaths"
      },
      {
       "fn": "sum",
       "column": "corps_years",
       "name": "corps_years"
      },
      {
       "fn": "sum",
       "column": "chi_part",
       "name": "chi_square"
      }
     ]
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Observed and Poisson-expected corps-years",
    "inputs": {
     "data": "expected.data"
    },
    "params": {
     "x": "deaths",
     "primary": [
      "corps_years",
      "expected"
     ],
     "type": "bar"
    }
   },
   {
    "id": "c_fit",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Counted and expected",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "deaths",
     "primary": [
      "corps_years",
      "yours"
     ],
     "type": "column",
     "names": [
      {
       "column": "corps_years",
       "name": "Counted"
      },
      {
       "column": "yours",
       "name": "Expected by chance"
      }
     ],
     "colours": [
      {
       "name": "corps_years",
       "colour": "blue"
      },
      {
       "name": "yours",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Corps with so many deaths in one year"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The Poisson distribution describes counts of rare, independent events in a fixed time or space: P(k) = e^−λ λ^k / k!. Its mean and variance are both λ.\n\nBortkiewicz (1898) used the horse-kick deaths to show his 'law of small numbers'. With 122 deaths in 200 corps-years, λ = 0.61, and the expected numbers of corps-years with 0, 1, 2, 3 and 4 deaths are 108.7, 66.3, 20.2, 4.1 and 0.6, against 109, 65, 22, 3 and 1 observed. The same law fits calls to a call centre, radioactive decays and typing errors.\n\nReferences: Bortkiewicz, L. von (1898). Das Gesetz der kleinen Zahlen. Teubner, Leipzig; Preece, D. A., Ross, G. J. S., & Kirby, S. P. J. (1988). Bortkewitsch's horse-kicks and the generalised linear model. The Statistician, 37(3), 313–318; Rice, J. A. (2007). Mathematical Statistics and Data Analysis (3rd ed.), ch. 2.1. Duxbury\n\nData: Bortkiewicz (1898), counts of corps-years; public domain.",
  "theory": "The Poisson distribution describes counts of rare, independent events in a fixed time or space: P(k) = e^−λ λ^k / k!. Its mean and variance are both λ.\n\nBortkiewicz (1898) used the horse-kick deaths to show his 'law of small numbers'. With 122 deaths in 200 corps-years, λ = 0.61, and the expected numbers of corps-years with 0, 1, 2, 3 and 4 deaths are 108.7, 66.3, 20.2, 4.1 and 0.6, against 109, 65, 22, 3 and 1 observed. The same law fits calls to a call centre, radioactive decays and typing errors.",
  "references": [
   "Bortkiewicz, L. von (1898). Das Gesetz der kleinen Zahlen. Teubner, Leipzig",
   "Preece, D. A., Ross, G. J. S., & Kirby, S. P. J. (1988). Bortkewitsch's horse-kicks and the generalised linear model. The Statistician, 37(3), 313–318",
   "Rice, J. A. (2007). Mathematical Statistics and Data Analysis (3rd ed.), ch. 2.1. Duxbury"
  ],
  "exercises": [
   "Check that λ = 122/200 = 0.61. How close are observed and expected counts?",
   "Is the chi-square (5 classes, 3 degrees of freedom after estimating λ) small enough to accept the Poisson model?",
   "Compute the variance of the deaths per corps-year. Is it close to the mean, as the Poisson model says?"
  ],
  "data": "Bortkiewicz (1898), counts of corps-years; public domain."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "average",
    "label": "Average number of deaths per corps per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "average"
     },
     "column": "value"
    },
    "min": 0.1,
    "max": 3,
    "step": 0.01,
    "unit": "deaths",
    "note": "Start value 0.61."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Killed by a horse\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn twenty years, in ten corps of the Prussian army, {{fit.deaths | decimals 0 | thousands}} soldiers were kicked to death by a horse. Some corps had two or even four deaths in a year. A dangerous stable, bad officers? In 1898 Ladislaus von Bortkiewicz showed that pure chance gives exactly this picture.\n\n**What you learn here:** what chance looks like with rare events, and when you should start to worry."
   },
   {
    "type": "chart",
    "step": "c_fit"
   },
   {
    "type": "text",
    "text": "Blue is what the army counted: 109 times a year without a death, 65 times one, and once four. Orange is what the formula says if every death is pure bad luck."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nThere are thousands of soldiers and horses. Each one has a tiny chance of an accident on a day, and one accident has nothing to do with the next. Then you only need to know **one** number: the average. The rest follows from the **Poisson distribution**:\n\n**chance of k deaths = e^(−average) × average^k ÷ k!**\n\nThe average is 122 ÷ 200 = 0.61 per corps per year. For no deaths the formula gives 54%, so about 109 of the 200. That is what was counted. The **chi-square** adds up how far counted and expected are apart: the lower, the better."
   },
   {
    "type": "text",
    "text": "## Find the average yourself\n\nPredict first, then move the sliders.\n\n1. Move the slider until orange and blue fit best and chi-square is lowest. Which average do you find?\n2. Set it to 1.22, twice as dangerous. In how many years is there still no death at all?\n3. Set it to 0.2. How often does a corps have two deaths or more, by chance alone?"
   },
   {
    "type": "sliders",
    "text": "**Chi-square (lower fits better):** {{own_s.chi | decimals 1 | thousands}}, with your choices **{{own_s.chi | choices | decimals 1 | thousands}}**\n\n**A year without a death:** {{later.none | percent | decimals 0 | thousands}}, with your choices **{{later.none | choices | percent | decimals 0 | thousands}}**\n\n**Two deaths or more:** {{later.two | percent | decimals 0 | thousands}}, with your choices **{{later.two | choices | percent | decimals 0 | thousands}}**\n\n**Four or more:** {{later.four | percent | decimals 1 | thousands}}, with your choices **{{later.four | choices | percent | decimals 1 | thousands}}**"
   },
   {
    "type": "chart",
    "step": "c_fit"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nOne number, the average, gives the whole picture. Four deaths in one year looks like a scandal, but with 200 corps-years it is bound to happen now and then: about 0.4% of the time. So a cluster on its own proves nothing. Only when there are **more** clusters than Poisson expects, there is something to look for."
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
    "text": "## Work it out yourself\n\n1. **By hand:** a website gets 2 messages an hour. What is the chance of an hour without one? *(e^(−2) = 14%.)*\n2. **By hand:** a team scores 1.5 goals per match. In what part of the matches does it not score? *(e^(−1.5) = 22%.)*\n3. **Do it:** count the goals per match of a whole football season. Work out the average and draw both charts. Does it fit?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nBortkiewicz had 14 corps. He left out four because they were made up differently from the rest. The model treats every corps and every year as the same."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- von Bortkiewicz, L. (1898). *Das Gesetz der kleinen Zahlen*. Teubner. The page with the table, [in the original and translated](https://www.york.ac.uk/depts/maths/histstat/bortkiewicz.htm), University of York.\n\n**The theory**\n\n- MacTutor, [Ladislaus Bortkiewicz](https://mathshistory.st-andrews.ac.uk/Biographies/Bortkiewicz). His life.\n- [Seeing Theory](https://seeing-theory.brown.edu/), Brown University. Probability in moving pictures.\n\n**Going further**\n\n- Preece, D. A., Ross, G. J. S., & Kirby, S. P. J. (1988). Bortkewitsch's horse-kicks and the generalised linear model. *The Statistician*, 37(3), 313–318. Were some corps more dangerous after all?"
   }
  ],
  "questions": [
   {
    "question": "How do you see that chance is enough?",
    "answer": "With a Poisson distribution the average and the variance are the same. Here they are {{facts.mean | decimals 2 | thousands}} and {{facts.variance | decimals 2 | thousands}}. If some corps were really more dangerous, the variance would be larger."
   },
   {
    "question": "Where do you meet this distribution?",
    "answer": "Calls to an emergency number, goals in a football match, typing errors on a page, radioactive decays, meteorites. Always rare, independent events, counted in a fixed time or space."
   },
   {
    "question": "When does it go wrong?",
    "answer": "When one event sets off the next. Infectious diseases come in clusters, and so do train cancellations. Then you see far more zeros and far more high numbers."
   }
  ],
  "tour": {
   "title": "Deaths by horse kicks in the Prussian army: a short tour",
   "steps": [
    {
     "title": "Deaths by horse kicks in the Prussian army",
     "text": "Bortkiewicz counted soldiers killed by a horse kick in 10 Prussian army corps over 20 years: 200 corps-years. Most years had no death, a few had several. The counts follow the Poisson distribution almost exactly.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The Poisson distribution describes counts of rare, independent events in a fixed time or space: P(k) = e^−λ λ^k / k!. Its mean and variance are both λ.",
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
      "id": "expected"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Check that λ = 122/200 = 0.61. How close are observed and expected counts?\n2. Is the chi-square (5 classes, 3 degrees of freedom after estimating λ) small enough to accept the Poisson model?\n3. Compute the variance of the deaths per corps-year. Is it close to the mean, as the Poisson model says?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "fit.data"
 }
}
