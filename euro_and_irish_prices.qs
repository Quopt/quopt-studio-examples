{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "euro-and-irish-prices",
 "title": "The euro's dollar rate and Irish inflation",
 "version": 1,
 "assistant": {
  "notes": [
   "The exchange rate is the ECB's monthly average reference rate (US dollars per euro). Irish inflation is the CSO's change of the CPI over 12 months, all items."
  ],
  "main_result": "inflation_t.data"
 },
 "data": {
  "usd_per_euro": {
   "title": "US dollars per euro, monthly average, ECB (EXR)",
   "sdmx": {
    "provider": "ECB",
    "flow": "EXR",
    "key": "M.USD.EUR.SP00.A",
    "start": "2010-01"
   },
   "source": "https://data-api.ecb.europa.eu/service/data/EXR/M.USD.EUR.SP00.A?format=csvdata&startPeriod=2010-01#sdmx-csv",
   "read_only": true,
   "licence": "ECB reuse with attribution",
   "attribution": "Source: ECB",
   "description": "ECB reference exchange rate, US dollar per euro, average of the month.",
   "definition": {
    "measure": "Exchange rate",
    "unit": "US dollars per euro",
    "method": "ECB reference rate, 14:15 CET",
    "adjustment": "average of the month",
    "frequency": "monthly",
    "coverage": "euro area"
   }
  },
  "cpi_ireland": {
   "title": "Consumer price index, Ireland, CSO (CPM01)",
   "jsonstat": {
    "office": "CSO",
    "table": "CPM01"
   },
   "source": "https://ws.cso.ie/public/api.restful/PxStat.Data.Cube_API.ReadDataset/CPM01/JSON-stat/2.0/en#json-stat",
   "read_only": true,
   "licence": "CC BY 4.0",
   "attribution": "Source: CSO Ireland",
   "description": "Consumer price index by commodity group, with changes over 1 and 12 months.",
   "definition": {
    "measure": "Consumer price index",
    "unit": "index and % change",
    "method": "CSO consumer price survey",
    "frequency": "monthly",
    "coverage": "Ireland"
   }
  },
  "choices": {
   "title": "Your choices",
   "description": "The price in dollars, the year in which you buy, and what a basket costs.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "dollars",
      1000
     ],
     [
      "years_on",
      12
     ],
     [
      "basket",
      100
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "euro-and-irish-prices",
  "title": "The euro and Irish inflation",
  "steps": [
   {
    "id": "ecb",
    "module": "io.sdmx_source",
    "version": "1.0.0",
    "params": {
     "data": "usd_per_euro",
     "value": "usd_per_euro"
    }
   },
   {
    "id": "ecb_t",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "ecb.data"
    },
    "params": {
     "name": "t",
     "expr": "year + (number(substr(period, 6, 2)) - 1) / 12"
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
    "id": "rate_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "ecb_t.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "rate_y_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your year",
    "inputs": {
     "data": "rate_c.data"
    },
    "params": {
     "name": "chosen",
     "expr": "usd_per_euro if number(year) == 2010 + years_on else 0 / 0"
    }
   },
   {
    "id": "rate_y",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Your year",
    "inputs": {
     "data": "rate_y_1.data"
    },
    "params": {
     "name": "eur",
     "expr": "dollars / usd_per_euro"
    }
   },
   {
    "id": "mine_s",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "The average of your year",
    "inputs": {
     "data": "rate_y.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "mean",
       "column": "chosen",
       "name": "rate"
      },
      {
       "fn": "max",
       "column": "years_on",
       "name": "years_on"
      },
      {
       "fn": "max",
       "column": "dollars",
       "name": "dollars"
      }
     ]
    }
   },
   {
    "id": "mine_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What you pay",
    "inputs": {
     "data": "mine_s.data"
    },
    "params": {
     "name": "euros",
     "expr": "dollars / rate"
    }
   },
   {
    "id": "mine",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "What you pay",
    "inputs": {
     "data": "mine_1.data"
    },
    "params": {
     "name": "bought",
     "expr": "2010 + years_on"
    }
   },
   {
    "id": "rate_ends",
    "module": "stats.aggregate",
    "version": "1.0.0",
    "title": "Highest and lowest rate",
    "inputs": {
     "data": "ecb_t.data"
    },
    "params": {
     "aggregates": [
      {
       "fn": "max",
       "column": "usd_per_euro",
       "name": "high"
      },
      {
       "fn": "min",
       "column": "usd_per_euro",
       "name": "low"
      }
     ]
    }
   },
   {
    "id": "worst_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A thousand dollars",
    "inputs": {
     "data": "rate_ends.data"
    },
    "params": {
     "name": "cheap",
     "expr": "1000 / high"
    }
   },
   {
    "id": "worst",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A thousand dollars",
    "inputs": {
     "data": "worst_1.data"
    },
    "params": {
     "name": "dear",
     "expr": "1000 / low"
    }
   },
   {
    "id": "rate_chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "ecb_t.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "usd_per_euro"
     ],
     "title": "US dollars per euro (ECB)"
    }
   },
   {
    "id": "c_rate",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Dollars for one euro",
    "inputs": {
     "data": "ecb_t.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "usd_per_euro"
     ],
     "type": "line",
     "names": [
      {
       "column": "usd_per_euro",
       "name": "Dollars for one euro"
      }
     ],
     "colours": [
      {
       "name": "usd_per_euro",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Dollars for one euro, monthly average"
    }
   },
   {
    "id": "c_parcel",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Your parcel in euros",
    "inputs": {
     "data": "rate_y.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "eur"
     ],
     "type": "line",
     "names": [
      {
       "column": "eur",
       "name": "Your parcel in euros"
      }
     ],
     "colours": [
      {
       "name": "eur",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "What your parcel costs in euros, by the month in which you buy"
    }
   },
   {
    "id": "cso",
    "module": "io.csv_source",
    "version": "1.0.1",
    "params": {
     "data": "cpi_ireland"
    }
   },
   {
    "id": "inflation",
    "module": "data.filter",
    "version": "1.0.1",
    "inputs": {
     "data": "cso.data"
    },
    "params": {
     "where": [
      {
       "column": "STATISTIC",
       "op": "==",
       "value": "CPM01C07"
      },
      {
       "column": "C01779V03424",
       "op": "==",
       "value": "-"
      },
      {
       "column": "TLIST(M1)",
       "op": ">=",
       "value": 201001
      }
     ],
     "columns": [
      "TLIST(M1)",
      "value"
     ]
    }
   },
   {
    "id": "inflation_t",
    "module": "data.compute",
    "version": "1.0.0",
    "inputs": {
     "data": "inflation.data"
    },
    "params": {
     "name": "t",
     "expr": "`TLIST(M1)` // 100 + (`TLIST(M1)` % 100 - 1) / 12"
    }
   },
   {
    "id": "c_infl",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Prices compared with a year before, %",
    "inputs": {
     "data": "inflation_t.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "value"
     ],
     "type": "line",
     "names": [
      {
       "column": "value",
       "name": "Prices compared with a year before, %"
      }
     ],
     "colours": [
      {
       "name": "value",
       "colour": "purple"
      }
     ],
     "chart_size": "medium",
     "title": "Ireland: prices compared with a year before, %"
    }
   },
   {
    "id": "infl_top",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The month with the highest inflation",
    "inputs": {
     "data": "inflation_t.data"
    },
    "params": {
     "order_by": "value",
     "n": 1
    }
   },
   {
    "id": "peak_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "When that was",
    "inputs": {
     "data": "infl_top.data"
    },
    "params": {
     "name": "when_",
     "expr": "floor(t + 0.001)"
    }
   },
   {
    "id": "peak",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "When that was",
    "inputs": {
     "data": "peak_1.data"
    },
    "params": {
     "name": "pct",
     "expr": "value"
    }
   },
   {
    "id": "dec_1",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "December of each year",
    "inputs": {
     "data": "inflation_t.data"
    },
    "params": {
     "name": "ym",
     "expr": "`TLIST(M1)`"
    }
   },
   {
    "id": "dec_2",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "December of each year",
    "inputs": {
     "data": "dec_1.data"
    },
    "params": {
     "name": "month_no",
     "expr": "ym - 100 * floor(ym / 100)"
    }
   },
   {
    "id": "dec",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "December of each year",
    "inputs": {
     "data": "dec_2.data"
    },
    "params": {
     "name": "yearly",
     "expr": "floor(ym / 100)"
    }
   },
   {
    "id": "dec_f",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "Only the Decembers",
    "inputs": {
     "data": "dec.data"
    },
    "params": {
     "where": [
      {
       "column": "month_no",
       "op": "==",
       "value": 12
      },
      {
       "column": "yearly",
       "op": ">",
       "value": 2010
      }
     ]
    }
   },
   {
    "id": "factor",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Growth of the prices",
    "inputs": {
     "data": "dec_f.data"
    },
    "params": {
     "name": "ln",
     "expr": "log(1 + value / 100)"
    }
   },
   {
    "id": "sum_ln",
    "module": "data.window",
    "version": "1.0.0",
    "title": "Year on year",
    "inputs": {
     "data": "factor.data"
    },
    "params": {
     "order_by": "yearly",
     "column": "ln",
     "function": "running_total",
     "into": "so_far"
    }
   },
   {
    "id": "basket_c",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With your choices",
    "inputs": {
     "left": "sum_ln.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "basket",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "The same basket",
    "inputs": {
     "data": "basket_c.data"
    },
    "params": {
     "name": "price",
     "expr": "basket * exp(so_far)"
    }
   },
   {
    "id": "c_basket",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "The basket, euros",
    "inputs": {
     "data": "basket.data"
    },
    "params": {
     "x": "yearly",
     "primary": [
      "price"
     ],
     "type": "line",
     "names": [
      {
       "column": "price",
       "name": "The basket, euros"
      }
     ],
     "colours": [
      {
       "name": "price",
       "colour": "green"
      }
     ],
     "chart_size": "medium",
     "title": "Ireland: the same basket each December, euros"
    }
   },
   {
    "id": "basket_end",
    "module": "data.top_n",
    "version": "1.0.0",
    "title": "The last December",
    "inputs": {
     "data": "basket.data"
    },
    "params": {
     "order_by": "yearly",
     "n": 1
    }
   },
   {
    "id": "inflation_chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "inputs": {
     "data": "inflation_t.data"
    },
    "params": {
     "x": "t",
     "primary": [
      "value"
     ],
     "title": "Ireland: consumer prices, % change over 12 months (CSO)"
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "Example of A10: the ECB over SDMX (reuse with attribution) and CSO Ireland as JSON-stat (CC BY 4.0). Codes checked against the live sources on 2026-12-18."
 },
 "description": "Two ways in which money changes in value: what a euro buys in dollars, and what prices do at home. Straight from the European Central Bank and Statistics Ireland. This example was made with AI. It is for educational purposes only.",
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "dollars",
    "label": "Price of the parcel, in dollars",
    "cell": {
     "data": "choices",
     "row": {
      "name": "dollars"
     },
     "column": "value"
    },
    "min": 50,
    "max": 5000,
    "step": 50,
    "unit": "",
    "note": "Start value 1,000."
   },
   {
    "id": "years_on",
    "label": "Years after 2010 in which you buy it",
    "cell": {
     "data": "choices",
     "row": {
      "name": "years_on"
     },
     "column": "value"
    },
    "min": 0,
    "max": 15,
    "step": 1,
    "unit": "years",
    "note": "Start value 12: the year 2022."
   },
   {
    "id": "basket",
    "label": "A basket in December 2010, in euros",
    "cell": {
     "data": "choices",
     "row": {
      "name": "basket"
     },
     "column": "value"
    },
    "min": 10,
    "max": 1000,
    "step": 10,
    "unit": "euros",
    "note": "Start value 100."
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# What is your money worth?\n\n*This example was made with AI. It is for educational purposes only.*\n\nYou order something from America for 1,000 dollars. In the best month since 2010 that cost you {{worst.cheap | decimals 0 | thousands}} euros. In the worst month it cost {{worst.dear | decimals 0 | thousands}}. The parcel is the same. And at home prices change as well: in Ireland a basket of 100 euros from December 2010 costs {{basket_end.price | decimals 0 | thousands}} euros now.\n\n**What you learn here:** how to read an exchange rate, what inflation means, and why a lower inflation is not a lower price."
   },
   {
    "type": "chart",
    "step": "c_rate"
   },
   {
    "type": "text",
    "text": "How many dollars you get for one euro. High means: America is cheap for you. In 2022 one euro was for a short time worth about one dollar."
   },
   {
    "type": "chart",
    "step": "c_infl"
   },
   {
    "type": "text",
    "text": "Something else: how much more expensive life in Ireland became in a year. Around 2010 prices even went down. In {{peak.when_ | decimals 0}} they rose by {{peak.pct | decimals 1 | thousands}}% in one year."
   },
   {
    "type": "text",
    "text": "## How the model works\n\n**The exchange rate.** Dollars per euro is a price: the price of a euro, in dollars. To go from dollars to euros you have to divide:\n\n**euros = dollars ÷ rate**\n\n**Inflation.** Every month the statistical office prices a basket full of shopping, rent, petrol and concert tickets. The chart shows how much more it costs than a year earlier.\n\nTo know what the basket costs after several years, multiply year after year: 2% and then 3% gives 1.02 × 1.03. The figures come live from the European Central Bank and from Statistics Ireland. If you open this example later, there are more months in it."
   },
   {
    "type": "text",
    "text": "## Go shopping\n\nPredict first, then move the sliders.\n\n1. Find the best and the worst year to buy your parcel. How many euros difference does it make?\n2. You work for an American company and get paid in dollars. Do you like a high or a low rate?\n3. After the peak, inflation fell. Does your basket become cheaper then? Look at both charts."
   },
   {
    "type": "sliders",
    "text": "**You buy in:** {{mine.bought | decimals 0}}, with your choices **{{mine.bought | choices | decimals 0}}**\n\n**One euro was worth:** {{mine.rate | decimals 2 | thousands}} dollars, with your choices **{{mine.rate | choices | decimals 2 | thousands}} dollars**\n\n**Your parcel costs:** {{mine.euros | decimals 0 | thousands}} euros, with your choices **{{mine.euros | choices | decimals 0 | thousands}} euros**\n\n**Your basket now:** {{basket_end.price | decimals 0 | thousands}} euros, with your choices **{{basket_end.price | choices | decimals 0 | thousands}} euros**"
   },
   {
    "type": "chart",
    "step": "c_parcel"
   },
   {
    "type": "chart",
    "step": "c_basket"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nIf inflation falls from 8% to 2%, prices do not go down. They rise less fast. The basket stays as expensive as it had become. Only with **negative** inflation do prices fall, as in Ireland after the banking crisis. And a rate that goes up is good news for one person and bad news for another."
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
    "text": "## Work it out yourself\n\n1. **By hand:** a rate of 1.25 dollars for one euro. What do 500 dollars cost? *(400 euros.)*\n2. **By hand:** prices rise by 10% and then by another 10%. How much is that together? *(21%.)*\n3. **Do it:** keep the receipt of a week's shopping. Look up the same products in a year. What is your own inflation?"
   },
   {
    "type": "calculation",
    "notes": {}
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nYou also pay for shipping, import duty and the bank's margin. The basket is multiplied by one figure per year, so the last months are not in it yet."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- European Central Bank, exchange rate of the euro against the dollar (EXR), monthly averages.\n- Central Statistics Office Ireland, Consumer Price Index (table CPM01), CC BY 4.0.\n\n**The theory**\n\n- Central Statistics Office, [The CPI explained](https://www.cso.ie/en/releasesandpublications/in/cpi/in-cpiexplained/). How the basket is filled and priced.\n\n**Going further**\n\n- Eurostat, [Exchange rates and interest rates](https://ec.europa.eu/eurostat/statistics-explained/index.php/Exchange_rates_and_interest_rates). The euro against other currencies.\n- Central Bank of Ireland, [Household characteristics, Irish inflation and the cost of living](https://www.centralbank.ie/docs/default-source/publications/economic-letters/household-characteristics-irish-inflation-and-the-cost-of-living.pdf). Who notices inflation most."
   }
  ],
  "questions": [
   {
    "question": "Why does the euro go up and down?",
    "answer": "Partly through interest. If you get more interest in America, people want dollars, and those become more expensive. Trade, war and fear also play a part. Nobody can predict it well."
   },
   {
    "question": "Is my own inflation the same?",
    "answer": "No. The basket is an average. Whoever rents and drives a lot notices other prices than somebody with a paid-off house and a bicycle."
   },
   {
    "question": "Do the two hang together?",
    "answer": "A bit. If the euro is worth little, oil and gas become more expensive, because those are paid for in dollars. In 2022 both happened at the same time."
   }
  ]
 }
}
