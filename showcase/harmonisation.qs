{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "harmonisation",
 "title": "Harmonisation steps: make two sources comparable",
 "version": 1,
 "field": "showcase",
 "description": "Two sources on the same economy that cannot be compared as they are: one is a quarterly index with 2015 = 100 and a season in it, the other monthly sales in thousands of euro. The steps convert the unit, rebase to 2020 = 100, bring both to years and remove the season, so that their growth can be set side by side. This example was made with AI. It is for educational purposes only.",
 "data": {
  "index": {
   "title": "Index per quarter",
   "description": "A volume index, 2015 = 100, not seasonally adjusted.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "quarter",
     "index"
    ],
    "rows": [
     [
      "2016-Q1",
      94.1
     ],
     [
      "2016-Q2",
      100.2
     ],
     [
      "2016-Q3",
      104.5
     ],
     [
      "2016-Q4",
      98.9
     ],
     [
      "2017-Q1",
      98.1
     ],
     [
      "2017-Q2",
      103.8
     ],
     [
      "2017-Q3",
      109.5
     ],
     [
      "2017-Q4",
      101.7
     ],
     [
      "2018-Q1",
      101.0
     ],
     [
      "2018-Q2",
      106.7
     ],
     [
      "2018-Q3",
      111.9
     ],
     [
      "2018-Q4",
      105.6
     ],
     [
      "2019-Q1",
      104.6
     ],
     [
      "2019-Q2",
      111.0
     ],
     [
      "2019-Q3",
      116.4
     ],
     [
      "2019-Q4",
      110.6
     ],
     [
      "2020-Q1",
      108.4
     ],
     [
      "2020-Q2",
      113.5
     ],
     [
      "2020-Q3",
      120.0
     ],
     [
      "2020-Q4",
      112.4
     ],
     [
      "2021-Q1",
      111.1
     ],
     [
      "2021-Q2",
      118.9
     ],
     [
      "2021-Q3",
      123.6
     ],
     [
      "2021-Q4",
      115.2
     ],
     [
      "2022-Q1",
      115.0
     ],
     [
      "2022-Q2",
      121.5
     ],
     [
      "2022-Q3",
      126.8
     ],
     [
      "2022-Q4",
      119.3
     ],
     [
      "2023-Q1",
      117.9
     ],
     [
      "2023-Q2",
      125.3
     ],
     [
      "2023-Q3",
      131.0
     ],
     [
      "2023-Q4",
      123.4
     ],
     [
      "2024-Q1",
      122.8
     ],
     [
      "2024-Q2",
      128.5
     ],
     [
      "2024-Q3",
      134.5
     ],
     [
      "2024-Q4",
      126.8
     ],
     [
      "2025-Q1",
      125.8
     ],
     [
      "2025-Q2",
      132.2
     ],
     [
      "2025-Q3",
      139.7
     ],
     [
      "2025-Q4",
      129.7
     ]
    ]
   }
  },
  "sales": {
   "title": "Sales per month",
   "description": "Sales in thousands of euro per month.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (made-up numbers)",
   "embedded": {
    "columns": [
     "month",
     "sales"
    ],
    "rows": [
     [
      "2016-01",
      1503.0
     ],
     [
      "2016-02",
      1535.0
     ],
     [
      "2016-03",
      1543.0
     ],
     [
      "2016-04",
      1540.0
     ],
     [
      "2016-05",
      1529.0
     ],
     [
      "2016-06",
      1505.0
     ],
     [
      "2016-07",
      1475.0
     ],
     [
      "2016-08",
      1455.0
     ],
     [
      "2016-09",
      1460.0
     ],
     [
      "2016-10",
      1467.0
     ],
     [
      "2016-11",
      1489.0
     ],
     [
      "2016-12",
      1532.0
     ],
     [
      "2017-01",
      1554.0
     ],
     [
      "2017-02",
      1587.0
     ],
     [
      "2017-03",
      1603.0
     ],
     [
      "2017-04",
      1595.0
     ],
     [
      "2017-05",
      1573.0
     ],
     [
      "2017-06",
      1552.0
     ],
     [
      "2017-07",
      1519.0
     ],
     [
      "2017-08",
      1500.0
     ],
     [
      "2017-09",
      1493.0
     ],
     [
      "2017-10",
      1520.0
     ],
     [
      "2017-11",
      1535.0
     ],
     [
      "2017-12",
      1581.0
     ],
     [
      "2018-01",
      1612.0
     ],
     [
      "2018-02",
      1636.0
     ],
     [
      "2018-03",
      1654.0
     ],
     [
      "2018-04",
      1647.0
     ],
     [
      "2018-05",
      1627.0
     ],
     [
      "2018-06",
      1591.0
     ],
     [
      "2018-07",
      1571.0
     ],
     [
      "2018-08",
      1557.0
     ],
     [
      "2018-09",
      1550.0
     ],
     [
      "2018-10",
      1565.0
     ],
     [
      "2018-11",
      1596.0
     ],
     [
      "2018-12",
      1626.0
     ],
     [
      "2019-01",
      1672.0
     ],
     [
      "2019-02",
      1679.0
     ],
     [
      "2019-03",
      1700.0
     ],
     [
      "2019-04",
      1682.0
     ],
     [
      "2019-05",
      1682.0
     ],
     [
      "2019-06",
      1649.0
     ],
     [
      "2019-07",
      1629.0
     ],
     [
      "2019-08",
      1597.0
     ],
     [
      "2019-09",
      1582.0
     ],
     [
      "2019-10",
      1615.0
     ],
     [
      "2019-11",
      1627.0
     ],
     [
      "2019-12",
      1665.0
     ],
     [
      "2020-01",
      1709.0
     ],
     [
      "2020-02",
      1743.0
     ],
     [
      "2020-03",
      1749.0
     ],
     [
      "2020-04",
      1749.0
     ],
     [
      "2020-05",
      1716.0
     ],
     [
      "2020-06",
      1708.0
     ],
     [
      "2020-07",
      1667.0
     ],
     [
      "2020-08",
      1647.0
     ],
     [
      "2020-09",
      1645.0
     ],
     [
      "2020-10",
      1655.0
     ],
     [
      "2020-11",
      1685.0
     ],
     [
      "2020-12",
      1716.0
     ],
     [
      "2021-01",
      1760.0
     ],
     [
      "2021-02",
      1793.0
     ],
     [
      "2021-03",
      1810.0
     ],
     [
      "2021-04",
      1798.0
     ],
     [
      "2021-05",
      1778.0
     ],
     [
      "2021-06",
      1749.0
     ],
     [
      "2021-07",
      1719.0
     ],
     [
      "2021-08",
      1695.0
     ],
     [
      "2021-09",
      1687.0
     ],
     [
      "2021-10",
      1699.0
     ],
     [
      "2021-11",
      1738.0
     ],
     [
      "2021-12",
      1773.0
     ],
     [
      "2022-01",
      1811.0
     ],
     [
      "2022-02",
      1862.0
     ],
     [
      "2022-03",
      1860.0
     ],
     [
      "2022-04",
      1855.0
     ],
     [
      "2022-05",
      1828.0
     ],
     [
      "2022-06",
      1790.0
     ],
     [
      "2022-07",
      1771.0
     ],
     [
      "2022-08",
      1741.0
     ],
     [
      "2022-09",
      1736.0
     ],
     [
      "2022-10",
      1755.0
     ],
     [
      "2022-11",
      1786.0
     ],
     [
      "2022-12",
      1822.0
     ],
     [
      "2023-01",
      1861.0
     ],
     [
      "2023-02",
      1904.0
     ],
     [
      "2023-03",
      1909.0
     ],
     [
      "2023-04",
      1894.0
     ],
     [
      "2023-05",
      1882.0
     ],
     [
      "2023-06",
      1846.0
     ],
     [
      "2023-07",
      1812.0
     ],
     [
      "2023-08",
      1793.0
     ],
     [
      "2023-09",
      1784.0
     ],
     [
      "2023-10",
      1809.0
     ],
     [
      "2023-11",
      1829.0
     ],
     [
      "2023-12",
      1871.0
     ],
     [
      "2024-01",
      1918.0
     ],
     [
      "2024-02",
      1939.0
     ],
     [
      "2024-03",
      1963.0
     ],
     [
      "2024-04",
      1951.0
     ],
     [
      "2024-05",
      1935.0
     ],
     [
      "2024-06",
      1889.0
     ],
     [
      "2024-07",
      1863.0
     ],
     [
      "2024-08",
      1827.0
     ],
     [
      "2024-09",
      1827.0
     ],
     [
      "2024-10",
      1844.0
     ],
     [
      "2024-11",
      1879.0
     ],
     [
      "2024-12",
      1931.0
     ],
     [
      "2025-01",
      1972.0
     ],
     [
      "2025-02",
      1986.0
     ],
     [
      "2025-03",
      2004.0
     ],
     [
      "2025-04",
      2010.0
     ],
     [
      "2025-05",
      1981.0
     ],
     [
      "2025-06",
      1935.0
     ],
     [
      "2025-07",
      1911.0
     ],
     [
      "2025-08",
      1877.0
     ],
     [
      "2025-09",
      1872.0
     ],
     [
      "2025-10",
      1884.0
     ],
     [
      "2025-11",
      1923.0
     ],
     [
      "2025-12",
      1981.0
     ]
    ]
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "The base year and the months to compare.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "years_on",
      4
     ],
     [
      "month_a",
      1
     ],
     [
      "month_b",
      7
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
  "id": "harmonisation",
  "title": "Harmonisation steps: make two sources comparable",
  "steps": [
   {
    "id": "idx",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "index"
    },
    "title": "Index (quarters)"
   },
   {
    "id": "sales",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "sales"
    },
    "title": "Sales (months)"
   },
   {
    "id": "units",
    "module": "harm.unit",
    "version": "1.0.0",
    "title": "Thousands to euro",
    "inputs": {
     "data": "sales.data"
    },
    "params": {
     "columns": [
      "sales"
     ],
     "conversion": "thousands_to_units",
     "replace": true
    }
   },
   {
    "id": "sa",
    "module": "harm.seasonal_adjust",
    "version": "1.0.0",
    "title": "Remove the season",
    "inputs": {
     "data": "units.data"
    },
    "params": {
     "time": "month",
     "value": "sales",
     "model": "multiplicative",
     "period": 12
    }
   },
   {
    "id": "year",
    "module": "harm.frequency",
    "version": "1.0.0",
    "title": "Sales per year",
    "inputs": {
     "data": "units.data"
    },
    "params": {
     "time": "month",
     "value": "sales",
     "to": "year",
     "method": "sum"
    }
   },
   {
    "id": "idxyear",
    "module": "harm.frequency",
    "version": "1.0.0",
    "title": "Index per year",
    "inputs": {
     "data": "idx.data"
    },
    "params": {
     "time": "quarter",
     "value": "index",
     "to": "year",
     "method": "mean"
    }
   },
   {
    "id": "rebase",
    "module": "harm.reference_period",
    "version": "1.0.0",
    "title": "Index 2020 = 100",
    "inputs": {
     "data": "idxyear.data"
    },
    "params": {
     "time": "quarter",
     "value": "index",
     "mode": "rebase",
     "base_from": "2020",
     "level": 100
    }
   },
   {
    "id": "salesidx",
    "module": "harm.reference_period",
    "version": "1.0.0",
    "title": "Sales 2020 = 100",
    "inputs": {
     "data": "year.data"
    },
    "params": {
     "time": "month",
     "value": "sales",
     "mode": "rebase",
     "base_from": "2020",
     "level": 100
    }
   },
   {
    "id": "both",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Side by side",
    "inputs": {
     "left": "rebase.data",
     "right": "salesidx.data"
    },
    "params": {
     "how": "inner",
     "left_on": [
      "quarter"
     ],
     "right_on": [
      "month"
     ]
    }
   },
   {
    "id": "num",
    "module": "data.cast",
    "version": "1.0.0",
    "title": "Year as a number",
    "inputs": {
     "data": "both.data"
    },
    "params": {
     "columns": [
      "quarter"
     ],
     "to": "number"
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
    "id": "own_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "num.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_m_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The value in the base year",
    "inputs": {
     "data": "own_c.data"
    },
    "params": {
     "name": "idx_at",
     "expr": "index if quarter == 2016 + years_on else 0 / 0"
    }
   },
   {
    "id": "own_m",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The value in the base year",
    "inputs": {
     "data": "own_m_1.data"
    },
    "params": {
     "name": "sales_at",
     "expr": "sales if quarter == 2016 + years_on else 0 / 0"
    }
   },
   {
    "id": "own_b",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The base",
    "inputs": {
     "data": "own_m.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "idx_at",
       "name": "idx_base"
      },
      {
       "fn": "max",
       "column": "sales_at",
       "name": "sales_base"
      }
     ]
    }
   },
   {
    "id": "own_j",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Next to the base",
    "inputs": {
     "left": "num.data",
     "right": "own_b.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "own_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Both with your base year",
    "inputs": {
     "data": "own_j.data"
    },
    "params": {
     "name": "index_own",
     "expr": "index / idx_base * 100"
    }
   },
   {
    "id": "own",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Both with your base year",
    "inputs": {
     "data": "own_1.data"
    },
    "params": {
     "name": "sales_own",
     "expr": "sales / sales_base * 100"
    }
   },
   {
    "id": "own_l",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last year",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "order_by": "quarter",
     "n": 1
    }
   },
   {
    "id": "c_both",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Lines chart",
    "inputs": {
     "data": "num.data"
    },
    "params": {
     "x": "quarter",
     "primary": [
      "index_rebase",
      "sales_rebase"
     ],
     "type": "lines",
     "title": "Index and sales, both 2020 = 100"
    }
   },
   {
    "id": "c_same",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Both sources",
    "inputs": {
     "data": "num.data"
    },
    "params": {
     "x": "quarter",
     "primary": [
      "index_rebase",
      "sales_rebase"
     ],
     "type": "lines",
     "names": [
      {
       "column": "index_rebase",
       "name": "Index"
      },
      {
       "column": "sales_rebase",
       "name": "Sales"
      }
     ],
     "colours": [
      {
       "name": "index_rebase",
       "colour": "blue"
      },
      {
       "name": "sales_rebase",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Both sources, 2020 = 100"
    }
   },
   {
    "id": "c_own",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "With your base year",
    "inputs": {
     "data": "own.data"
    },
    "params": {
     "x": "quarter",
     "primary": [
      "index_own",
      "sales_own"
     ],
     "type": "lines",
     "names": [
      {
       "column": "index_own",
       "name": "Index"
      },
      {
       "column": "sales_own",
       "name": "Sales"
      }
     ],
     "colours": [
      {
       "name": "index_own",
       "colour": "blue"
      },
      {
       "name": "sales_own",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Both sources, your base year = 100"
    }
   },
   {
    "id": "sad",
    "module": "data.dates",
    "version": "1.0.0",
    "title": "Sales year and month",
    "inputs": {
     "data": "sa.data"
    },
    "params": {
     "column": "month",
     "parts": [
      "year",
      "month"
     ]
    }
   },
   {
    "id": "sat",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Sales time in years",
    "inputs": {
     "data": "sad.data"
    },
    "params": {
     "name": "t",
     "expr": "month_year + (month_month - 1) / 12"
    }
   },
   {
    "id": "mln_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "sat.data"
    },
    "params": {
     "name": "raw_k",
     "expr": "sales / 1000"
    }
   },
   {
    "id": "mln",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "In thousands",
    "inputs": {
     "data": "mln_1.data"
    },
    "params": {
     "name": "clean_k",
     "expr": "sales_sa / 1000"
    }
   },
   {
    "id": "c_season",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Sales per month",
    "inputs": {
     "data": "mln.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "raw_k",
      "clean_k"
     ],
     "type": "lines",
     "names": [
      {
       "column": "raw_k",
       "name": "As measured"
      },
      {
       "column": "clean_k",
       "name": "Without the season"
      }
     ],
     "colours": [
      {
       "name": "raw_k",
       "colour": "grey"
      },
      {
       "name": "clean_k",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Sales per month, thousands of euros"
    }
   },
   {
    "id": "y25",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "The months of 2025",
    "inputs": {
     "data": "sat.data"
    },
    "params": {
     "where": [
      {
       "column": "month_year",
       "op": "==",
       "value": 2025
      }
     ]
    }
   },
   {
    "id": "mo_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "y25.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "mo_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The two months",
    "inputs": {
     "data": "mo_c.data"
    },
    "params": {
     "name": "a",
     "expr": "sales / 1000 if month_month == month_a else 0 / 0"
    }
   },
   {
    "id": "mo_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The two months",
    "inputs": {
     "data": "mo_1.data"
    },
    "params": {
     "name": "b",
     "expr": "sales / 1000 if month_month == month_b else 0 / 0"
    }
   },
   {
    "id": "mo_3",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The two months",
    "inputs": {
     "data": "mo_2.data"
    },
    "params": {
     "name": "a_sa",
     "expr": "sales_sa / 1000 if month_month == month_a else 0 / 0"
    }
   },
   {
    "id": "mo",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The two months",
    "inputs": {
     "data": "mo_3.data"
    },
    "params": {
     "name": "b_sa",
     "expr": "sales_sa / 1000 if month_month == month_b else 0 / 0"
    }
   },
   {
    "id": "two_v",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The two months next to each other",
    "inputs": {
     "data": "mo.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "a",
       "name": "a"
      },
      {
       "fn": "max",
       "column": "b",
       "name": "b"
      },
      {
       "fn": "max",
       "column": "a_sa",
       "name": "a_sa"
      },
      {
       "fn": "max",
       "column": "b_sa",
       "name": "b_sa"
      }
     ]
    }
   },
   {
    "id": "two_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The change",
    "inputs": {
     "data": "two_v.data"
    },
    "params": {
     "name": "raw",
     "expr": "(b / a - 1) * 100"
    }
   },
   {
    "id": "two",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The change",
    "inputs": {
     "data": "two_1.data"
    },
    "params": {
     "name": "clean",
     "expr": "(b_sa / a_sa - 1) * 100"
    }
   },
   {
    "id": "c_sa",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Lines chart",
    "inputs": {
     "data": "sat.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "sales",
      "sales_sa"
     ],
     "type": "lines",
     "title": "Sales with and without the season"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Statistics from different sources differ in unit, base year, frequency, season and definition. Comparing them raw compares these differences, not the economy (Eurostat 2018). Harmonisation makes the differences explicit, one step at a time, and logs each change: a unit conversion (thousands to units), a new reference period (rebase to 2020 = 100), a common frequency (months to years, with a rule for incomplete years), and seasonal adjustment (here an approximation; official figures use X-13 or TRAMO/SEATS).\n\nOnly after these steps does a difference in growth say something. Each step's log says exactly what was done, so the comparison can be checked and repeated.\n\nReferences: Eurostat (2018). European Statistical System Handbook for Quality and Metadata Reports. Publications Office of the EU; Eurostat (2015). ESS Guidelines on Seasonal Adjustment. Publications Office of the EU; Bloem, A. M., Dippelsman, R. J., & Mæhle, N. Ø. (2001). Quarterly National Accounts Manual. IMF\n\nData: Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms.",
  "theory": "Statistics from different sources differ in unit, base year, frequency, season and definition. Comparing them raw compares these differences, not the economy (Eurostat 2018). Harmonisation makes the differences explicit, one step at a time, and logs each change: a unit conversion (thousands to units), a new reference period (rebase to 2020 = 100), a common frequency (months to years, with a rule for incomplete years), and seasonal adjustment (here an approximation; official figures use X-13 or TRAMO/SEATS).\n\nOnly after these steps does a difference in growth say something. Each step's log says exactly what was done, so the comparison can be checked and repeated.",
  "references": [
   "Eurostat (2018). European Statistical System Handbook for Quality and Metadata Reports. Publications Office of the EU",
   "Eurostat (2015). ESS Guidelines on Seasonal Adjustment. Publications Office of the EU",
   "Bloem, A. M., Dippelsman, R. J., & Mæhle, N. Ø. (2001). Quarterly National Accounts Manual. IMF"
  ],
  "exercises": [
   "Compare the two rebased series: which grows faster since 2020?",
   "Read the log of Sales per year: what happens to an incomplete year?",
   "How large is the seasonal swing in sales, in percent?"
  ],
  "data": "Made-up data of a realistic order, generated with a fixed seed to show what these steps are for; they describe no real people or firms."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "years_on",
    "label": "Base year: years after 2016",
    "cell": {
     "data": "choices",
     "row": {
      "name": "years_on"
     },
     "column": "value"
    },
    "min": 0,
    "max": 9,
    "step": 1,
    "unit": "years",
    "note": "Start value 4: the year 2020."
   },
   {
    "id": "month_a",
    "label": "In 2025, compare month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "month_a"
     },
     "column": "value"
    },
    "min": 1,
    "max": 12,
    "step": 1,
    "unit": "",
    "note": "Start value 1: January."
   },
   {
    "id": "month_b",
    "label": "with month",
    "cell": {
     "data": "choices",
     "row": {
      "name": "month_b"
     },
     "column": "value"
    },
    "min": 1,
    "max": 12,
    "step": 1,
    "unit": "",
    "note": "Start value 7: July."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# Comparing apples with apples\n\n*This example was made with AI. It is for educational purposes only.*\n\nSource one says 129.7. Source two says 1,981. Which one is doing better? You cannot say. One is an index per quarter, the other is sales in thousands of euros per month. And both have a season in them. First you have to make them comparable.\n\n**What you learn here:** what an index is, why the base year is a choice, and how to look past the seasons."
   },
   {
    "type": "chart",
    "step": "c_season"
   },
   {
    "type": "text",
    "text": "Every year the same wave: high in spring, low in late summer. The orange line leaves it out, and what remains is steady growth."
   },
   {
    "type": "chart",
    "step": "c_same"
   },
   {
    "type": "text",
    "text": "And now on one scale. Both grow at almost the same pace. The index is a little faster."
   },
   {
    "type": "text",
    "text": "## How the model works\n\nFour differences, four steps:\n\n1. **Unit.** 1,981 is in thousands of euros. Times 1,000 gives euros.\n2. **Period.** Quarters and months both become years. Sales you **add up**, an index you **average**. Mixing that up is a classic mistake.\n3. **Base year.** Divide each series by its value in 2020 and multiply by 100. That is an **index**: 109 means 9% more than in 2020.\n4. **Season.** The step estimates how much each month is usually above or below the trend and takes that out.\n\nEvery step keeps a log of what it did. So somebody else can check it."
   },
   {
    "type": "text",
    "text": "## Turn the dials\n\nPredict first, then move the sliders.\n\n1. Take 2016 as the base year, and then 2025. Which source seems ahead in the last year? What has really changed?\n2. From January to July sales fall. Is business going badly? Look at the figure without the season.\n3. Find two months for which the season makes things look better than they are."
   },
   {
    "type": "sliders",
    "text": "**Index in 2025, with your base year:** {{own_l.index_own | decimals 1 | thousands}}, with your choices **{{own_l.index_own | choices | decimals 1 | thousands}}**\n\n**Sales in 2025, with your base year:** {{own_l.sales_own | decimals 1 | thousands}}, with your choices **{{own_l.sales_own | choices | decimals 1 | thousands}}**\n\n**Change between the two months, as measured:** {{two.raw | decimals 1 | thousands}}%, with your choices **{{two.raw | choices | decimals 1 | thousands}}%**\n\n**Without the season:** {{two.clean | decimals 1 | thousands}}%, with your choices **{{two.clean | choices | decimals 1 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_own"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nThe base year shifts the lines up or down, but the **growth** stays the same. Where two lines cross is therefore only a matter of choice. And a month is best compared with the same month a year earlier, or without the season. Otherwise you mainly measure the time of year."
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
    "text": "## Work it out yourself\n\n1. **By hand:** sales go from 80 to 100 to 120. Make an index with the middle year as 100. *(80, 100, 120.)* And with the first year? *(100, 125, 150.)*\n2. **By hand:** in December a shop always sells 40% more than average. This December 700. What is that without the season? *(500.)*\n3. **Look it up:** find a news item on unemployment. Does it say 'seasonally adjusted'?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nBoth sources are made up, with a regular season. In reality definitions differ as well: what counts as sales, and which companies take part. No step can repair that."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Made-up figures.\n\n**The theory**\n\n- Eurostat, [Index and base year](https://ec.europa.eu/eurostat/statistics-explained/index.php/Beginners:Statistical_concept_-_Index_and_base_year). For beginners.\n- Eurostat, [Seasonal adjustment](https://ec.europa.eu/eurostat/statistics-explained/index.php/Glossary:Seasonal_adjustment).\n\n**Going further**\n\n- Hyndman, R. J., & Athanasopoulos, G. (2021). [Forecasting: Principles and Practice](https://otexts.com/fpp3/). Chapter 3 is about trend and season. Free.\n- The example 'How full will the ferry be?': the season as help for a forecast."
   }
  ],
  "questions": [
   {
    "question": "Which base year is honest?",
    "answer": "A normal year. Whoever takes a crisis year as the base makes everything after it look like a success."
   },
   {
    "question": "Who does this for the real figures?",
    "answer": "Statistical offices. They use stronger methods, X-13 or TRAMO/SEATS, that also take account of working days and of Easter, which falls in March one year and in April the next."
   },
   {
    "question": "May you always remove the season?",
    "answer": "Not if the season is what you want to know. An ice cream seller needs to know that July is busy."
   }
  ],
  "tour": {
   "title": "Harmonisation steps: make two sources comparable: a short tour",
   "steps": [
    {
     "title": "Harmonisation steps: make two sources comparable",
     "text": "Two sources on the same economy that cannot be compared as they are: one is a quarterly index with 2015 = 100 and a season in it, the other monthly sales in thousands of euro. The steps convert the unit, rebase to 2020 = 100, bring both to years and remove the season, so that their growth can be set side by side.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "Statistics from different sources differ in unit, base year, frequency, season and definition. Comparing them raw compares these differences, not the economy (Eurostat 2018). Harmonisation makes the differences explicit, one step at a time, and logs each change: a unit conversion (thousands to units), a new reference period (rebase to 2020 = 100), a common frequency (months to years, with a rule for incomplete years), and seasonal adjustment (here an approximation; official figures use X-13 or TRAMO/SEATS).",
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
      "id": "rebase"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. Compare the two rebased series: which grows faster since 2020?\n2. Read the log of Sales per year: what happens to an incomplete year?\n3. How large is the seasonal swing in sales, in percent?"
    }
   ]
  }
 },
 "assistant": {
  "main_result": "sat.data"
 }
}
