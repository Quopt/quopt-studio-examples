{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "worldbank-wealth-health",
 "title": "World Bank: can money buy years of life?",
 "version": 1,
 "field": "institutes",
 "description": "Three World Bank indicators for every country: income per person, life expectancy and population. The famous bubble chart of Hans Rosling, made from live data, with a world map and sixty years of progress in six countries. This example was made with AI. It is for educational purposes only.",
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
  },
  "choices": {
   "title": "Your choices",
   "description": "Your own country.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "income",
      8000
     ],
     [
      "extra",
      1000
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "money": {
   "title": "Incomes",
   "description": "The values of income_x along the curve. One row per value.",
   "embedded": {
    "columns": [
     "income_x"
    ],
    "rows": [
     [
      500
     ],
     [
      1000
     ],
     [
      1500
     ],
     [
      2000
     ],
     [
      2500
     ],
     [
      3000
     ],
     [
      3500
     ],
     [
      4000
     ],
     [
      4500
     ],
     [
      5000
     ],
     [
      5500
     ],
     [
      6000
     ],
     [
      6500
     ],
     [
      7000
     ],
     [
      7500
     ],
     [
      8000
     ],
     [
      8500
     ],
     [
      9000
     ],
     [
      9500
     ],
     [
      10000
     ],
     [
      10500
     ],
     [
      11000
     ],
     [
      11500
     ],
     [
      12000
     ],
     [
      12500
     ],
     [
      13000
     ],
     [
      13500
     ],
     [
      14000
     ],
     [
      14500
     ],
     [
      15000
     ],
     [
      15500
     ],
     [
      16000
     ],
     [
      16500
     ],
     [
      17000
     ],
     [
      17500
     ],
     [
      18000
     ],
     [
      18500
     ],
     [
      19000
     ],
     [
      19500
     ],
     [
      20000
     ],
     [
      21000
     ],
     [
      22000
     ],
     [
      23000
     ],
     [
      24000
     ],
     [
      25000
     ],
     [
      26000
     ],
     [
      27000
     ],
     [
      28000
     ],
     [
      29000
     ],
     [
      30000
     ],
     [
      31000
     ],
     [
      32000
     ],
     [
      33000
     ],
     [
      34000
     ],
     [
      35000
     ],
     [
      36000
     ],
     [
      37000
     ],
     [
      38000
     ],
     [
      39000
     ],
     [
      40000
     ],
     [
      41000
     ],
     [
      42000
     ],
     [
      43000
     ],
     [
      44000
     ],
     [
      45000
     ],
     [
      46000
     ],
     [
      47000
     ],
     [
      48000
     ],
     [
      49000
     ],
     [
      50000
     ],
     [
      51000
     ],
     [
      52000
     ],
     [
      53000
     ],
     [
      54000
     ],
     [
      55000
     ],
     [
      56000
     ],
     [
      57000
     ],
     [
      58000
     ],
     [
      59000
     ],
     [
      60000
     ],
     [
      61000
     ],
     [
      62000
     ],
     [
      63000
     ],
     [
      64000
     ],
     [
      65000
     ],
     [
      66000
     ],
     [
      67000
     ],
     [
      68000
     ],
     [
      69000
     ],
     [
      70000
     ],
     [
      71000
     ],
     [
      72000
     ],
     [
      73000
     ],
     [
      74000
     ],
     [
      75000
     ],
     [
      76000
     ],
     [
      77000
     ],
     [
      78000
     ],
     [
      79000
     ],
     [
      80000
     ],
     [
      81000
     ],
     [
      82000
     ],
     [
      83000
     ],
     [
      84000
     ],
     [
      85000
     ],
     [
      86000
     ],
     [
      87000
     ],
     [
      88000
     ],
     [
      89000
     ],
     [
      90000
     ],
     [
      91000
     ],
     [
      92000
     ],
     [
      93000
     ],
     [
      94000
     ],
     [
      95000
     ],
     [
      96000
     ],
     [
      97000
     ],
     [
      98000
     ],
     [
      99000
     ],
     [
      100000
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
  "id": "worldbank-wealth-health",
  "title": "World Bank: can money buy years of life?",
  "steps": [
   {
    "id": "money",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Incomes",
    "params": {
     "data": "money"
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
    "id": "map_l",
    "module": "viz.map",
    "version": "1.0.0",
    "title": "Life expectancy",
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
     "chart_size": "medium",
     "title": "Life expectancy at birth, years"
    }
   },
   {
    "id": "c_bub",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Income and life",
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
     "names": [
      {
       "column": "life_expectancy",
       "name": "Life expectancy"
      }
     ],
     "chart_size": "medium",
     "title": "Income (3 is 1,000 dollars, 4 is 10,000, 5 is 100,000) and life expectancy"
    }
   },
   {
    "id": "usa",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "United States",
    "inputs": {
     "data": "log.data"
    },
    "params": {
     "where": [
      {
       "column": "ref_area",
       "op": "==",
       "value": "USA"
      }
     ]
    }
   },
   {
    "id": "cri",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Costa Rica",
    "inputs": {
     "data": "log.data"
    },
    "params": {
     "where": [
      {
       "column": "ref_area",
       "op": "==",
       "value": "CRI"
      }
     ]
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
    "id": "co",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "The best line in one row",
    "inputs": {
     "data": "relation.coefficients"
    },
    "params": {
     "rows": [],
     "key": "term",
     "values": "coefficient",
     "fn": "first"
    }
   },
   {
    "id": "co_a",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Start of the line",
    "inputs": {
     "data": "co.data"
    },
    "params": {
     "name": "base",
     "expr": "`(constant)`"
    }
   },
   {
    "id": "co_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Slope of the line",
    "inputs": {
     "data": "co_a.data"
    },
    "params": {
     "name": "tenfold",
     "expr": "income_log10"
    }
   },
   {
    "id": "co_s",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The line",
    "inputs": {
     "data": "co_n.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "base"
      },
      {
       "column": "tenfold"
      }
     ]
    }
   },
   {
    "id": "gap_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the line",
    "inputs": {
     "left": "log.data",
     "right": "co_s.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "gap_c",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Years above the line",
    "inputs": {
     "data": "gap_j.data"
    },
    "params": {
     "name": "above",
     "expr": "round(life_expectancy - base - tenfold * income_log10, 1)"
    }
   },
   {
    "id": "gap_f",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Larger countries",
    "inputs": {
     "data": "gap_c.data"
    },
    "params": {
     "where": [
      {
       "column": "population",
       "op": ">=",
       "value": 1000000
      }
     ]
    }
   },
   {
    "id": "worst_1",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Shorter than expected",
    "inputs": {
     "data": "gap_f.data"
    },
    "params": {
     "order_by": "above",
     "n": 10,
     "largest": false
    }
   },
   {
    "id": "worst_n",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Years below the line",
    "inputs": {
     "data": "worst_1.data"
    },
    "params": {
     "name": "below",
     "expr": "0 - above"
    }
   },
   {
    "id": "c_below",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Years",
    "inputs": {
     "data": "worst_n.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "below"
     ],
     "type": "bar",
     "names": [
      {
       "column": "below",
       "name": "Years"
      }
     ],
     "colours": [
      {
       "name": "below",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Shorter life than the income suggests, years"
    }
   },
   {
    "id": "best_1",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "Longer than expected",
    "inputs": {
     "data": "gap_f.data"
    },
    "params": {
     "order_by": "above",
     "n": 10
    }
   },
   {
    "id": "c_above",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Years",
    "inputs": {
     "data": "best_1.data"
    },
    "params": {
     "x": "country",
     "primary": [
      "above"
     ],
     "type": "bar",
     "names": [
      {
       "column": "above",
       "name": "Years"
      }
     ],
     "colours": [
      {
       "name": "above",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Longer life than the income suggests, years"
    }
   },
   {
    "id": "own_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the line",
    "inputs": {
     "left": "choice_row.data",
     "right": "co_s.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "money_k",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Incomes, with the constants",
    "inputs": {
     "left": "money.data",
     "right": "own_j.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "curve",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The line for every income",
    "inputs": {
     "data": "money_k.data"
    },
    "params": {
     "name": "years",
     "expr": "base + tenfold * log10(income_x)"
    }
   },
   {
    "id": "c_curve",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Expected years of life",
    "inputs": {
     "data": "curve.data"
    },
    "params": {
     "x": "income_x",
     "primary": [
      "years"
     ],
     "type": "line",
     "names": [
      {
       "column": "years",
       "name": "Expected years of life"
      }
     ],
     "colours": [
      {
       "name": "years",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Life expectancy according to the line, by income in dollars"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your country",
    "inputs": {
     "data": "own_j.data"
    },
    "params": {
     "name": "age",
     "expr": "base + tenfold * log10(income)"
    }
   },
   {
    "id": "own_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your country",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "more",
     "expr": "base + tenfold * log10(income + extra)"
    }
   },
   {
    "id": "own_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your country",
    "inputs": {
     "data": "own_2.data"
    },
    "params": {
     "name": "gain",
     "expr": "(more - age) * 12"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your country",
    "inputs": {
     "data": "own_3.data"
    },
    "params": {
     "name": "double",
     "expr": "tenfold * log10(2)"
    }
   },
   {
    "id": "r2",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "How much is explained",
    "inputs": {
     "data": "relation.fit"
    },
    "params": {
     "where": [
      {
       "column": "statistic",
       "op": "==",
       "value": "R²"
      }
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
    "id": "c_hist",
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
     "names": [
      {
       "column": "Japan",
       "name": "Japan"
      },
      {
       "column": "Netherlands",
       "name": "Netherlands"
      },
      {
       "column": "United States",
       "name": "United States"
      },
      {
       "column": "China",
       "name": "China"
      },
      {
       "column": "India",
       "name": "India"
      },
      {
       "column": "Nigeria",
       "name": "Nigeria"
      }
     ],
     "colours": [
      {
       "name": "Japan",
       "colour": "blue"
      },
      {
       "name": "Netherlands",
       "colour": "orange"
      },
      {
       "name": "United States",
       "colour": "green"
      },
      {
       "name": "China",
       "colour": "purple"
      },
      {
       "name": "India",
       "colour": "pink"
      },
      {
       "name": "Nigeria",
       "colour": "teal"
      }
     ],
     "chart_size": "medium",
     "title": "Life expectancy since 1960, years"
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
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "income",
    "label": "Income per person, per year",
    "cell": {
     "data": "choices",
     "row": {
      "name": "income"
     },
     "column": "value"
    },
    "min": 500,
    "max": 100000,
    "step": 500,
    "unit": "dollars",
    "note": "Start value 8,000: about Nigeria or Bangladesh."
   },
   {
    "id": "extra",
    "label": "Extra money per person",
    "cell": {
     "data": "choices",
     "row": {
      "name": "extra"
     },
     "column": "value"
    },
    "min": 100,
    "max": 10000,
    "step": 100,
    "unit": "dollars",
    "note": "Start value 1,000."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Can you buy a longer life?\n\n*This example was made with AI. It is for educational purposes only.*\n\nIn Costa Rica people have an income of {{cri.income | decimals 0 | thousands}} dollars a year and live to {{cri.life_expectancy | decimals 0 | thousands}} on average. In the United States it is {{usa.income | decimals 0 | thousands}} dollars and {{usa.life_expectancy | decimals 0 | thousands}} years. Yet rich countries do live longer. How do those two go together?\n\n**What you learn here:** why the first thousand dollars count more than the next, and what a logarithmic scale is."
   },
   {
    "type": "chart",
    "step": "c_bub"
   },
   {
    "type": "text",
    "text": "Every circle is a country, larger if more people live there. The two very large ones are India and China. The richer, the older. But look at the axis: from 3 to 4, or from 4 to 5, is **ten times** as much money."
   },
   {
    "type": "chart",
    "step": "map_l"
   },
   {
    "type": "text",
    "text": "Dark is a long life."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nOn an ordinary scale you see a curve that shoots up and then flattens. Samuel Preston drew it in 1975. The first dollars buy clean water, vaccines and enough food. After that every extra year costs more.\n\nWith such a curve a **logarithm** helps. It does not count dollars, but **times ten**: 1,000 is 3, 10,000 is 4 and 100,000 is 5. Then the curve becomes almost a straight line:\n\n**life expectancy = {{co_s.base | decimals 0 | thousands}} + {{co_s.tenfold | decimals 0 | thousands}} × log₁₀(income)**\n\nSo ten times the income goes with {{co_s.tenfold | decimals 0 | thousands}} extra years. The line explains {{r2.value | percent | decimals 0 | thousands}} of the differences."
   },
   {
    "type": "text",
    "text": "## Give a country money\n\nPredict first, then move the sliders.\n\n1. What do 1,000 extra dollars bring at an income of 1,000? And at 50,000?\n2. Double the income a few times: 2,000, 4,000, 8,000. What do you see in the years?\n3. Nigeria has almost the same income as Bangladesh, and people live 20 years less. What may be behind that?"
   },
   {
    "type": "sliders",
    "text": "**Life expectancy according to the line:** {{own.age | decimals 1 | thousands}} years, with your choices **{{own.age | choices | decimals 1 | thousands}} years**\n\n**The extra money goes with:** {{own.gain | decimals 1 | thousands}} extra months, with your choices **{{own.gain | choices | decimals 1 | thousands}} extra months**\n\n**Doubling the income goes with:** {{own.double | decimals 1 | thousands}} years, whatever the income"
   },
   {
    "type": "chart",
    "step": "c_curve"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nAt an income of 1,000 dollars another 1,000 goes with more than three and a half years. At 50,000 it is little more than a month. Money for health therefore does most where there is least of it."
   },
   {
    "type": "text",
    "text": "**Not on the line.** These countries do better or worse than their income suggests."
   },
   {
    "type": "chart",
    "step": "c_above"
   },
   {
    "type": "chart",
    "step": "c_below"
   },
   {
    "type": "text",
    "text": "Good care for everyone, schooling and peace keep people alive. War, AIDS and great inequality do the opposite."
   },
   {
    "type": "chart",
    "step": "c_hist"
   },
   {
    "type": "text",
    "text": "The whole curve moves up as well. With the same money people live longer than in 1960, thanks to knowledge: vaccines, hygiene, medicines. China starts very low in 1960: that was the great famine."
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
    "text": "## Work it out yourself\n\n1. **By hand:** what is the log₁₀ of 1,000? And of 1,000,000? *(3 and 6.)*\n2. **By hand:** the line is 22 + 12 × log₁₀(income). What is it for 10,000 dollars? *(70 years.)*\n3. **Look it up:** find your own country on Gapminder and play the film from 1800 until now."
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nAn average hides how money and health are divided **within** a country. The line describes countries in one year. It does not promise that a country gets healthier as soon as it gets richer."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- World Bank, World Development Indicators: income (NY.GDP.PCAP.PP.KD), life expectancy (SP.DYN.LE00.IN) and population (SP.POP.TOTL), CC BY 4.0.\n\n**The theory**\n\n- Preston, S. H. (1975). [The changing relation between mortality and level of economic development](https://pubmed.ncbi.nlm.nih.gov/17550952). *Population Studies*, 29(2), 231–248.\n- Rosling, H., Rosling, O., & Rosling Rönnlund, A. (2018). *Factfulness*. Flatiron Books.\n\n**Going further**\n\n- Gapminder, [World Health Chart](https://www.gapminder.org/whc/). All countries in one picture.\n- Lutz, W., & Kebede, E. (2018). [Education and health: redrawing the Preston curve](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC6001628/). Perhaps schooling matters more than money."
   }
  ],
  "questions": [
   {
    "question": "Does money make people live longer?",
    "answer": "Partly. But healthy people also earn more, and schooling helps both. This figure cannot tell which comes first."
   },
   {
    "question": "What does a life expectancy of 54 mean?",
    "answer": "Not that everybody dies around 54. It is an average, and children who die young pull it down a lot. Whoever reaches 20 there has a good chance of reaching 65."
   },
   {
    "question": "Can you compare dollars of different countries?",
    "answer": "These have been corrected for prices. A dollar here buys the same amount of goods everywhere."
   }
  ],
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
