{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "old-faithful",
 "title": "When will Old Faithful erupt again?",
 "version": 1,
 "field": "advanced",
 "description": "This example was made with AI. It is for educational purposes only. It predicts the next eruption of the geyser Old Faithful from live reports of observers (GeyserTimes), and shows how often such forecasts were right.",
 "data": {
  "eruptions": {
   "title": "Eruptions of Old Faithful since 1 January 2026, reported by observers",
   "source": "https://www.geysertimes.org/api/v5/entries/1767225600/4000000000/2",
   "read_only": true,
   "licence": "ODbL 1.0 (database), DbCL 1.0 (contents)",
   "attribution": "Source: GeyserTimes and its observers, https://geysertimes.org",
   "description": "One row per report. More reports can be about one eruption: they share primaryID. time: seconds since 1970 (UTC). maj and min: the observer called it long or short. durationSec: length in seconds, when timed. Read live; no copy is stored in this model."
  },
  "settings": {
   "title": "Settings",
   "description": "The choices of this model. The sliders in the notebook start from these values. One row per setting. Key: name.",
   "licence": "CC0 1.0",
   "attribution": "Quopt, made for this example",
   "embedded": {
    "columns": [ "name", "value", "meaning"
    ],
    "rows": [ [  "margin",  10,  "A forecast is right when it is at most this many minutes off" ], [  "my_short",  68,  "Your own rule: minutes to wait after a short eruption" ], [  "my_long",  94,  "Your own rule: minutes to wait after a long eruption" ]
    ]
   }
  }
 },
 "pipeline": {
  "schema_version": "1.0",
  "id": "old-faithful",
  "title": "When will Old Faithful erupt again?",
  "steps": [
   {
    "id": "read",
    "module": "io.json_source",
    "version": "1.0.0",
    "title": "Reports of observers, up to now",
    "params": { "data": "eruptions", "record_path": "entries"
    }
   },
   {
    "id": "read_settings",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Settings",
    "params": { "data": "settings"
    }
   },
   {
    "id": "settings_now",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "The settings in one row",
    "inputs": { "data": "read_settings.data"
    },
    "params": { "query": "SELECT 'now' AS row, max(CASE WHEN name='margin' THEN value END) AS margin, max(CASE WHEN name='my_short' THEN value END) AS my_short, max(CASE WHEN name='my_long' THEN value END) AS my_long FROM a"
    }
   },
   {
    "id": "list",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "One row per eruption",
    "inputs": { "data": "read.data"
    },
    "params": { "query": "WITH r AS (SELECT CAST(coalesce(nullif(CAST(\"primaryID\" AS VARCHAR),''),CAST(\"eruptionID\" AS VARCHAR)) AS VARCHAR) AS id, TRY_CAST(\"time\" AS BIGINT) AS t, TRY_CAST(maj AS INT) AS l, TRY_CAST(min AS INT) AS s, TRY_CAST(\"durationSec\" AS DOUBLE) AS d FROM a),\n e AS (SELECT id, min(t) AS t, max(l) AS l, max(s) AS s, median(CASE WHEN d BETWEEN 30 AND 600 THEN d END) AS d FROM r WHERE t IS NOT NULL GROUP BY id),\n n AS (SELECT *, sum(CASE WHEN t-prev<1200 THEN 0 ELSE 1 END) OVER (ORDER BY t, id) AS nr FROM (SELECT *, lag(t) OVER (ORDER BY t, id) AS prev FROM e)),\n g AS (SELECT nr, min(t) AS t, max(l) AS l, max(s) AS s, median(d) AS d FROM n GROUP BY nr)\nSELECT CAST(nr AS INT) AS nr, t, d/60 AS minutes, CASE WHEN l=1 AND coalesce(s,0)=0 THEN 'long' WHEN s=1 AND coalesce(l,0)=0 THEN 'short' WHEN d>=180 THEN 'long' WHEN d<180 THEN 'short' ELSE 'not reported' END AS kind FROM g ORDER BY nr"
    }
   },
   {
    "id": "waits",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "The wait after each eruption",
    "inputs": { "data": "list.data"
    },
    "params": { "query": "WITH w AS (SELECT nr, t, minutes, kind, (lead(t) OVER (ORDER BY t)-t)/60.0 AS wait FROM a), k AS (SELECT * FROM w WHERE wait BETWEEN 40 AND 150)\nSELECT *, CASE WHEN t<(SELECT quantile_cont(t,0.7) FROM k) THEN 'train' ELSE 'test' END AS split FROM k ORDER BY t"
    }
   },
   {
    "id": "rule",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "The wait after a short and a long eruption",
    "inputs": { "data": "waits.data"
    },
    "params": { "query": "SELECT kind, count(*) AS eruptions, median(wait) AS wait, quantile_cont(wait,0.05) AS early, quantile_cont(wait,0.95) AS late FROM a WHERE split='train' AND kind<>'not reported' GROUP BY kind\nUNION ALL SELECT 'any', count(*), median(wait), quantile_cont(wait,0.05), quantile_cont(wait,0.95) FROM a WHERE split='train' AND kind<>'not reported' ORDER BY kind"
    }
   },
   {
    "id": "shape",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "How often each wait occurs",
    "inputs": { "data": "waits.data"
    },
    "params": { "query": "SELECT CAST(5*floor(wait/5) AS INT) AS wait, sum(CASE WHEN kind='short' THEN 1 ELSE 0 END) AS after_short, sum(CASE WHEN kind='long' THEN 1 ELSE 0 END) AS after_long FROM a WHERE kind<>'not reported' GROUP BY 1 ORDER BY 1"
    }
   },
   {
    "id": "c_shape",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Number of eruptions per wait until the next one, in steps of 5 minutes",
    "inputs": { "data": "shape.data"
    },
    "params": { "x": "wait", "primary": [  "after_short",  "after_long" ], "type": "stacked_bar", "title": "Number of eruptions per wait until the next one, in steps of 5 minutes", "names": [  {   "column": "after_short",   "name": "After a short eruption"  },  {   "column": "after_long",   "name": "After a long eruption"  } ]
    }
   },
   {
    "id": "tested",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "Every later eruption, predicted beforehand",
    "inputs": { "data": "waits.data", "data2": "rule.data", "data3": "settings_now.data"
    },
    "params": { "query": "SELECT w.t, w.kind, w.wait, w.wait-r.wait AS model, w.wait-o.wait AS one_number, w.wait-CASE WHEN w.kind='short' THEN 68 ELSE 94 END AS park, w.wait-CASE WHEN w.kind='short' THEN s.my_short ELSE s.my_long END AS mine, s.margin\nFROM a w JOIN b r ON r.kind=w.kind, (SELECT wait FROM b WHERE kind='any') o, c s WHERE w.split='test' ORDER BY w.t"
    }
   },
   {
    "id": "score",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "How often each rule was right",
    "inputs": { "data": "tested.data"
    },
    "params": { "query": "SELECT method, count(*) AS eruptions, 100.0*avg(CASE WHEN abs(off)<=margin THEN 1 ELSE 0 END) AS right_pct, avg(abs(off)) AS error FROM\n (SELECT 1 AS n, 'Same wait every time' AS method, one_number AS off, margin FROM a UNION ALL SELECT 2, 'Older rule for schools', park, margin FROM a UNION ALL SELECT 3, 'Your own rule', mine, margin FROM a UNION ALL SELECT 4, 'This model', model, margin FROM a)\nGROUP BY n, method ORDER BY n"
    }
   },
   {
    "id": "c_score",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Of every 100 forecasts, how many were right within the margin",
    "inputs": { "data": "score.data"
    },
    "params": { "x": "method", "primary": [  "right_pct" ], "type": "column", "title": "Of every 100 forecasts, how many were right within the margin", "names": [  {   "column": "right_pct",   "name": "Right within the margin (%)"  } ]
    }
   },
   {
    "id": "next",
    "module": "data.sql",
    "version": "1.0.0",
    "title": "The next eruption",
    "inputs": { "data": "list.data", "data2": "rule.data"
    },
    "params": { "query": "WITH l AS (SELECT to_timestamp(t)::TIMESTAMP AS t, kind FROM a ORDER BY nr DESC LIMIT 1), y AS (SELECT *, make_date(CAST(year(t) AS INT),3,1) AS m, make_date(CAST(year(t) AS INT),11,1) AS n FROM l),\n x AS (SELECT t, kind, CAST(m+CAST((7-dayofweek(m))%7+7 AS INT) AS TIMESTAMP)+INTERVAL 9 HOUR AS dst_on, CAST(n+CAST((7-dayofweek(n))%7 AS INT) AS TIMESTAMP)+INTERVAL 8 HOUR AS dst_off FROM y),\n p AS (SELECT x.*, t+to_seconds(CAST(round(60*wait) AS BIGINT)) AS nxt, t+to_seconds(CAST(round(60*early) AS BIGINT)) AS lo, t+to_seconds(CAST(round(60*late) AS BIGINT)) AS hi, wait FROM x JOIN b ON b.kind=CASE WHEN x.kind='not reported' THEN 'any' ELSE x.kind END)\nSELECT 'next' AS row, kind, wait, strftime((t - CASE WHEN t>=dst_on AND t<dst_off THEN INTERVAL 6 HOUR ELSE INTERVAL 7 HOUR END),'%-d %B %Y, %H:%M') AS last_local, strftime((nxt - CASE WHEN nxt>=dst_on AND nxt<dst_off THEN INTERVAL 6 HOUR ELSE INTERVAL 7 HOUR END),'%H:%M') AS next_local, strftime(nxt,'%-d %B, %H:%M') AS next_utc, strftime((lo - CASE WHEN lo>=dst_on AND lo<dst_off THEN INTERVAL 6 HOUR ELSE INTERVAL 7 HOUR END),'%H:%M') AS early_local, strftime((hi - CASE WHEN hi>=dst_on AND hi<dst_off THEN INTERVAL 6 HOUR ELSE INTERVAL 7 HOUR END),'%H:%M') AS late_local FROM p"
    }
   }
  ]
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "story": [
   {
    "type": "text",
    "text": "# When will Old Faithful erupt again?\n\n*This example was made with AI. It is for educational purposes only.* The eruptions are real, reported by volunteers of [GeyserTimes](https://geysertimes.org), and are read again each time you run the model.\n\nOld Faithful is a geyser in Yellowstone, in the United States. The last reported eruption began at {{next.last_local | row = next}}, Yellowstone time (length: {{next.kind | row = next}}). The model expects the next one at about **{{next.next_local | row = next}}** Yellowstone time ({{next.next_utc | row = next}} UTC), and in 9 of 10 cases between {{next.early_local | row = next}} and {{next.late_local | row = next}}. Is that time over? Then nobody has reported a newer one yet. Run the model again later.\n\n## The idea: a short eruption needs less time to refill\n\nAfter a short eruption much hot water is left, so the next one comes sooner. That gives two hills in the chart, and hardly anything in between."
   },
   {
    "type": "chart",
    "step": "c_shape"
   },
   {
    "type": "text",
    "text": "After a short eruption the wait is usually about **{{rule.wait | kind = short | decimals 0}} minutes**, after a long one about **{{rule.wait | kind = long | decimals 0}} minutes**. That is the whole model: two numbers, learned from the first 70% of the eruptions.\n\n## Can you do better?\n\nSet your own two waits, and see how many eruptions you would have had right."
   },
   {
    "type": "sliders",
    "text": "Your rule: **{{score.right_pct | method = Your own rule | choices | decimals 0 | unit %}}** right. This model: **{{score.right_pct | method = This model | choices | decimals 0 | unit %}}** right."
   },
   {
    "type": "text",
    "text": "## Tested on eruptions it had not seen\n\nThe last 30% of the eruptions, {{score.eruptions | method = This model | choices | decimals 0 | thousands}} with a known length, were kept apart. Each was predicted from the one before it."
   },
   {
    "type": "chart",
    "step": "c_score"
   },
   {
    "type": "text",
    "text": "On average the model was {{score.error | method = This model | choices | decimals 1}} minutes off. With the same wait every time it is {{score.error | method = Same wait every time | choices | decimals 1}} minutes. The older rule comes from a lesson of the park: 68 minutes after a short eruption, 94 after a long one. It misses more now, because the waits have become longer.\n\n## What it does not know\n\nVolunteers report what they see, so some eruptions are missing. When nobody says whether the last one was short or long, the model can only use the average wait, and is right much less often. Do not plan your visit on it: the park gives its own times.\n\n## Questions"
   },
   {
    "type": "questions"
   },
   {
    "type": "text",
    "text": "## Read more\n\n- National Park Service, [Predict Old Faithful](https://www.nps.gov/common/uploads/teachers/lessonplans/YELL_003-PredictOldFaithful.pdf): the lesson with the older rule.\n- National Park Service, [Old Faithful](https://home.nps.gov/yell/planyourvisit/exploreoldfaithful.htm): how the park predicts it.\n- Azzalini and Bowman (1990), [A look at some data on the Old Faithful geyser](https://econpapers.repec.org/RePEc:bla:jorssc:v:39:y:1990:i:3:p:357-365): a well-known study of the same two hills."
   },
   {
    "type": "calculation",
    "notes": { "list": "Reports about the same eruption are put together. Long or short is what the observer said; otherwise a timed length decides, with 3 minutes as the border.", "waits": "Waits under 40 or over 150 minutes are left out: then a report is wrong or an eruption was missed.", "rule": "The middle wait after a short and a long eruption, from the first 70%.", "tested": "How many minutes each rule was off, for the last 30%."
    }
   }
  ],
  "sliders": [
   {
    "id": "my_short",
    "label": "Your wait after a short eruption",
    "cell": { "data": "settings", "row": {  "name": "my_short" }, "column": "value"
    },
    "min": 50,
    "max": 110,
    "step": 1,
    "unit": "minutes",
    "note": "It starts at the older rule of the park."
   },
   {
    "id": "my_long",
    "label": "Your wait after a long eruption",
    "cell": { "data": "settings", "row": {  "name": "my_long" }, "column": "value"
    },
    "min": 50,
    "max": 130,
    "step": 1,
    "unit": "minutes",
    "note": "It starts at the older rule of the park."
   },
   {
    "id": "margin",
    "label": "Right when at most this far off",
    "cell": { "data": "settings", "row": {  "name": "margin" }, "column": "value"
    },
    "min": 2,
    "max": 20,
    "step": 1,
    "unit": "minutes",
    "note": "The park itself gives its times with a margin of 10 minutes.",
    "start_text": "as the park"
   }
  ],
  "questions": [
   {
    "question": "What is a short eruption?",
    "answer": "One that lasts less than 3 minutes. Most eruptions are clearly shorter or clearly longer, so the border hardly matters."
   },
   {
    "question": "Why are some eruptions left out of the test?",
    "answer": "Of some, nobody reported the length. The rule needs it, so they do not count in the test for any of the rules."
   },
   {
    "question": "Do short and long take turns?",
    "answer": "Not strictly. In these reports {{rule.eruptions | kind = long | decimals 0 | thousands}} eruptions were long and {{rule.eruptions | kind = short | decimals 0 | thousands}} short, in the part the model learned from."
   }
  ]
 }
}
