:orphan:

.. _nlmixr_GA_FullSearch:

#########################################################################
nlmixr Example 3 : Full Search PK model with Genetic Algorithm and SAEM
#########################################################################

This example will be a realistic full search for a population pk model. It largely reproduces the search described
in `Li et al. <https://link.springer.com/article/10.1007/s10928-024-09932-9>`_
The main new technique introduced is search for (simple) off diagonal OMEGA elements. This is easy in nlmixr, as
setting an off diagonal element to 0 fixes it to that value. So, all that is needed to the search for 0 vs non-zero
values. This is done just initial estimates for THETA were search in :ref:`Example 1 <nlmixr_ex_1_2Cmt_Inits>`. In this
example, we'll search for a correlation between the eta on V and the eta on Cl.
The templat code to set that initial estimate is:

::

    eta.cl + eta.v ~ c(0.1, {CovCl_V[1]}, 0.1)

and the token set is:

::

 	"CovCl_V": [
		[
		 "0"
		],
		[
			"0.01"
	    ]
	]

Note that this logic can be extended to more complex searches, but the logic becomes very complex when some of the etas
themselves are searched, changing the size of the matrix. More complex omega searches can be handled
with the :ref:`Search omega nlmixr <search_omega_nlmixr>` method, and
used in :ref:`Example 4 <nlmixr_GA_OMEGA_search>`
The search algorithm will be :ref:`Genetic Algorithm <GA_desc>`, and using the SAEM algorithm for estimation. SAEM may have advantages (e.g., robustness to initial estimates) helpful in pyDarwin
(`Richardson et. al <https://www.nature.com/articles/s43856-025-01054-8>`_)
The base model for the search included between subject variability on Cl and V. The search space includes:

*   1,2 or 3 compartments
*   Between subject variability (log normal) on:

    *  Q
    *  peripheral volume 1
    *  Q2
    *  peripheral volume 2

*   Between occasion variability on:

    * V
    * Cl
    * Q

