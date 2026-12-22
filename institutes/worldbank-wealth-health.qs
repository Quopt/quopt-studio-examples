{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "worldbank-wealth-health",
 "title": "World Bank: can money buy years of life?",
 "version": 1,
 "field": "institutes",
 "description": "Three World Bank indicators for every country: income per person, life expectancy and population. The famous bubble chart of Hans Rosling, made from live data, with a world map and sixty years of progress in six countries.",
 "assistant": {
  "main_result": "log.data"
 },
 "data": {
  "income": {
   "title": "GDP per person, purchasing power parity, World Bank",
   "worldbank": {
    "indicator": "NY.GDP.PCAP.PP.KD",
    "start": "2023",
    "end": "2023"
   },
   "source": "https://api.worldbank.org/v2/country/all/indicator/NY.GDP.PCAP.PP.KD?format=json&per_page=20000&date=2023:2023#worldbank",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: World Bank",
   "description": "Gross domestic product per person in constant international dollars, all countries, 2023.",
   "definition": {
    "measure": "GDP per capita, PPP",
    "unit": "constant 2021 international $",
    "method": "National accounts, International Comparison Program",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "life": {
   "title": "Life expectancy at birth, World Bank",
   "worldbank": {
    "indicator": "SP.DYN.LE00.IN",
    "start": "2023",
    "end": "2023"
   },
   "source": "https://api.worldbank.org/v2/country/all/indicator/SP.DYN.LE00.IN?format=json&per_page=20000&date=2023:2023#worldbank",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: World Bank",
   "description": "Life expectancy at birth, women and men together, all countries, 2023.",
   "definition": {
    "measure": "Life expectancy at birth",
    "unit": "years",
    "method": "UN World Population Prospects, national statistics",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "people": {
   "title": "Population, World Bank",
   "worldbank": {
    "indicator": "SP.POP.TOTL",
    "start": "2023",
    "end": "2023"
   },
   "source": "https://api.worldbank.org/v2/country/all/indicator/SP.POP.TOTL?format=json&per_page=20000&date=2023:2023#worldbank",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: World Bank",
   "description": "Total population, all countries, 2023.",
   "definition": {
    "measure": "Population",
    "unit": "persons",
    "method": "UN World Population Prospects, censuses",
    "frequency": "annual",
    "coverage": "world"
   }
  },
  "history": {
   "title": "Life expectancy since 1960 in six countries, World Bank",
   "worldbank": {
    "indicator": "SP.DYN.LE00.IN",
    "countries": [
     "JPN",
     "NLD",
     "USA",
     "CHN",
     "IND",
     "NGA"
    ],
    "start": "1960",
    "end": "2024"
   },
   "source": "https://api.worldbank.org/v2/country/JPN;NLD;USA;CHN;IND;NGA/indicator/SP.DYN.LE00.IN?format=json&per_page=20000&date=1960:2024#worldbank",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: World Bank",
   "description": "Life expectancy at birth since 1960 in Japan, the Netherlands, the United States, China, India and Nigeria.",
   "definition": {
    "measure": "Life expectancy at birth",
    "unit": "years",
    "method": "UN World Population Prospects, national statistics",
    "frequency": "annual",
    "coverage": "world"
   }
  }
 },
 "variants": {},
 "scenarios": {},
 "pipeline": {
  "schema_version": "1.0",
  "id": "worldbank-wealth-health",
  "title": "World Bank: can money buy years of life?",
  "steps": [
   {
    "id": "income",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Income per person",
    "params": {
     "data": "income",
     "columns": [
      "ref_area",
      "country",
      "region",
      "is_aggregate",
      "value"
     ]
    }
   },
   {
    "id": "lands",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Countries only",
    "inputs": {
     "data": "income.data"
    },
    "params": {
     "where": [
      {
       "column": "is_aggregate",
       "op": "==",
       "value": 0
      },
      {
       "column": "value",
       "op": "not_missing"
      }
     ],
     "columns": []
    }
   },
   {
    "id": "life",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Life expectancy",
    "params": {
     "data": "life",
     "columns": [
      "ref_area",
      "value"
     ]
    }
   },
   {
    "id": "people",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Population",
    "params": {
     "data": "people",
     "columns": [
      "ref_area",
      "value"
     ]
    }
   },
   {
    "id": "two",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Income and life expectancy",
    "inputs": {
     "left": "lands.data",
     "right": "life.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "ref_area"
     ],
     "suffix": "_life"
    }
   },
   {
    "id": "three",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the population",
    "inputs": {
     "left": "two.data",
     "right": "people.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "ref_area"
     ],
     "suffix": "_people"
    }
   },
   {
    "id": "named",
    "module": "data.select",
    "version": "1.0.0",
    "title": "Readable names",
    "inputs": {
     "data": "three.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "ref_area",
       "rename": ""
      },
      {
       "column": "country",
       "rename": ""
      },
      {
       "column": "region",
       "rename": ""
      },
      {
       "column": "value",
       "rename": "income"
      },
      {
       "column": "value_life",
       "rename": "life_expectancy"
      },
      {
       "column": "value_people",
       "rename": "population"
      }
     ]
    }
   },
   {
    "id": "log",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Income on a log scale",
    "inputs": {
     "data": "named.data"
    },
    "params": {
     "name": "income_log10",
     "expr": "round(log10(income), 3)"
    }
   },
   {
    "id": "c_bubble",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Wealth and health",
    "inputs": {
     "data": "log.data"
    },
    "params": {
     "x": "income_log10",
     "primary": [
      "life_expectancy"
     ],
     "type": "bubble",
     "size": "population",
     "title": "Income per person (log10 of dollars, across) and life expectancy (years, up), 2023; bubbles: population"
    }
   },
   {
    "id": "map",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Map of the world",
    "inputs": {
     "data": "log.data"
    },
    "params": {
     "region": "ref_area",
     "value": "life_expectancy",
     "level": "country",
     "area": "world",
     "classes": "quantiles",
     "n_classes": 7,
     "title": "Life expectancy at birth, years, 2023"
    }
   },
   {
    "id": "relation",
    "module": "stats.linear_regression",
    "version": "1.0.0",
    "title": "How many years go with ten times the income?",
    "inputs": {
     "data": "log.data"
    },
    "params": {
     "dependent": "life_expectancy",
     "predictors": [
      "income_log10"
     ]
    }
   },
   {
    "id": "regions",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Average per region",
    "inputs": {
     "data": "log.data"
    },
    "params": {
     "group_by": [
      "region"
     ],
     "aggregates": [
      {
       "fn": "mean",
       "column": "life_expectancy",
       "name": "life_expectancy"
      }
     ],
     "weight": "population"
    }
   },
   {
    "id": "regions_short",
    "module": "data.recode",
    "version": "1.0.0",
    "title": "Short names",
    "inputs": {
     "data": "regions.data"
    },
    "params": {
     "column": "region",
     "into": "area",
     "mapping": [
      {
       "from": "Europe & Central Asia",
       "to": "Europe"
      },
      {
       "from": "East Asia & Pacific",
       "to": "East Asia"
      },
      {
       "from": "Latin America & Caribbean",
       "to": "Latin America"
      },
      {
       "from": "Middle East, North Africa, Afghanistan & Pakistan",
       "to": "Middle East"
      },
      {
       "from": "Sub-Saharan Africa",
       "to": "Sub-Sahara"
      }
     ]
    }
   },
   {
    "id": "regions_sorted",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "From high to low",
    "inputs": {
     "data": "regions_short.data"
    },
    "params": {
     "order_by": "life_expectancy",
     "n": 12,
     "largest": true
    }
   },
   {
    "id": "c_regions",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Per region",
    "inputs": {
     "data": "regions_sorted.data"
    },
    "params": {
     "x": "area",
     "primary": [
      "life_expectancy"
     ],
     "type": "bar",
     "title": "Life expectancy per region, years, weighted by population, 2023"
    }
   },
   {
    "id": "history",
    "module": "io.csv_source",
    "version": "1.0.1",
    "title": "Life expectancy since 1960",
    "params": {
     "data": "history",
     "columns": [
      "country",
      "year",
      "value"
     ]
    }
   },
   {
    "id": "history_wide",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "A column per country",
    "inputs": {
     "data": "history.data"
    },
    "params": {
     "rows": [
      "year"
     ],
     "key": "country",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "history_sorted",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order of time",
    "inputs": {
     "data": "history_wide.data"
    },
    "params": {
     "by": [
      {
       "column": "year"
      }
     ]
    }
   },
   {
    "id": "c_time",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Since 1960",
    "inputs": {
     "data": "history_sorted.data"
    },
    "params": {
     "x": "year",
     "primary": [
      "Japan",
      "Netherlands",
      "United States",
      "China",
      "India",
      "Nigeria"
     ],
     "type": "lines",
     "title": "Life expectancy at birth since 1960, years"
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
       "step": "c_bubble",
       "width": 2,
       "caption": "Income per person (log10 of dollars, across) and life expectancy (years, up), 2023; bubbles: population"
      },
      {
       "step": "map",
       "width": 2,
       "caption": "Life expectancy at birth, years, 2023"
      },
      {
       "step": "c_time",
       "width": 1,
       "caption": "Life expectancy at birth since 1960, years"
      },
      {
       "step": "c_regions",
       "width": 1,
       "caption": "Life expectancy per region, years, weighted by population, 2023"
      }
     ],
     "columns": 2,
     "title": "Can money buy years of life?"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Samuel Preston drew this curve in 1975: people in richer countries live longer, but the gain levels off. The first thousands of dollars bring clean water, vaccines and food; after that each extra year costs more and more. On a logarithmic scale of income the curve becomes almost a straight line, and the regression gives its slope: how many years go with an income ten times as high: about twelve in 2023.\n\nThe points off the line are the interesting ones. Some countries live long on little money, others die early in spite of their wealth. Preston also showed that the whole curve moved up over time: health improved at the same income, through knowledge and medicine.\n\nThe arrow can point both ways: healthy people also earn more. And an average hides how income and health are divided within a country.\n\nThe regions are those of the World Bank, with short names: Europe includes Central Asia, East Asia the Pacific, Latin America the Caribbean, and the Middle East North Africa, Afghanistan and Pakistan.\n\nReferences: World Bank, World Development Indicators: NY.GDP.PCAP.PP.KD, SP.DYN.LE00.IN, SP.POP.TOTL; Preston, S. H. (1975). The changing relation between mortality and level of economic development. Population Studies, 29(2), 231–248; Rosling, H., Rosling, O., & Rosling Rönnlund, A. (2018). Factfulness. Flatiron Books\n\nData: Read live from the World Bank when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. All indicators: CC BY 4.0, source World Bank. Map: Natural Earth (public domain).",
  "theory": "Samuel Preston drew this curve in 1975: people in richer countries live longer, but the gain levels off. The first thousands of dollars bring clean water, vaccines and food; after that each extra year costs more and more. On a logarithmic scale of income the curve becomes almost a straight line, and the regression gives its slope: how many years go with an income ten times as high: about twelve in 2023.\n\nThe points off the line are the interesting ones. Some countries live long on little money, others die early in spite of their wealth. Preston also showed that the whole curve moved up over time: health improved at the same income, through knowledge and medicine.\n\nThe arrow can point both ways: healthy people also earn more. And an average hides how income and health are divided within a country.\n\nThe regions are those of the World Bank, with short names: Europe includes Central Asia, East Asia the Pacific, Latin America the Caribbean, and the Middle East North Africa, Afghanistan and Pakistan.",
  "references": [
   "World Bank, World Development Indicators: NY.GDP.PCAP.PP.KD, SP.DYN.LE00.IN, SP.POP.TOTL",
   "Preston, S. H. (1975). The changing relation between mortality and level of economic development. Population Studies, 29(2), 231–248",
   "Rosling, H., Rosling, O., & Rosling Rönnlund, A. (2018). Factfulness. Flatiron Books"
  ],
  "exercises": [
   "Which countries lie far above the line, and which far below?",
   "Why does the line of China start so low in 1960, below India and Nigeria, and jump seventeen years in two years?",
   "Change the year of the three tables to 1990: did the line move up since then?"
  ],
  "data": "Read live from the World Bank when the model runs; nothing is stored in the model file. Tables, codes and licences checked on 2026-12-22. All indicators: CC BY 4.0, source World Bank. Map: Natural Earth (public domain)."
 },
 "notebook": {
  "cells": [],
  "tour": {
   "title": "World Bank: can money buy years of life?: a short tour",
   "steps": [
    {
     "title": "World Bank: can money buy years of life?",
     "text": "Three World Bank indicators for every country: income per person, life expectancy and population. The famous bubble chart of Hans Rosling, made from live data, with a world map and sixty years of progress in six countries.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Samuel Preston drew this curve in 1975: people in richer countries live longer, but the gain levels off. The first thousands of dollars bring clean water, vaccines and food; after that each extra year costs more and more. On a logarithmic scale of income the curve becomes almost a straight line, and the regression gives its slope: how many years go with an income ten times as high: about twelve in 2023.",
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
      "id": "relation"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Which countries lie far above the line, and which far below?\n2. Why does the line of China start so low in 1960, below India and Nigeria, and jump seventeen years in two years?\n3. Change the year of the three tables to 1990: did the line move up since then?"
    }
   ]
  }
 }
}
