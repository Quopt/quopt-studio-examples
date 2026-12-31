{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "dst-denmark-since-1901",
 "title": "Denmark since 1901: a century of family life",
 "version": 1,
 "field": "institutes",
 "description": "Statistics Denmark keeps one table with births, deaths, marriages, divorces and migration for every year since 1901. Together with the population by origin it tells how a country changed: infant deaths almost vanished, marriage became a choice, and newcomers arrived. This example was made with AI. It is for educational purposes only.",
 "assistant": {
  "main_result": "split.data"
 },
 "data": {
  "vital": {
   "title": "Births, deaths, marriages and migration since 1901, Statistics Denmark (HISB3)",
   "jsonstat": {
    "office": "DST",
    "table": "HISB3",
    "filter": {
     "BEVÆGELSE": [
      "*"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://api.statbank.dk/v1/data/HISB3/JSONSTAT?lang=en&BEV%C3%86GELSE=*&Tid=*#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Denmark",
   "description": "Summary vital statistics for every year since 1901: numbers and rates.",
   "definition": {
    "measure": "Vital statistics",
    "unit": "numbers, and rates per 1,000 births or 10,000 inhabitants",
    "method": "Registers",
    "frequency": "annual",
    "coverage": "Denmark"
   }
  },
  "origin": {
   "title": "Population by origin since 1980, Statistics Denmark (FOLK2)",
   "jsonstat": {
    "office": "DST",
    "table": "FOLK2",
    "filter": {
     "HERKOMST": [
      "*"
     ],
     "Tid": [
      "*"
     ]
    }
   },
   "source": "https://api.statbank.dk/v1/data/FOLK2/JSONSTAT?lang=en&HERKOMST=*&Tid=*#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: Statistics Denmark",
   "description": "Population on 1 January: persons of Danish origin, immigrants and descendants.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "method": "Population register",
    "frequency": "annual, 1 January",
    "coverage": "Denmark"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "The year you travel to.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "year_no",
      0
     ],
     [
      "babies",
      1000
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
  "id": "dst-denmark-since-1901",
  "title": "Denmark since 1901: a century of family life",
  "steps": [
   {
    "id": "vital",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Every year since 1901",
    "params": {
     "data": "vital",
     "columns": [
      "BEVÆGELSE",
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per measure",
    "inputs": {
     "data": "vital.data"
    },
    "params": {
     "rows": [
      "Tid"
     ],
     "key": "BEVÆGELSE",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "wide.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "Tid",
       "rename": "year"
      },
      {
       "column": "LEV",
       "rename": "births_per_10000"
      },
      {
       "column": "DØD",
       "rename": "deaths_per_10000"
      },
      {
       "column": "UÆF",
       "rename": "outside_marriage_per_1000"
      },
      {
       "column": "DU1",
       "rename": "infant_deaths_per_1000"
      },
      {
       "column": "VIT",
       "rename": "marriages"
      },
      {
       "column": "OSK",
       "rename": "divorces"
      },
      {
       "column": "IND",
       "rename": "immigrants"
      },
      {
       "column": "UDV",
       "rename": "emigrants"
      }
     ]
    }
   },
   {
    "id": "known",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Years with figures",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "where": [
      {
       "column": "births_per_10000",
       "op": "not_missing"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "unmarried",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Births outside marriage, %",
    "inputs": {
     "data": "known.data"
    },
    "params": {
     "name": "outside_marriage_pct",
     "expr": "outside_marriage_per_1000 / 10"
    }
   },
   {
    "id": "split",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Divorces per 100 marriages",
    "inputs": {
     "data": "unmarried.data"
    },
    "params": {
     "name": "divorces_per_100_marriages",
     "expr": "round(100 * divorces / marriages, 1)"
    }
   },
   {
    "id": "c_marry",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Marriage",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "outside_marriage_pct",
      "divorces_per_100_marriages"
     ],
     "type": "lines",
     "names": [
      {
       "column": "outside_marriage_pct",
       "name": "Born outside marriage, %"
      },
      {
       "column": "divorces_per_100_marriages",
       "name": "Divorces per 100 weddings"
      }
     ],
     "colours": [
      {
       "name": "outside_marriage_pct",
       "colour": "blue"
      },
      {
       "name": "divorces_per_100_marriages",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Children outside marriage, and divorces"
    }
   },
   {
    "id": "c_baby",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Per 1,000 births",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "infant_deaths_per_1000"
     ],
     "type": "area",
     "names": [
      {
       "column": "infant_deaths_per_1000",
       "name": "Per 1,000 births"
      }
     ],
     "colours": [
      {
       "name": "infant_deaths_per_1000",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Babies who die in their first year, per 1,000"
    }
   },
   {
    "id": "per_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Per 1,000 inhabitants",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "name": "born",
     "expr": "births_per_10000 / 10"
    }
   },
   {
    "id": "per",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Per 1,000 inhabitants",
    "inputs": {
     "data": "per_1.data"
    },
    "params": {
     "name": "died",
     "expr": "deaths_per_10000 / 10"
    }
   },
   {
    "id": "c_life",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Births and deaths",
    "inputs": {
     "data": "per.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "born",
      "died"
     ],
     "type": "lines",
     "names": [
      {
       "column": "born",
       "name": "Births"
      },
      {
       "column": "died",
       "name": "Deaths"
      }
     ],
     "colours": [
      {
       "name": "born",
       "colour": "blue"
      },
      {
       "name": "died",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Births and deaths per 1,000 inhabitants"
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
    "id": "trip_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "split.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "trip_m_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year you travel to",
    "inputs": {
     "data": "trip_j.data"
    },
    "params": {
     "name": "at",
     "expr": "1 if year == 1901 + year_no else 0 / 0"
    }
   },
   {
    "id": "trip_m_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year you travel to",
    "inputs": {
     "data": "trip_m_1.data"
    },
    "params": {
     "name": "b",
     "expr": "births_per_10000 / 10 * at"
    }
   },
   {
    "id": "trip_m_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year you travel to",
    "inputs": {
     "data": "trip_m_2.data"
    },
    "params": {
     "name": "d",
     "expr": "deaths_per_10000 / 10 * at"
    }
   },
   {
    "id": "trip_m_4",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year you travel to",
    "inputs": {
     "data": "trip_m_3.data"
    },
    "params": {
     "name": "i",
     "expr": "infant_deaths_per_1000 * at"
    }
   },
   {
    "id": "trip_m_5",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year you travel to",
    "inputs": {
     "data": "trip_m_4.data"
    },
    "params": {
     "name": "o",
     "expr": "outside_marriage_pct * at"
    }
   },
   {
    "id": "trip_m_6",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year you travel to",
    "inputs": {
     "data": "trip_m_5.data"
    },
    "params": {
     "name": "v",
     "expr": "divorces_per_100_marriages * at"
    }
   },
   {
    "id": "trip_m_7",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year you travel to",
    "inputs": {
     "data": "trip_m_6.data"
    },
    "params": {
     "name": "lost",
     "expr": "infant_deaths_per_1000 / 1000 * babies * at"
    }
   },
   {
    "id": "trip_m",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The year you travel to",
    "inputs": {
     "data": "trip_m_7.data"
    },
    "params": {
     "name": "y",
     "expr": "year * at"
    }
   },
   {
    "id": "trip",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "That year in one row",
    "inputs": {
     "data": "trip_m.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "y",
       "name": "when"
      },
      {
       "fn": "max",
       "column": "b",
       "name": "born"
      },
      {
       "fn": "max",
       "column": "d",
       "name": "died"
      },
      {
       "fn": "max",
       "column": "i",
       "name": "infant"
      },
      {
       "fn": "max",
       "column": "o",
       "name": "outside"
      },
      {
       "fn": "max",
       "column": "v",
       "name": "divorce"
      },
      {
       "fn": "max",
       "column": "lost",
       "name": "lost"
      }
     ]
    }
   },
   {
    "id": "tnow",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "t01",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "In 1901",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "where": [
      {
       "column": "year",
       "op": "==",
       "value": 1901
      }
     ]
    }
   },
   {
    "id": "c_vital",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Births and deaths",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "births_per_10000",
      "deaths_per_10000"
     ],
     "type": "lines",
     "title": "Births and deaths per 10,000 inhabitants"
    }
   },
   {
    "id": "c_infant",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Infant deaths",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "infant_deaths_per_1000"
     ],
     "type": "area",
     "title": "Children who die in their first year, per 1,000 births"
    }
   },
   {
    "id": "c_family",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Marriage as a choice",
    "inputs": {
     "data": "split.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "outside_marriage_pct",
      "divorces_per_100_marriages"
     ],
     "type": "lines",
     "title": "Births outside marriage (%) and divorces per 100 marriages of the same year"
    }
   },
   {
    "id": "origin",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Population by origin",
    "params": {
     "data": "origin",
     "columns": [
      "HERKOMST_title",
      "Tid",
      "value"
     ]
    }
   },
   {
    "id": "origin_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per group",
    "inputs": {
     "data": "origin.data"
    },
    "params": {
     "rows": [
      "Tid"
     ],
     "key": "HERKOMST_title",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "origin_named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "origin_wide.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "Tid",
       "rename": "year"
      },
      {
       "column": "Persons of Danish origin",
       "rename": "danish_origin"
      },
      {
       "column": "Immigrants",
       "rename": "immigrants"
      },
      {
       "column": "Descendant",
       "rename": "descendants"
      }
     ]
    }
   },
   {
    "id": "imm",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Immigrants, %",
    "inputs": {
     "data": "origin_named.data"
    },
    "params": {
     "name": "immigrants_pct",
     "expr": "round(100 * immigrants / (danish_origin + immigrants + descendants), 1)"
    }
   },
   {
    "id": "desc",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Descendants, %",
    "inputs": {
     "data": "imm.data"
    },
    "params": {
     "name": "descendants_pct",
     "expr": "round(100 * descendants / (danish_origin + immigrants + descendants), 1)"
    }
   },
   {
    "id": "c_from",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Origin",
    "inputs": {
     "data": "desc.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "immigrants_pct",
      "descendants_pct"
     ],
     "type": "stacked_area",
     "names": [
      {
       "column": "immigrants_pct",
       "name": "Immigrants"
      },
      {
       "column": "descendants_pct",
       "name": "Their children"
      }
     ],
     "colours": [
      {
       "name": "immigrants_pct",
       "colour": "blue"
      },
      {
       "name": "descendants_pct",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Immigrants and their children, % of the population"
    }
   },
   {
    "id": "o_now",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "desc.data"
    },
    "params": {
     "order_by": "year",
     "n": 1
    }
   },
   {
    "id": "c_origin",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Newcomers",
    "inputs": {
     "data": "desc.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "immigrants_pct",
      "descendants_pct"
     ],
     "type": "stacked_area",
     "title": "Immigrants and their descendants, % of the population"
    }
   },
   {
    "id": "page",
    "module": "viz.dashboard",
    "version": "1.0.0",
    "title": "All on one page",
    "params": {
     "items": [
      {
       "step": "c_vital",
       "width": 2,
       "caption": "Births and deaths per 10,000 inhabitants"
      },
      {
       "step": "c_infant",
       "width": 1,
       "caption": "Children who die in their first year, per 1,000 births"
      },
      {
       "step": "c_family",
       "width": 1,
       "caption": "Births outside marriage (%) and divorces per 100 marriages of the same year"
      },
      {
       "step": "c_origin",
       "width": 2,
       "caption": "Immigrants and their descendants, % of the population"
      }
     ],
     "columns": 2,
     "title": "Denmark since 1901"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Long series are the treasure of the Nordic offices. In one table you see the great changes of the twentieth century follow each other: the fall of infant mortality through hygiene, food and care; the decline of births, with a dip in the 1930s and a boom in the 1940s; and from the late 1960s the change that demographers call the second demographic transition: fewer marriages, more divorces, and children whose parents are not married.\n\nWatch the measures. A rate per 10,000 inhabitants depends on the age of the population: today's death rate is about what it was in 1950 although people live much longer, because there are more old people. And divorces per 100 marriages of the same year is a rough indicator, because the couples that divorce this year married in other years. The table counts migration from 1928; the zeros before that year mean not counted.\n\nReferences: Statistics Denmark, HISB3, Summary vital statistics by movement; Statistics Denmark, FOLK2, Population 1 January by sex, age, ancestry, country of origin and citizenship; van de Kaa, D. J. (1987). Europe's second demographic transition. Population Bulletin, 42(1), 1–59\n\nData: Read live from Statistics Denmark when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source Statistics Denmark; percentages are own calculations based on data from Statistics Denmark.",
  "theory": "Long series are the treasure of the Nordic offices. In one table you see the great changes of the twentieth century follow each other: the fall of infant mortality through hygiene, food and care; the decline of births, with a dip in the 1930s and a boom in the 1940s; and from the late 1960s the change that demographers call the second demographic transition: fewer marriages, more divorces, and children whose parents are not married.\n\nWatch the measures. A rate per 10,000 inhabitants depends on the age of the population: today's death rate is about what it was in 1950 although people live much longer, because there are more old people. And divorces per 100 marriages of the same year is a rough indicator, because the couples that divorce this year married in other years. The table counts migration from 1928; the zeros before that year mean not counted.",
  "references": [
   "Statistics Denmark, HISB3, Summary vital statistics by movement",
   "Statistics Denmark, FOLK2, Population 1 January by sex, age, ancestry, country of origin and citizenship",
   "van de Kaa, D. J. (1987). Europe's second demographic transition. Population Bulletin, 42(1), 1–59"
  ],
  "exercises": [
   "The Spanish flu came in 1918. Can you find it in the yearly death rate, and what does that tell you?",
   "In which decade did births outside marriage rise fastest, and what has happened since?",
   "In which years did more people leave Denmark than arrive?"
  ],
  "data": "Read live from Statistics Denmark when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. Both tables: CC BY 4.0, source Statistics Denmark; percentages are own calculations based on data from Statistics Denmark."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "year_no",
    "label": "Years after 1901",
    "cell": {
     "data": "choices",
     "row": {
      "name": "year_no"
     },
     "column": "value"
    },
    "min": 0,
    "max": 124,
    "step": 1,
    "unit": "years",
    "note": "Start value 0: the year 1901. 74 is 1975."
   },
   {
    "id": "babies",
    "label": "Babies born in your town that year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "babies"
     },
     "column": "value"
    },
    "min": 100,
    "max": 5000,
    "step": 100,
    "unit": "",
    "note": "Start value 1,000."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Travel through a century of families\n\n*This example was made with AI. It is for educational purposes only.*\n\nOf every 1,000 babies born in Denmark in 1901, {{t01.infant_deaths_per_1000 | decimals 0 | thousands}} died before their first birthday. Now it is about {{tnow.infant_deaths_per_1000 | decimals 0 | thousands}}. One table with one row per year tells how a whole society changed. Climb into the time machine.\n\n**What you learn here:** how to read long series, what a rate is, and how the family changed in a hundred years."
   },
   {
    "type": "chart",
    "step": "c_life"
   },
   {
    "type": "text",
    "text": "Births fall, with two exceptions: the 1940s and the 1960s. The space between the two lines is the growth of the population. In recent years it has almost closed."
   },
   {
    "type": "chart",
    "step": "c_baby"
   },
   {
    "type": "text",
    "text": "The most beautiful line of the twentieth century. Clean water, better food, midwives, and later vaccines and antibiotics."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nAll figures are **rates**: not the number of births, but the number per 1,000 inhabitants. Only then can you compare 1901, with 2.5 million Danes, with now, with 6 million.\n\nBe careful, because a rate has pitfalls:\n\n- **The death rate** has hardly changed since 1950, although people live much longer. That is because there are more old people now.\n- **Divorces per 100 weddings** compares couples of different years. Whoever divorces now married long ago. If few people marry in one year, the figure jumps, as it did around 2020."
   },
   {
    "type": "text",
    "text": "## The time machine\n\nPredict first, then move the sliders.\n\n1. Travel to the year you were born, and to the years your parents and grandparents were born. What has changed most?\n2. In which year were for the first time more people dying than being born?\n3. Look for the ten years in which births outside marriage rose fastest. What was going on in society?"
   },
   {
    "type": "sliders",
    "text": "**You are in:** {{trip.when | decimals 0}}, with your choices **{{trip.when | choices | decimals 0}}**\n\n**Births per 1,000 inhabitants:** {{trip.born | decimals 1 | thousands}}, with your choices **{{trip.born | choices | decimals 1 | thousands}}**\n\n**Deaths per 1,000 inhabitants:** {{trip.died | decimals 1 | thousands}}, with your choices **{{trip.died | choices | decimals 1 | thousands}}**\n\n**Babies in your town who do not reach their first birthday:** {{trip.lost | decimals 0 | thousands}}, with your choices **{{trip.lost | choices | decimals 0 | thousands}}**\n\n**Born outside marriage:** {{trip.outside | decimals 0 | thousands}}%, with your choices **{{trip.outside | choices | decimals 0 | thousands}}%**\n\n**Divorces per 100 weddings:** {{trip.divorce | decimals 0 | thousands}}, with your choices **{{trip.divorce | choices | decimals 0 | thousands}}**"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThree changes follow each other. First children stopped dying. Then people had fewer children. And from about 1968 marriage became a choice: within fifteen years births outside marriage went from 1 in 10 to 4 in 10. Demographers call that last change the *second demographic transition*."
   },
   {
    "type": "chart",
    "step": "c_marry"
   },
   {
    "type": "chart",
    "step": "c_from"
   },
   {
    "type": "text",
    "text": "And a fourth change since 1980: immigrants and their children together are now {{o_now.immigrants_pct | decimals 0 | thousands}} + {{o_now.descendants_pct | decimals 0 | thousands}}% of the population."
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
    "text": "## Work it out yourself\n\n1. **By hand:** 12 births and 9 deaths per 1,000 inhabitants. How much does a country of 6 million grow by this? *(18,000 people a year.)*\n2. **By hand:** 134 out of 1,000 babies died. What percentage is that? *(13.4%.)*\n3. **Ask:** let the oldest person you know tell how many brothers and sisters they had, and how many children they have."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThese are averages for the whole country. Around 1901 many more babies died in poor families and in the cities than elsewhere. The table does not show that."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Statistics Denmark, tables HISB3 (since 1901) and FOLK2 (origin, since 1980), CC BY 4.0.\n\n**The theory**\n\n- Lesthaeghe, R. (2014). [The second demographic transition: a concise overview](https://pmc.ncbi.nlm.nih.gov/articles/PMC4280616). *PNAS*, 111(51), 18112–18115.\n- Our World in Data, [Demographic transition](https://ourworldindata.org/demographic-transition). The first one.\n\n**Going further**\n\n- Statistics Denmark, [Fertility](https://www.dst.dk/en/Statistik/emner/borgere/befolkning/fertilitet?embed=true). The latest figures.\n- The example 'Fewer children die, and then?': the same change in other countries."
   }
  ],
  "questions": [
   {
    "question": "Where is the Spanish flu of 1918?",
    "answer": "Hardly visible in the death rate over a whole year. It struck mainly in the autumn and among young adults, and Denmark was hit less hard than many countries. A yearly figure smooths out short disasters."
   },
   {
    "question": "Why so many babies in the middle of the war?",
    "answer": "That happened in more countries. The economic crisis was over, people married more and younger, and after 1933 Denmark had good social support."
   },
   {
    "question": "Are parents outside marriage single?",
    "answer": "Usually not. In Denmark most of them live together. The figure is about the wedding, not about the relationship."
   }
  ],
  "tour": {
   "title": "Denmark since 1901: a century of family life: a short tour",
   "steps": [
    {
     "title": "Denmark since 1901: a century of family life",
     "text": "Statistics Denmark keeps one table with births, deaths, marriages, divorces and migration for every year since 1901. Together with the population by origin it tells how a country changed: infant deaths almost vanished, marriage became a choice, and newcomers arrived.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Long series are the treasure of the Nordic offices. In one table you see the great changes of the twentieth century follow each other: the fall of infant mortality through hygiene, food and care; the decline of births, with a dip in the 1930s and a boom in the 1940s; and from the late 1960s the change that demographers call the second demographic transition: fewer marriages, more divorces, and children whose parents are not married.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "Run it",
     "text": "Press Run. The result lands in the notebook as a cell with tables and charts.",
     "action": "run"
    },
    {
     "title": "All on one page",
     "text": "Open the last step of the pipeline, All on one page: the charts of this example together, with the map if it has one.",
     "action": "goto",
     "goto": "#pipeline"
    },
    {
     "title": "What the main step does",
     "text": "Every step has a page with its theory (ⓘ). The assistant explains the step in this model.",
     "action": "ask",
     "ask": "What does this step do?",
     "object": {
      "type": "step",
      "id": "split"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. The Spanish flu came in 1918. Can you find it in the yearly death rate, and what does that tell you?\n2. In which decade did births outside marriage rise fastest, and what has happened since?\n3. In which years did more people leave Denmark than arrive?"
    }
   ]
  }
 }
}