*   V as a function of:

    *   WT
    *   Sex
    *   Age
    *   COV2 (a random number, uncorrelated with any parameters

*   Cl as a function of:

    *   WT
    *   Sex
    *   Age
    *   Serum Creatinine

*   WT as a predictor of:

    *   Q
    *   Q2
    *   Vp
    *   Vp2

*   Additive residual Error
.. _template file:

********************
The Template file
********************
The template file is given below:


::

    library(nlmixr2)
    dataFile  <- "{data_dir}/dataWithPeriod.csv"
    estOptions <- "saem"

    model <- function() {
      ini({
        ## You may label each parameter with a comment
        tcl <- log(0.5) # Log Cl
        ## You may also label the preceding line with label("label text")
        tv <- 3.45
        {CL~WT[1]}
        {CL~AGE[1]}
        {CMT[1]}
        {V~WT[1]}
        {V~SEX[1]}
        {V~AGE[1]}
        {V~COV2[1]}
        {CL~SEX[1]}
        {CL~SCR[1]}
        {IOVV[1]}
        {IOVCL[1]}
        ## the label("Label name") works with all models
        eta.cl + eta.v ~ c(0.1, {CovCl_V[1]}, 0.1)
        prop.sd <- 0.1
        {add.res[1]}
      })
      model({
        cl <- exp(tcl {CL~WT[2]} {CL~AGE[2]} {CL~SEX[2]} {CL~SCR[2]} {IOVCL[2]} + eta.cl)
        v <- exp(tv {V~WT[2]} {V~SEX[2]} {V~AGE[2]} {V~COV2[2]} {IOVV[2]} + eta.v )
        {CMT[2]}
        linCmt() ~ prop(prop.sd) {add.res[2]}
      })
    }



As before, pyDarwin appends the following code to the generated candidate model code to run the model and collect
the results:

::

    data <- read.csv(dataFile) # data file to be defined by user in template or tokens.json
    # as dataFile = path_to_data (literal)
    fit <- nlmixr2(model, data, est = estOptions) # model MUST be called model, and estimation options MUST be called estOptions
    if(estOptions == "saem"){
        fit <- addCwres(fit, focei = TRUE, updateObject = TRUE, envir = parent.frame(1))
    }

    library(jsonlite)
    library(stringr)
    ui <- nlmixr(model)
    nsigma <- nrow(ui$iniDf |> filter(!is.na(err) & !fix))
    nomega <- nrow(ui$iniDf |> filter(!is.na(neta1) & !fix))
    ntheta <- nrow(ui$iniDf |> filter(is.na(neta1) & is.na(err) & !fix))
    OFV <- fit$objDf$OBJF
    if(is.null(OFV)) OFV <- 9999999
    corr <- fit$cor
    condNum <- fit$conditionNumberCor
    if(is.null(corr)) {
      corr <- 9999
      condNum <-  99999
      Covar <- FALSE
    }else{
      diag(corr) <- 0
      corr <- abs(corr)
      Covar <- TRUE
    }
    messages <- fit$runInfo
    messages <- str_remove_all(messages, fixed('"'))
    json <- list(OFV = OFV,
                 Covar = Covar,
                 ntheta = ntheta,
                 nomega = nomega,
                 nsigma = nsigma,
                 maxCorr = max(corr),
                 condNum = condNum,
                 messages = messages)
    clean_path <- normalizePath(getwd(), winslash = "/", mustWork = FALSE)
    path <- unlist(strsplit(clean_path, "/"))
    outFileName <- paste0("NLMXR_",paste0( tail(path,2),collapse = "_"),".JSON")
    EnvFileName <- paste0("NLMXR_",paste0( tail(path,2),collapse = "_"),".Rdata")
    Out <- jsonlite::toJSON(json)
    writeLines(Out, con = outFileName)
    save.image(file = EnvFileName)




    
.. _tokens File:

******************
The Tokens file
******************

Example 3 tokens file: The tokens.json file can be downloaded here
:download:`tokens.json file <https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/GA_DMAG/tokens.json>`,
and is given below


::

    {
        "V~WT": [
            [
              "",
              ""
            ],
            [
              "dWTdV <- 0.5",
              "+ dWTdV * (WT/70) "
            ]
        ],
        "V~SEX": [
            [
              "",
              ""
            ],
            [
              "dVdSEX <- 0.05",
              "+ dVdSEX * SEX "
            ]
        ],

        "V~AGE": [
            [
              "",
              ""
            ],
            [
              "dVdAGE <- 0.1",
              "+ dVdAGE * (AGE/60) "
            ]
        ],
        "V~COV2": [
            [
              "",
              ""
            ],
            [
              "dVdCov2 <- 0.1",
              "+ dVdCov2 * (COV2/15.4) "
            ]
        ],
        "CL~WT": [
            [
             "",
             ""
            ],
            [
              "dCldWT <- 0.5",
              "+ dCldWT * (WT/70) "
            ]
        ],
        "CL~AGE": [
            [
             "",
             ""
            ],
            [
              "dCLdAGE <- -0.1",
              "+ dCLdAGE * (AGE/60) "
            ]
        ],
        "CL~SEX": [
            [
             "",
             ""
            ],
            [
              "dCldSEX <- 0.1",
              "+ dCldSEX * SEX "
            ]
        ],
        "CL~SCR": [
            [
             "",
             ""
            ],
            [
              "dCldSCR<- -0.1",
              "+ dCldSCR * SCR "
            ]
        ],
        "Q~WT": [
            [
             "",
             ""
            ],
            [
              "dQdWT <- 0.5",
              "+ dQdWT * (WT/70) "
            ]
        ],
        "Q2~WT": [
            [
             "",
             ""
            ],
            [
              "dQ2dWT <- 0.5",
              "+ dQ2dWT * (WT/70) "
            ]
        ],
        "vp~WT": [
            [
             "",
             ""
            ],
            [
              "dvpdWT <- 0.5",
              "+ dvpdWT * (WT/70) "
            ]
        ],
        "vp2~WT": [
            [
             "",
             ""
            ],
            [
              "dvp2dWT <- 0.5",
              "+ dvp2dWT * (WT/70) "
            ]
        ],
        "IOVV": [
            [
             "",
             ""
            ],
            [
              "iov.v ~ 0.1 | OCC", "+ iov.v"]
        ],
        "CovCl_V": [
            [
             "0"
            ],
            [
                "0.01"
            ]
        ],

        "IOVCL": [
            [
             "",
             ""
            ],
            [
              "iov.cl ~ 0.1 | OCC",
              "+ iov.cl"
            ]
        ],
        "IOVQ": [
            [
             "",
             ""
            ],
            [
              "iov.q ~ 0.1 | OCC",
              "+ iov.q"
            ]
        ],
        "CMT": [
          [
            "",
            ""
          ],
          [
            [
                "tq  <- log(2)     # Log intercompartmental clearance ",
                "tvp <- log(40)    # Log peripheral volume",
                "{IOVQ[1]}",
                "{Q~WT[1]}",
                "{vp~WT[1]}",
                "{q.eta[1]}",
                "{vp.eta[1]}"
            ],
            [
                "q  <- exp(tq {Q~WT[2]} {IOVQ[2]} {q.eta[2]})",
                "vp <- exp(tvp {vp~WT[2]} {vp.eta[2]})"
            ]
          ],
          [
            [
                "tq  <- log(2)     # Log intercompartmental clearance ",
                "tvp <- log(40)    # Log peripheral volume",
                "tq2 <- log(0.5)",
                "tvp2 <- log(4.0)",
                "{IOVQ[1]}",
                "{Q~WT[1]}",
                "{vp~WT[1]}",
                "{Q2~WT[1]}",
                "{vp2~WT[1]}",
                "{q.eta[1]}",
                "{vp.eta[1]}",
                "{q2.eta[1]}",
                "{vp2.eta[1]}"
            ],
            [
                "q  <- exp(tq {Q~WT[2]} {IOVQ[2]} {q.eta[2]})",
                "vp <- exp(tvp {vp~WT[2]}  {vp.eta[2]})",
                "q2 <- exp(tq2 {Q2~WT[2]} {q2.eta[2]})",
                "vp2 <- exp(tvp2 {vp2~WT[2]}  {vp2.eta[2]})"
            ]
          ]
        ] ,
        "add.res": [
            [
                "",
                ""
            ],
            [
                "add.sd <- 1",
                "+ add(add.sd)"
            ]
        ],
        "q.eta": [
            [
                "",
                ""
            ],
            [
               "eta.q ~ 0.1",
                "+ eta.q"
            ]
        ],
        "vp.eta": [
            [
                "",
                ""
            ],
            [
                "eta.vp ~ 0.1",
                "+ eta.vp"
            ]
        ],
        "q2.eta": [
            [
                "",
                ""
            ],
            [
                "eta.q2 ~ 0.1",
                "+ eta.q2"
            ]
        ],
        "vp2.eta": [
            [
                "",
                ""
            ],
            [
                "eta.vp2 ~ 0.1",
                "+ eta.vp2"
            ]
        ]
    }




.. _The Options File:

*****************
The Options file
*****************

Example 3 :ref:`Options file <options file>`
:download:`options <https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/GFA_DMAG/options.json>`,
The options file will likely need to be edited, as the path to Rscript.exe should be set to the local path.

::

    {
        "author": "Mark Sale",
        "algorithm": "GA",


        "GA": {
            "crossover_rate": 0.95,
            "elitist_num": 4,
            "mutation_rate": 0.95,
            "attribute_mutation_probability": 0.1,
            "mutate": "flipBit",
            "niche_penalty": 20,
            "selection": "tournament",
            "selection_size": 2,
            "sharing_alpha": 0.1,
            "crossover_operator": "cxOnePoint"
        },

        "random_seed": 11,
        "population_size": 80,
        "num_parallel": 4,
        "num_generations": 7,


        "downhill_period": 3,
        "num_niches": 2,
        "niche_radius": 2,
        "local_2_bit_search": true,
        "final_downhill_search": true,
        "engine_adapter": "nlmxr",
        "num_parallel": 2,
        "crash_value": 99999999,

        "penalty": {
            "theta": 10,
            "omega": 10,
            "sigma": 10,
            "convergence": 100,
            "covariance": 100,
            "correlation": 100,
            "condition_number": 100,
            "non_influential_tokens": 0.00001
        },

        "keep_files": ["output.json", "err1"],
        "remove_run_dir": false,

        "rscript_path": "C:/Program Files/R/R-4.6.1/bin/Rscript.exe",

        "working_dir": "{project_dir}/working",
        "output_dir": "{project_dir}/output",
        "temp_dir": "{project_dir}/run",

        "model_run_timeout": 1200
    }




The data file
====================

Example 3: :download:`data files <https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/GA_DMAG/dataWithPeriod.csv>`

******************
Execute Search
******************
Usage details for starting a search in ``pyDarwin`` can be found :ref:`here<Execution>`.

See :ref:`"Examples"<examples_target>` for additional details about accessing example files.

Initialization of the run should generate output similar to w

::

    [08:05:34] Running pyDarwin2 v0.1.0
    [08:05:34] Changing directory to C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG
    [08:05:34] Options file found at options.json
    [08:05:34] Preparing project working folder...
    [08:05:34] Preparing project output folder...
    [08:05:34] Preparing project temp folder...
    [08:05:34] Model run priority is below_normal
    [08:05:34] Using darwin.MemoryModelCache
    [08:05:34] Writing intermediate output to C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG/output\results.csv
    [08:05:34] Models will be saved in C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG/working\models.json
    [08:05:34] Template file found at template.txt
    [08:05:34] Tokens file found at tokens.json
    [08:05:34] Algorithm: GA
    [08:05:34] Engine: NLMXR
    [08:05:34] Population size: 80
    [08:05:34] num_generations: 7
    [08:05:34] random_seed: 11
    [08:05:34] use_effect_limit: False
    [08:05:34] Project dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG
    [08:05:34] Data dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG
    [08:05:34] Project working dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG/working
    [08:05:34] Project temp dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG/run
    [08:05:34] Project output dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG/output
    [08:05:34] Key models dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG/working\key_models
    [08:05:34] Search space size: 6291456
    [08:05:34] Estimated number of models to run: 2906
    [08:05:34] nlmixr2 is installed
    [08:05:34] Search start time: Sat Dec 26 08:05:34 2026
    [08:05:34] Starting generation 1
    [08:05:35] Not using Post Run R code
    [08:05:35] Not using Post Run Python code
    [08:05:35] Checking files in C:\pyDarwin2\examples\nlmxr\user\closed_form\GA_DMAG\run\1\01
    [08:05:35] Data set # 1 was found: C:/pyDarwin2/examples/nlmxr/user/closed_form/GA_DMAG/dataWithPeriod.csv
    [08:10:14] Generation =     1, Model     1,           Done,    fitness = 10399.696,  message = No important warnings
    [08:16:53] Generation =     1, Model     2,           Done,    fitness =  9416.823,  message = No important warnings
    [08:20:20] Generation =     1, Model     3,           Done,    fitness =  9649.299,  message = No important warnings
    [08:23:46] Generation =     1, Model     4,           Done,    fitness =  9995.900,  message = No important warnings
    [08:24:41] Generation =     1, Model     5,           Done,    fitness =  9399.180,  message = No important warnings


The final best model files and a list of all runs (results.csv) can be found in the output folder.