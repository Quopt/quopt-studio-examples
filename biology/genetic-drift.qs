{
 "_copyright": "Copyright (C) 2026 Quopt IT Services B.V. SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-Quopt-Commercial. Dual licensed: AGPL-3.0 or a commercial licence, see LICENSING.md. Embedded data keeps its own licence, named in each data entry (licence, attribution).",
 "qs_model": "1.0",
 "id": "genetic-drift",
 "title": "Genetic drift in a small population",
 "version": 1,
 "field": "biology",
 "description": "In a population of ten plants, chance alone decides which gene copies are passed on. Over the generations one allele is lost and the other fixed, without any selection. The model computes the exact probabilities with a Markov chain. This example was made with AI. It is for educational purposes only.",
 "data": {
  "transitions": {
   "title": "Wright–Fisher transitions",
   "description": "The chance to go from i to j copies of allele A among 20 gene copies in one generation: binomial(20, i/20). What does not move stays.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed, no observed data)",
   "embedded": {
    "columns": [
     "from",
     "to",
     "probability"
    ],
    "rows": [
     [
      "copies_01",
      "copies_00",
      0.358485922409
     ],
     [
      "copies_01",
      "copies_02",
      0.188676801268
     ],
     [
      "copies_01",
      "copies_03",
      0.059582147769
     ],
     [
      "copies_01",
      "copies_04",
      0.013327585685
     ],
     [
      "copies_01",
      "copies_05",
      0.00224464601
     ],
     [
      "copies_01",
      "copies_06",
      0.000295348159
     ],
     [
      "copies_01",
      "copies_07",
      3.108928e-05
     ],
     [
      "copies_01",
      "copies_08",
      2.658952e-06
     ],
     [
      "copies_01",
      "copies_09",
      1.86593e-07
     ],
     [
      "copies_01",
      "copies_10",
      1.0803e-08
     ],
     [
      "copies_01",
      "copies_11",
      5.17e-10
     ],
     [
      "copies_01",
      "copies_12",
      2e-11
     ],
     [
      "copies_02",
      "copies_00",
      0.121576654591
     ],
     [
      "copies_02",
      "copies_01",
      0.270170343535
     ],
     [
      "copies_02",
      "copies_03",
      0.190119871376
     ],
     [
      "copies_02",
      "copies_04",
      0.08977882815
     ],
     [
      "copies_02",
      "copies_05",
      0.03192136112
     ],
     [
      "copies_02",
      "copies_06",
      0.008867044756
     ],
     [
      "copies_02",
      "copies_07",
      0.00197045439
     ],
     [
      "copies_02",
      "copies_08",
      0.000355776487
     ],
     [
      "copies_02",
      "copies_09",
      5.2707628e-05
     ],
     [
      "copies_02",
      "copies_10",
      6.442043e-06
     ],
     [
      "copies_02",
      "copies_11",
      6.50711e-07
     ],
     [
      "copies_02",
      "copies_12",
      5.4226e-08
     ],
     [
      "copies_02",
      "copies_13",
      3.708e-09
     ],
     [
      "copies_02",
      "copies_14",
      2.06e-10
     ],
     [
      "copies_02",
      "copies_15",
      9e-12
     ],
     [
      "copies_03",
      "copies_00",
      0.038759531085
     ],
     [
      "copies_03",
      "copies_01",
      0.136798345004
     ],
     [
      "copies_03",
      "copies_02",
      0.229338401919
     ],
     [
      "copies_03",
      "copies_04",
      0.182121672112
     ],
     [
      "copies_03",
      "copies_05",
      0.102845179546
     ],
     [
      "copies_03",
      "copies_06",
      0.045372873329
     ],
     [
      "copies_03",
      "copies_07",
      0.016013955293
     ],
     [
      "copies_03",
      "copies_08",
      0.004592237179
     ],
     [
      "copies_03",
      "copies_09",
      0.001080526395
     ],
     [
      "copies_03",
      "copies_10",
      0.000209749241
     ],
     [
      "copies_03",
      "copies_11",
      3.3649611e-05
     ],
     [
      "copies_03",
      "copies_12",
      4.453625e-06
     ],
     [
      "copies_03",
      "copies_13",
      4.83652e-07
     ],
     [
      "copies_03",
      "copies_14",
      4.2675e-08
     ],
     [
      "copies_03",
      "copies_15",
      3.012e-09
     ],
     [
      "copies_03",
      "copies_16",
      1.66e-10
     ],
     [
      "copies_03",
      "copies_17",
      7e-12
     ],
     [
      "copies_04",
      "copies_00",
      0.011529215046
     ],
     [
      "copies_04",
      "copies_01",
      0.05764607523
     ],
     [
      "copies_04",
      "copies_02",
      0.136909428672
     ],
     [
      "copies_04",
      "copies_03",
      0.205364143008
     ],
     [
      "copies_04",
      "copies_05",
      0.174559521557
     ],
     [
      "copies_04",
      "copies_06",
      0.109099700973
     ],
     [
      "copies_04",
      "copies_07",
      0.054549850487
     ],
     [
      "copies_04",
      "copies_08",
      0.02216087676
     ],
     [
      "copies_04",
      "copies_09",
      0.00738695892
     ],
     [
      "copies_04",
      "copies_10",
      0.002031413703
     ],
     [
      "copies_04",
      "copies_11",
      0.000461684933
     ],
     [
      "copies_04",
      "copies_12",
      8.6565925e-05
     ],
     [
      "copies_04",
      "copies_13",
      1.3317835e-05
     ],
     [
      "copies_04",
      "copies_14",
      1.664729e-06
     ],
     [
      "copies_04",
      "copies_15",
      1.66473e-07
     ],
     [
      "copies_04",
      "copies_16",
      1.3006e-08
     ],
     [
      "copies_04",
      "copies_17",
      7.65e-10
     ],
     [
      "copies_04",
      "copies_18",
      3.2e-11
     ],
     [
      "copies_05",
      "copies_00",
      0.003171211939
     ],
     [
      "copies_05",
      "copies_01",
      0.021141412926
     ],
     [
      "copies_05",
      "copies_02",
      0.0669478076
     ],
     [
      "copies_05",
      "copies_03",
      0.133895615199
     ],
     [
      "copies_05",
      "copies_04",
      0.189685454866
     ],
     [
      "copies_05",
      "copies_06",
      0.168609293214
     ],
     [
      "copies_05",
      "copies_07",
      0.112406195476
     ],
     [
      "copies_05",
      "copies_08",
      0.060886689216
     ],
     [
      "copies_05",
      "copies_09",
      0.027060750763
     ],
     [
      "copies_05",
      "copies_10",
      0.00992227528
     ],
     [
      "copies_05",
      "copies_11",
      0.003006750085
     ],
     [
      "copies_05",
      "copies_12",
      0.000751687521
     ],
     [
      "copies_05",
      "copies_13",
      0.000154192312
     ],
     [
      "copies_05",
      "copies_14",
      2.5698719e-05
     ],
     [
      "copies_05",
      "copies_15",
      3.426496e-06
     ],
     [
      "copies_05",
      "copies_16",
      3.56927e-07
     ],
     [
      "copies_05",
      "copies_17",
      2.7994e-08
     ],
     [
      "copies_05",
      "copies_18",
      1.555e-09
     ],
     [
      "copies_05",
      "copies_19",
      5.5e-11
     ],
     [
      "copies_06",
      "copies_00",
      0.000797922663
     ],
     [
      "copies_06",
      "copies_01",
      0.006839337111
     ],
     [
      "copies_06",
      "copies_02",
      0.027845872524
     ],
     [
      "copies_06",
      "copies_03",
      0.071603672205
     ],
     [
      "copies_06",
      "copies_04",
      0.130420974374
     ],
     [
      "copies_06",
      "copies_05",
      0.17886305057
     ],
     [
      "copies_06",
      "copies_07",
      0.164261985217
     ],
     [
      "copies_06",
      "copies_08",
      0.114396739705
     ],
     [
      "copies_06",
      "copies_09",
      0.065369565546
     ],
     [
      "copies_06",
      "copies_10",
      0.0308170809
     ],
     [
      "copies_06",
      "copies_11",
      0.012006654896
     ],
     [
      "copies_06",
      "copies_12",
      0.003859281931
     ],
     [
      "copies_06",
      "copies_13",
      0.001017832597
     ],
     [
      "copies_06",
      "copies_14",
      0.000218106985
     ],
     [
      "copies_06",
      "copies_15",
      3.7389769e-05
     ],
     [
      "copies_06",
      "copies_16",
      5.007558e-06
     ],
     [
      "copies_06",
      "copies_17",
      5.04964e-07
     ],
     [
      "copies_06",
      "copies_18",
      3.6069e-08
     ],
     [
      "copies_06",
      "copies_19",
      1.627e-09
     ],
     [
      "copies_06",
      "copies_20",
      3.5e-11
     ],
     [
      "copies_07",
      "copies_00",
      0.000181245458
     ],
     [
      "copies_07",
      "copies_01",
      0.001951874167
     ],
     [
      "copies_07",
      "copies_02",
      0.009984587085
     ],
     [
      "copies_07",
      "copies_03",
      0.032257896736
     ],
     [
      "copies_07",
      "copies_04",
      0.073820955992
     ],
     [
      "copies_07",
      "copies_05",
      0.12719918571
     ],
     [
      "copies_07",
      "copies_06",
      0.171229673071
     ],
     [
      "copies_07",
      "copies_08",
      0.161351038086
     ],
     [
      "copies_07",
      "copies_09",
      0.115841770933
     ],
     [
      "copies_07",
      "copies_10",
      0.068613972014
     ],
     [
      "copies_07",
      "copies_11",
      0.033587259028
     ],
     [
      "copies_07",
      "copies_12",
      0.013564085377
     ],
     [
      "copies_07",
      "copies_13",
      0.004494608172
     ],
     [
      "copies_07",
      "copies_14",
      0.001210086816
     ],
     [
      "copies_07",
      "copies_15",
      0.000260634083
     ],
     [
      "copies_07",
      "copies_16",
      4.3856697e-05
     ],
     [
      "copies_07",
      "copies_17",
      5.556505e-06
     ],
     [
      "copies_07",
      "copies_18",
      4.98661e-07
     ],
     [
      "copies_07",
      "copies_19",
      2.8264e-08
     ],
     [
      "copies_07",
      "copies_20",
      7.61e-10
     ],
     [
      "copies_08",
      "copies_00",
      3.6561584e-05
     ],
     [
      "copies_08",
      "copies_01",
      0.000487487792
     ],
     [
      "copies_08",
      "copies_02",
      0.003087422683
     ],
     [
      "copies_08",
      "copies_03",
      0.012349690731
     ],
     [
      "copies_08",
      "copies_04",
      0.034990790404
     ],
     [
      "copies_08",
      "copies_05",
      0.074647019529
     ],
     [
      "copies_08",
      "copies_06",
      0.124411699215
     ],
     [
      "copies_08",
      "copies_07",
      0.16588226562
     ],
     [
      "copies_08",
      "copies_09",
      0.159738478004
     ],
     [
      "copies_08",
      "copies_10",
      0.117141550536
     ],
     [
      "copies_08",
      "copies_11",
      0.070994879113
     ],
     [
      "copies_08",
      "copies_12",
      0.035497439556
     ],
     [
      "copies_08",
      "copies_13",
      0.014563052126
     ],
     [
      "copies_08",
      "copies_14",
      0.004854350709
     ],
     [
      "copies_08",
      "copies_15",
      0.001294493522
     ],
     [
      "copies_08",
      "copies_16",
      0.00026968615
     ],
     [
      "copies_08",
      "copies_17",
      4.230371e-05
     ],
     [
      "copies_08",
      "copies_18",
      4.700412e-06
     ],
     [
      "copies_08",
      "copies_19",
      3.29853e-07
     ],
     [
      "copies_08",
      "copies_20",
      1.0995e-08
     ],
     [
      "copies_09",
      "copies_00",
      6.415844e-06
     ],
     [
      "copies_09",
      "copies_01",
      0.000104986537
     ],
     [
      "copies_09",
      "copies_02",
      0.000816031718
     ],
     [
      "copies_09",
      "copies_03",
      0.004005973887
     ],
     [
      "copies_09",
      "copies_04",
      0.013929863745
     ],
     [
      "copies_09",
      "copies_05",
      0.036470915987
     ],
     [
      "copies_09",
      "copies_06",
      0.074599600883
     ],
     [
      "copies_09",
      "copies_07",
      0.122072074172
     ],
     [
      "copies_09",
      "copies_08",
      0.162300371343
     ],
     [
      "copies_09",
      "copies_10",
      0.1593494555
     ],
     [
      "copies_09",
      "copies_11",
      0.118524388388
     ],
     [
      "copies_09",
      "copies_12",
      0.072730874693
     ],
     [
      "copies_09",
      "copies_13",
      0.036619741104
     ],
     [
      "copies_09",
      "copies_14",
      0.014980803179
     ],
     [
      "copies_09",
      "copies_15",
      0.004902808313
     ],
     [
      "copies_09",
      "copies_16",
      0.001253558944
     ],
     [
      "copies_09",
      "copies_17",
      0.000241326855
     ],
     [
      "copies_09",
      "copies_18",
      3.2908208e-05
     ],
     [
      "copies_09",
      "copies_19",
      2.8342e-06
     ],
     [
      "copies_09",
      "copies_20",
      1.15945e-07
     ],
     [
      "copies_10",
      "copies_00",
      9.53674e-07
     ],
     [
      "copies_10",
      "copies_01",
      1.9073486e-05
     ],
     [
      "copies_10",
      "copies_02",
      0.00018119812
     ],
     [
      "copies_10",
      "copies_03",
      0.001087188721
     ],
     [
      "copies_10",
      "copies_04",
      0.004620552063
     ],
     [
      "copies_10",
      "copies_05",
      0.014785766602
     ],
     [
      "copies_10",
      "copies_06",
      0.036964416504
     ],
     [
      "copies_10",
      "copies_07",
      0.073928833008
     ],
     [
      "copies_10",
      "copies_08",
      0.120134353638
     ],
     [
      "copies_10",
      "copies_09",
      0.160179138184
     ],
     [
      "copies_10",
      "copies_11",
      0.160179138184
     ],
     [
      "copies_10",
      "copies_12",
      0.120134353638
     ],
     [
      "copies_10",
      "copies_13",
      0.073928833008
     ],
     [
      "copies_10",
      "copies_14",
      0.036964416504
     ],
     [
      "copies_10",
      "copies_15",
      0.014785766602
     ],
     [
      "copies_10",
      "copies_16",
      0.004620552063
     ],
     [
      "copies_10",
      "copies_17",
      0.001087188721
     ],
     [
      "copies_10",
      "copies_18",
      0.00018119812
     ],
     [
      "copies_10",
      "copies_19",
      1.9073486e-05
     ],
     [
      "copies_10",
      "copies_20",
      9.53674e-07
     ],
     [
      "copies_11",
      "copies_00",
      1.15945e-07
     ],
     [
      "copies_11",
      "copies_01",
      2.8342e-06
     ],
     [
      "copies_11",
      "copies_02",
      3.2908208e-05
     ],
     [
      "copies_11",
      "copies_03",
      0.000241326855
     ],
     [
      "copies_11",
      "copies_04",
      0.001253558944
     ],
     [
      "copies_11",
      "copies_05",
      0.004902808313
     ],
     [
      "copies_11",
      "copies_06",
      0.014980803179
     ],
     [
      "copies_11",
      "copies_07",
      0.036619741104
     ],
     [
      "copies_11",
      "copies_08",
      0.072730874693
     ],
     [
      "copies_11",
      "copies_09",
      0.118524388388
     ],
     [
      "copies_11",
      "copies_10",
      0.1593494555
     ],
     [
      "copies_11",
      "copies_12",
      0.162300371343
     ],
     [
      "copies_11",
      "copies_13",
      0.122072074172
     ],
     [
      "copies_11",
      "copies_14",
      0.074599600883
     ],
     [
      "copies_11",
      "copies_15",
      0.036470915987
     ],
     [
      "copies_11",
      "copies_16",
      0.013929863745
     ],
     [
      "copies_11",
      "copies_17",
      0.004005973887
     ],
     [
      "copies_11",
      "copies_18",
      0.000816031718
     ],
     [
      "copies_11",
      "copies_19",
      0.000104986537
     ],
     [
      "copies_11",
      "copies_20",
      6.415844e-06
     ],
     [
      "copies_12",
      "copies_00",
      1.0995e-08
     ],
     [
      "copies_12",
      "copies_01",
      3.29853e-07
     ],
     [
      "copies_12",
      "copies_02",
      4.700412e-06
     ],
     [
      "copies_12",
      "copies_03",
      4.230371e-05
     ],
     [
      "copies_12",
      "copies_04",
      0.00026968615
     ],
     [
      "copies_12",
      "copies_05",
      0.001294493522
     ],
     [
      "copies_12",
      "copies_06",
      0.004854350709
     ],
     [
      "copies_12",
      "copies_07",
      0.014563052126
     ],
     [
      "copies_12",
      "copies_08",
      0.035497439556
     ],
     [
      "copies_12",
      "copies_09",
      0.070994879113
     ],
     [
      "copies_12",
      "copies_10",
      0.117141550536
     ],
     [
      "copies_12",
      "copies_11",
      0.159738478004
     ],
     [
      "copies_12",
      "copies_13",
      0.16588226562
     ],
     [
      "copies_12",
      "copies_14",
      0.124411699215
     ],
     [
      "copies_12",
      "copies_15",
      0.074647019529
     ],
     [
      "copies_12",
      "copies_16",
      0.034990790404
     ],
     [
      "copies_12",
      "copies_17",
      0.012349690731
     ],
     [
      "copies_12",
      "copies_18",
      0.003087422683
     ],
     [
      "copies_12",
      "copies_19",
      0.000487487792
     ],
     [
      "copies_12",
      "copies_20",
      3.6561584e-05
     ],
     [
      "copies_13",
      "copies_00",
      7.61e-10
     ],
     [
      "copies_13",
      "copies_01",
      2.8264e-08
     ],
     [
      "copies_13",
      "copies_02",
      4.98661e-07
     ],
     [
      "copies_13",
      "copies_03",
      5.556505e-06
     ],
     [
      "copies_13",
      "copies_04",
      4.3856697e-05
     ],
     [
      "copies_13",
      "copies_05",
      0.000260634083
     ],
     [
      "copies_13",
      "copies_06",
      0.001210086816
     ],
     [
      "copies_13",
      "copies_07",
      0.004494608172
     ],
     [
      "copies_13",
      "copies_08",
      0.013564085377
     ],
     [
      "copies_13",
      "copies_09",
      0.033587259028
     ],
     [
      "copies_13",
      "copies_10",
      0.068613972014
     ],
     [
      "copies_13",
      "copies_11",
      0.115841770933
     ],
     [
      "copies_13",
      "copies_12",
      0.161351038086
     ],
     [
      "copies_13",
      "copies_14",
      0.171229673071
     ],
     [
      "copies_13",
      "copies_15",
      0.12719918571
     ],
     [
      "copies_13",
      "copies_16",
      0.073820955992
     ],
     [
      "copies_13",
      "copies_17",
      0.032257896736
     ],
     [
      "copies_13",
      "copies_18",
      0.009984587085
     ],
     [
      "copies_13",
      "copies_19",
      0.001951874167
     ],
     [
      "copies_13",
      "copies_20",
      0.000181245458
     ],
     [
      "copies_14",
      "copies_00",
      3.5e-11
     ],
     [
      "copies_14",
      "copies_01",
      1.627e-09
     ],
     [
      "copies_14",
      "copies_02",
      3.6069e-08
     ],
     [
      "copies_14",
      "copies_03",
      5.04964e-07
     ],
     [
      "copies_14",
      "copies_04",
      5.007558e-06
     ],
     [
      "copies_14",
      "copies_05",
      3.7389769e-05
     ],
     [
      "copies_14",
      "copies_06",
      0.000218106985
     ],
     [
      "copies_14",
      "copies_07",
      0.001017832597
     ],
     [
      "copies_14",
      "copies_08",
      0.003859281931
     ],
     [
      "copies_14",
      "copies_09",
      0.012006654896
     ],
     [
      "copies_14",
      "copies_10",
      0.0308170809
     ],
     [
      "copies_14",
      "copies_11",
      0.065369565546
     ],
     [
      "copies_14",
      "copies_12",
      0.114396739705
     ],
     [
      "copies_14",
      "copies_13",
      0.164261985217
     ],
     [
      "copies_14",
      "copies_15",
      0.17886305057
     ],
     [
      "copies_14",
      "copies_16",
      0.130420974374
     ],
     [
      "copies_14",
      "copies_17",
      0.071603672205
     ],
     [
      "copies_14",
      "copies_18",
      0.027845872524
     ],
     [
      "copies_14",
      "copies_19",
      0.006839337111
     ],
     [
      "copies_14",
      "copies_20",
      0.000797922663
     ],
     [
      "copies_15",
      "copies_01",
      5.5e-11
     ],
     [
      "copies_15",
      "copies_02",
      1.555e-09
     ],
     [
      "copies_15",
      "copies_03",
      2.7994e-08
     ],
     [
      "copies_15",
      "copies_04",
      3.56927e-07
     ],
     [
      "copies_15",
      "copies_05",
      3.426496e-06
     ],
     [
      "copies_15",
      "copies_06",
      2.5698719e-05
     ],
     [
      "copies_15",
      "copies_07",
      0.000154192312
     ],
     [
      "copies_15",
      "copies_08",
      0.000751687521
     ],
     [
      "copies_15",
      "copies_09",
      0.003006750085
     ],
     [
      "copies_15",
      "copies_10",
      0.00992227528
     ],
     [
      "copies_15",
      "copies_11",
      0.027060750763
     ],
     [
      "copies_15",
      "copies_12",
      0.060886689216
     ],
     [
      "copies_15",
      "copies_13",
      0.112406195476
     ],
     [
      "copies_15",
      "copies_14",
      0.168609293214
     ],
     [
      "copies_15",
      "copies_16",
      0.189685454866
     ],
     [
      "copies_15",
      "copies_17",
      0.133895615199
     ],
     [
      "copies_15",
      "copies_18",
      0.0669478076
     ],
     [
      "copies_15",
      "copies_19",
      0.021141412926
     ],
     [
      "copies_15",
      "copies_20",
      0.003171211939
     ],
     [
      "copies_16",
      "copies_02",
      3.2e-11
     ],
     [
      "copies_16",
      "copies_03",
      7.65e-10
     ],
     [
      "copies_16",
      "copies_04",
      1.3006e-08
     ],
     [
      "copies_16",
      "copies_05",
      1.66473e-07
     ],
     [
      "copies_16",
      "copies_06",
      1.664729e-06
     ],
     [
      "copies_16",
      "copies_07",
      1.3317835e-05
     ],
     [
      "copies_16",
      "copies_08",
      8.6565925e-05
     ],
     [
      "copies_16",
      "copies_09",
      0.000461684933
     ],
     [
      "copies_16",
      "copies_10",
      0.002031413703
     ],
     [
      "copies_16",
      "copies_11",
      0.00738695892
     ],
     [
      "copies_16",
      "copies_12",
      0.02216087676
     ],
     [
      "copies_16",
      "copies_13",
      0.054549850487
     ],
     [
      "copies_16",
      "copies_14",
      0.109099700973
     ],
     [
      "copies_16",
      "copies_15",
      0.174559521557
     ],
     [
      "copies_16",
      "copies_17",
      0.205364143008
     ],
     [
      "copies_16",
      "copies_18",
      0.136909428672
     ],
     [
      "copies_16",
      "copies_19",
      0.05764607523
     ],
     [
      "copies_16",
      "copies_20",
      0.011529215046
     ],
     [
      "copies_17",
      "copies_03",
      7e-12
     ],
     [
      "copies_17",
      "copies_04",
      1.66e-10
     ],
     [
      "copies_17",
      "copies_05",
      3.012e-09
     ],
     [
      "copies_17",
      "copies_06",
      4.2675e-08
     ],
     [
      "copies_17",
      "copies_07",
      4.83652e-07
     ],
     [
      "copies_17",
      "copies_08",
      4.453625e-06
     ],
     [
      "copies_17",
      "copies_09",
      3.3649611e-05
     ],
     [
      "copies_17",
      "copies_10",
      0.000209749241
     ],
     [
      "copies_17",
      "copies_11",
      0.001080526395
     ],
     [
      "copies_17",
      "copies_12",
      0.004592237179
     ],
     [
      "copies_17",
      "copies_13",
      0.016013955293
     ],
     [
      "copies_17",
      "copies_14",
      0.045372873329
     ],
     [
      "copies_17",
      "copies_15",
      0.102845179546
     ],
     [
      "copies_17",
      "copies_16",
      0.182121672112
     ],
     [
      "copies_17",
      "copies_18",
      0.229338401919
     ],
     [
      "copies_17",
      "copies_19",
      0.136798345004
     ],
     [
      "copies_17",
      "copies_20",
      0.038759531085
     ],
     [
      "copies_18",
      "copies_05",
      9e-12
     ],
     [
      "copies_18",
      "copies_06",
      2.06e-10
     ],
     [
      "copies_18",
      "copies_07",
      3.708e-09
     ],
     [
      "copies_18",
      "copies_08",
      5.4226e-08
     ],
     [
      "copies_18",
      "copies_09",
      6.50711e-07
     ],
     [
      "copies_18",
      "copies_10",
      6.442043e-06
     ],
     [
      "copies_18",
      "copies_11",
      5.2707628e-05
     ],
     [
      "copies_18",
      "copies_12",
      0.000355776487
     ],
     [
      "copies_18",
      "copies_13",
      0.00197045439
     ],
     [
      "copies_18",
      "copies_14",
      0.008867044756
     ],
     [
      "copies_18",
      "copies_15",
      0.03192136112
     ],
     [
      "copies_18",
      "copies_16",
      0.08977882815
     ],
     [
      "copies_18",
      "copies_17",
      0.190119871376
     ],
     [
      "copies_18",
      "copies_19",
      0.270170343535
     ],
     [
      "copies_18",
      "copies_20",
      0.121576654591
     ],
     [
      "copies_19",
      "copies_08",
      2e-11
     ],
     [
      "copies_19",
      "copies_09",
      5.17e-10
     ],
     [
      "copies_19",
      "copies_10",
      1.0803e-08
     ],
     [
      "copies_19",
      "copies_11",
      1.86593e-07
     ],
     [
      "copies_19",
      "copies_12",
      2.658952e-06
     ],
     [
      "copies_19",
      "copies_13",
      3.108928e-05
     ],
     [
      "copies_19",
      "copies_14",
      0.000295348159
     ],
     [
      "copies_19",
      "copies_15",
      0.00224464601
     ],
     [
      "copies_19",
      "copies_16",
      0.013327585685
     ],
     [
      "copies_19",
      "copies_17",
      0.059582147769
     ],
     [
      "copies_19",
      "copies_18",
      0.188676801268
     ],
     [
      "copies_19",
      "copies_20",
      0.358485922409
     ]
    ]
   }
  },
  "start": {
   "title": "Start",
   "description": "Half the copies are allele A at the start.",
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (computed, no observed data)",
   "embedded": {
    "columns": [
     "state",
     "value"
    ],
    "rows": [
     [
      "copies_10",
      1
     ]
    ]
   }
  },
  "copies": {
   "title": "Numbers of copies",
   "description": "The 21 possible numbers of copies of A. One row per number.",
   "embedded": {
    "columns": [
     "state",
     "copies"
    ],
    "rows": [
     [
      "copies_00",
      0
     ],
     [
      "copies_01",
      1
     ],
     [
      "copies_02",
      2
     ],
     [
      "copies_03",
      3
     ],
     [
      "copies_04",
      4
     ],
     [
      "copies_05",
      5
     ],
     [
      "copies_06",
      6
     ],
     [
      "copies_07",
      7
     ],
     [
      "copies_08",
      8
     ],
     [
      "copies_09",
      9
     ],
     [
      "copies_10",
      10
     ],
     [
      "copies_11",
      11
     ],
     [
      "copies_12",
      12
     ],
     [
      "copies_13",
      13
     ],
     [
      "copies_14",
      14
     ],
     [
      "copies_15",
      15
     ],
     [
      "copies_16",
      16
     ],
     [
      "copies_17",
      17
     ],
     [
      "copies_18",
      18
     ],
     [
      "copies_19",
      19
     ],
     [
      "copies_20",
      20
     ]
    ]
   },
   "licence": "CC0-1.0",
   "attribution": "Quopt Studio example (illustrative values)"
  },
  "choice": {
   "title": "Your start",
   "description": "The number of copies of A at the start.",
   "embedded": {
    "columns": [
     "name",
     "value"
    ],
    "rows": [
     [
      "start_copies",
      10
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
  "id": "genetic-drift",
  "title": "Genetic drift in a small population",
  "steps": [
   {
    "id": "choice",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "Your start",
    "params": {
     "data": "choice"
    }
   },
   {
    "id": "choice_row",
    "module": "data.pivot",
    "version": "1.0.0",
    "title": "Your start in one row",
    "inputs": {
     "data": "choice.data"
    },
    "params": {
     "rows": [],
     "key": "name",
     "values": "value",
     "fn": "first"
    }
   },
   {
    "id": "copies",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "title": "The possible numbers of copies",
    "params": {
     "data": "copies"
    }
   },
   {
    "id": "with_choice",
    "module": "data.join",
    "version": "1.0.0",
    "title": "Every number with your start",
    "inputs": {
     "left": "copies.data",
     "right": "choice_row.data"
    },
    "params": {
     "how": "cross"
    }
   },
   {
    "id": "start_value",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Where the population starts",
    "inputs": {
     "data": "with_choice.data"
    },
    "params": {
     "name": "value",
     "expr": "1 if copies == start_copies else 0"
    }
   },
   {
    "id": "start",
    "module": "data.select",
    "version": "1.0.0",
    "title": "The start",
    "inputs": {
     "data": "start_value.data"
    },
    "params": {
     "others": "drop",
     "columns": [
      {
       "column": "state"
      },
      {
       "column": "value"
      }
     ]
    }
   },
   {
    "id": "tr",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "transitions"
    }
   },
   {
    "id": "st",
    "module": "io.embedded_source",
    "version": "1.0.0",
    "params": {
     "data": "start"
    }
   },
   {
    "id": "chain",
    "module": "sim.markov",
    "version": "1.0.0",
    "title": "Generation by generation",
    "inputs": {
     "transitions": "tr.data",
     "start": "start.data"
    },
    "params": {
     "periods": 100
    }
   },
   {
    "id": "later",
    "module": "data.filter",
    "version": "1.0.1",
    "title": "After ten generations",
    "inputs": {
     "data": "chain.states"
    },
    "params": {
     "where": [
      {
       "column": "period",
       "op": "==",
       "value": 10
      }
     ]
    }
   },
   {
    "id": "later_n",
    "module": "data.join",
    "version": "1.0.0",
    "title": "With the number of copies",
    "inputs": {
     "left": "later.data",
     "right": "copies.data"
    },
    "params": {
     "how": "inner",
     "on": [
      "state"
     ]
    }
   },
   {
    "id": "later_pct",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Chance, %",
    "inputs": {
     "data": "later_n.data"
    },
    "params": {
     "name": "chance",
     "expr": "100 * share"
    }
   },
   {
    "id": "in_order",
    "module": "data.sort",
    "version": "1.0.0",
    "title": "In order of the number of copies",
    "inputs": {
     "data": "later_pct.data"
    },
    "params": {
     "by": [
      {
       "column": "copies"
      }
     ]
    }
   },
   {
    "id": "c_ten",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chance, %",
    "inputs": {
     "data": "in_order.data"
    },
    "params": {
     "x": "copies",
     "primary": [
      "chance"
     ],
     "type": "bar",
     "names": [
      {
       "column": "chance",
       "name": "Chance, %"
      }
     ],
     "colours": [
      {
       "name": "chance",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Copies of A after ten generations, chance in %"
    }
   },
   {
    "id": "gone",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "One of the two is gone",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "name": "gone",
     "expr": "copies_00 + copies_20"
    }
   },
   {
    "id": "percent_a",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Only A is left, %",
    "inputs": {
     "data": "gone.data"
    },
    "params": {
     "name": "only_a",
     "expr": "100 * copies_20"
    }
   },
   {
    "id": "percents",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "A is lost, %",
    "inputs": {
     "data": "percent_a.data"
    },
    "params": {
     "name": "lost_a",
     "expr": "100 * copies_00"
    }
   },
   {
    "id": "mixed",
    "module": "data.compute",
    "version": "1.0.0",
    "title": "Both are left, %",
    "inputs": {
     "data": "percents.data"
    },
    "params": {
     "name": "both_left",
     "expr": "100 * (1 - gone)"
    }
   },
   {
    "id": "c_only_a",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Only A is left, %",
    "inputs": {
     "data": "mixed.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "only_a"
     ],
     "type": "line",
     "names": [
      {
       "column": "only_a",
       "name": "Only A is left, %"
      }
     ],
     "colours": [
      {
       "name": "only_a",
       "colour": "blue"
      }
     ],
     "chart_size": "medium",
     "title": "Chance that only A is left, %"
    }
   },
   {
    "id": "c_fate",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "What becomes of A",
    "inputs": {
     "data": "mixed.data"
    },
    "params": {
     "x": "period",
     "primary": [
      "both_left",
      "only_a",
      "lost_a"
     ],
     "type": "lines",
     "names": [
      {
       "column": "both_left",
       "name": "Both forms are left"
      },
      {
       "column": "only_a",
       "name": "Only A is left"
      },
      {
       "column": "lost_a",
       "name": "A is lost"
      }
     ],
     "colours": [
      {
       "name": "both_left",
       "colour": "grey"
      },
      {
       "name": "only_a",
       "colour": "blue"
      },
      {
       "name": "lost_a",
       "colour": "orange"
      }
     ],
     "chart_size": "medium",
     "title": "Chance per generation, %"
    }
   },
   {
    "id": "chart",
    "module": "viz.chart",
    "version": "1.0.0",
    "title": "Chance that allele A is lost, fixed, or still at 10 copies",
    "inputs": {
     "data": "chain.series"
    },
    "params": {
     "x": "period",
     "primary": [
      "copies_00",
      "copies_20",
      "copies_10"
     ]
    }
   }
  ]
 },
 "analyses": [],
 "provenance": {
  "notes": "The Wright–Fisher model takes a population of N diploid individuals, so 2N gene copies. Each generation draws 2N copies at random from the previous one, so the number of copies of allele A in the next generation is binomial(2N, p).\n\nEvery state is reachable from every other, except 0 and 2N: once an allele is lost or fixed it stays so (absorbing states). The chance that A is eventually fixed equals its starting share. On average fixation takes about 4N generations; in a small population drift is fast and can override weak selection.\n\nThe Markov chain step computes, generation by generation, the probability of every number of copies: not one random history but all of them at once.\n\nReferences: Wright, S. (1931). Evolution in Mendelian populations. Genetics, 16(2), 97–159; Fisher, R. A. (1930). The Genetical Theory of Natural Selection. Clarendon Press; Hartl, D. L., & Clark, A. G. (2007). Principles of Population Genetics (4th ed.), ch. 3. Sinauer\n\nData: The transition probabilities are computed from the binomial distribution; no observed data.",
  "theory": "The Wright–Fisher model takes a population of N diploid individuals, so 2N gene copies. Each generation draws 2N copies at random from the previous one, so the number of copies of allele A in the next generation is binomial(2N, p).\n\nEvery state is reachable from every other, except 0 and 2N: once an allele is lost or fixed it stays so (absorbing states). The chance that A is eventually fixed equals its starting share. On average fixation takes about 4N generations; in a small population drift is fast and can override weak selection.\n\nThe Markov chain step computes, generation by generation, the probability of every number of copies: not one random history but all of them at once.",
  "references": [
   "Wright, S. (1931). Evolution in Mendelian populations. Genetics, 16(2), 97–159",
   "Fisher, R. A. (1930). The Genetical Theory of Natural Selection. Clarendon Press",
   "Hartl, D. L., & Clark, A. G. (2007). Principles of Population Genetics (4th ed.), ch. 3. Sinauer"
  ],
  "exercises": [
   "After how many generations is the chance of fixation of either allele above 50 %?",
   "Change the start to 5 copies. What is the long-run chance that A is fixed? Compare with 5/20.",
   "Look at the absorption output: how many generations does fixation take on average? Compare with 4N = 40."
  ],
  "data": "The transition probabilities are computed from the binomial distribution; no observed data."
 },
 "notebook": {
  "cells": [],
  "view": {
   "open": true
  },
  "sliders": [
   {
    "id": "start_copies",
    "label": "Copies of A at the start, out of 20",
    "cell": {
     "data": "choice",
     "row": {
      "name": "start_copies"
     },
     "column": "value"
    },
    "min": 1,
    "max": 19,
    "step": 1,
    "unit": "copies",
    "note": "A new mutation starts with a single copy.",
    "min_text": "a new mutation",
    "max_text": "nearly fixed"
   }
  ],
  "story": [
   {
    "type": "text",
    "text": "# When chance decides which gene stays\n\n*This example was made with AI. It is for educational purposes only.*\n\nA small population has ten plants. A gene comes in two forms, A and a, and each plant carries two copies: twenty copies in all, ten of each. Neither form is better. Still, after {{chain.series.period | period = last | decimals 0 | thousands}} generations the chance that one of the two is gone is {{gone.gone | period = 100 | percent | decimals 1 | thousands}}.\n\n**What you learn here:** what genetic drift is, why it is strong in small populations, and what a chance per generation adds up to."
   },
   {
    "type": "chart",
    "step": "c_fate"
   },
   {
    "type": "text",
    "text": "## How the model works\n\nEvery new plant gets its copies at random from the plants before it. So the next generation is like drawing twenty times from a bag with ten blue and ten orange marbles, putting each marble back.\n\nYou will not often draw exactly ten blue ones. Say you draw twelve: then the next bag has twelve blue marbles, and the draw starts from there. There is no force that brings it back to ten. Once the bag has one colour, it stays that way.\n\nThe model does not draw at random. It works out the chance of every number of copies, in every generation. That is a **Markov chain**."
   },
   {
    "type": "text",
    "text": "## Start with a rare form\n\nPredict first, then move the sliders.\n\n1. Start with 5 of the 20 copies. What is the chance that only A is left in the end?\n2. Start with a single copy. Is a new mutation lost for certain?"
   },
   {
    "type": "sliders",
    "text": "**Only A is left after 100 generations:** {{mixed.only_a | period = 100 | decimals 1 | thousands}}%, with your choices **{{mixed.only_a | period = 100 | choices | decimals 1 | thousands}}%**\n\n**A is lost after 100 generations:** {{mixed.lost_a | period = 100 | decimals 1 | thousands}}%, with your choices **{{mixed.lost_a | period = 100 | choices | decimals 1 | thousands}}%**"
   },
   {
    "type": "chart",
    "step": "c_only_a"
   },
   {
    "type": "chart",
    "step": "c_ten"
   },
   {
    "type": "text",
    "text": "## What you have seen\n\nIn the end the chance that A stays is simply its share at the start: 5 of 20 copies gives 25%. A new mutation is lost 19 times out of 20, and still wins once in a while, without being any better."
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
    "text": "## Work it out yourself\n\n1. **Do it:** put ten marbles of each colour in a bag. Draw one, note it, put it back, twenty times. Fill the bag again with what you drew and repeat. How many rounds until one colour is left?\n2. **By hand:** with 4 of the 20 copies at the start, what is the chance that A stays in the end? *(4 ÷ 20 = 20%.)*\n3. **Discuss:** a rare animal has two groups of ten in two forests. Would you bring them together?"
   },
   {
    "type": "calculation",
    "notes": {
     "chain": "Multiplies the chances of this generation by the chances of every step to the next."
    }
   },
   {
    "type": "text",
    "text": "## What this model leaves out\n\nThe size stays at ten plants, nobody moves in or out, there is no new mutation and no form is better than the other. In real populations not every plant has the same chance of offspring, which makes drift even stronger."
   },
   {
    "type": "text",
    "text": "## Read more\n\n**The source**\n\n- Wright, S. (1931). [Evolution in Mendelian populations](https://pmc.ncbi.nlm.nih.gov/articles/1201091). *Genetics*, 16(2), 97–159.\n- Fisher, R. A. (1930). *The Genetical Theory of Natural Selection*. Clarendon Press.\n\n**The theory**\n\n- OpenStax Biology 2e, [Population genetics](https://openstax.org/books/biology-2e/pages/19-2-population-genetics). Drift, bottlenecks and founders in a free textbook.\n\n**Going further**\n\n- Hartl, D. L., & Clark, A. G. (2007). *Principles of Population Genetics* (4th ed.), chapter 3. Sinauer."
   }
  ],
  "questions": [
   {
    "question": "Is this evolution?",
    "answer": "Yes. Evolution is a change in how often gene forms occur, whatever the cause. Selection is one cause and chance is another."
   },
   {
    "question": "Why does size matter so much?",
    "answer": "In twenty draws you can easily get twelve instead of ten. In twenty thousand draws you never get twelve thousand. On average it takes about four generations per plant before one form is gone, so forty here."
   },
   {
    "question": "Does this happen in nature?",
    "answer": "Yes. Cheetahs and northern elephant seals were once reduced to very few animals, and they still have little variation in their genes. Zoos plan their matings to slow drift down."
   }
  ],
  "tour": {
   "title": "Genetic drift in a small population: a short tour",
   "steps": [
    {
     "title": "Genetic drift in a small population",
     "text": "In a population of ten plants, chance alone decides which gene copies are passed on. Over the generations one allele is lost and the other fixed, without any selection. The model computes the exact probabilities with a Markov chain.\n\nStart by letting the app explain the model in its own words.",
     "action": "ask",
     "ask": "What does this model do?",
     "object": {
      "type": "model"
     }
    },
    {
     "title": "The theory",
     "text": "The Wright–Fisher model takes a population of N diploid individuals, so 2N gene copies. Each generation draws 2N copies at random from the previous one, so the number of copies of allele A in the next generation is binomial(2N, p).",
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
      "id": "chain"
     }
    },
    {
     "title": "Your turn",
     "text": "Try these:\n\n1. After how many generations is the chance of fixation of either allele above 50 %?\n2. Change the start to 5 copies. What is the long-run chance that A is fixed? Compare with 5/20.\n3. Look at the absorption output: how many generations does fixation take on average? Compare with 4N = 40."
    }
   ]
  }
 }
}
