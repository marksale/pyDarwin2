:orphan:

.. _nlmixr_ex_1_2Cmt_Inits:

########################################################################################
nlmixr2 Example 1: nlmixr2_EX_1_2Cmt_Inits: PK Model, Trivial Exhaustive Search in nlmixr
########################################################################################

This search is quite simple, the search space consists of only 3 dimensions, each with 2 options. Thus, the total number of candidate models is
2^3 = 8 models. As the search space is very small, we'll perform an exhaustive search. See :ref:`details <The Algorithms>` on algorithm selection.

As is customary in population PK model development, the first step would typically be exploratory data analysis (EDA). This serves at least two purposes: validating the dataset and generating initial hypotheses for model development. For simplicity, we will skip this step in this tutorial and assume that the dataset is appropriate and that EDA, together with an understanding of the underlying biology, has generated a set of hypotheses to be tested. However, we will assume that reliable initial estimates for Ka and Cl are not available. The dataset for this example is ``data.csv`` and can be found, along with the other required
files in :download:`data.csv <https://github .com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/EX_1_2Cmt_Inits/data.csv>`. See :ref:`Examples <startExamples>` for more details.

The next step is to develop and run a simple model that will serve as the starting point for constructing the template file.
The control file for this simple model (one compartment, no covariates) is given below:


::

    library(nlmixr2)
    dataFile  <- "data.csv"
    estOptions <- "focei"

    model <- function() {
      ini({
        ## You may label each parameter with a comment
        tka <- log(c(0, 0.45, 5)) # Log Ka
        tcl <- log(c(0, 2.7, 100)) # Log Cl
        ## You may also label the preceding line with label("label text")
        tv <- log(c(0, 3.45,100)); label("log V")
        ## the label("Label name") works with all models
        eta.ka ~ 0.6
        eta.cl ~ 0.3
        eta.v ~ 0.1
        add.sd <- 1
        prop.sd <- 0.1
      })
      model({
        ka <- exp(tka + eta.ka)
        cl <- exp(tcl + eta.cl)
        v <- exp(tv + eta.v)
        linCmt() ~ prop(prop.sd) + add(add.sd)
      })
    }
    data <-   read.csv(dataFile)
    fit <- nlmixr(model, data, estOptions)


This text will serve as the starting point for developing the template file. 
Note that for the template file, the data file can either be specified as a full
path or starting with :ref:`{data_dir}<Data Directory>`).

.. _template file:

********************
The Template file
********************

The initial model is then modified to create a template file by introducing tokens. In this example, we will search
three model dimensions:
- The initial estimate for Ka.
- The initial estimate for Cl.
- The presence or absence of a peripheral compartment.

Each token group is identified by a
:ref:`token stem <token stem>`, e.g., "V2~WT" for the dimension of the relationship between weight and a volume of
distribution. The token stem acts as the key in a key:value pair of a JSON data set. Each token group includes 2
or more :ref:`token sets <token set>`, one set of tokens for each option in the dimension. The group of token sets
(a "token group") defines the available options in one dimension of the search space. Exactly one token set will be selected
from each token group and incorporated into that candidate model.

These dimensions and the associated :ref:`token stems<token stem>` are:

1. Initial Estimate for Ka (Ka_init)
2. Initial Estimate for Cl (Cl_Init)
3. Presence/absence of a peripheral compartment (CMT)


These dimensions are implemented using the following tokens in the template file:

::

     {Ka_Init[1]}
     {Cl_Init[1]}
        and
     {CMT[1]}
    

Note the curly braces, these are required for tokens in the template file. Also note that each token has an index,
e.g. Ka_Init**[1]**. Two options for text to be substituted for {Ka_Init[1} are defined in the tokens.json file:


::

    "Ka_Init": [
		"0.5",
		"1.1"
    ]



The first option sets the initial estimate to 0.5, and the second sets it to 1.1. (Note that, as you are taking the log of the value,
a value of 1.0 will result in an initial estimate of 0, which is not permitted). This results in two possible options
in the search space:

::

    tka <- log(0.5) # Log Ka
        or
    tka <- log(1.1) # Log Ka


This will then define one dimension of the search space, with two possible values. For Ka_init, only one key:value
pair is needed, as there is only 1 index to Ka_Init. We'll see that most tokens require more than one index, and
therefore more than one key:value pair. For example, defining a peripheral compartment requires two separate
substitutions in the template file. The first token, {CMT[1]}, inserts the initial estimates for the intercompartmental
clearance (Q) and peripheral volume (Vp) into the ini block. The second token, {CMT[2]}, inserts the corresponding
parameter definitions into the model block. Both substitutions are necessary to add the peripheral compartment to the
model. The corresponding values CMT[1] and CMT[2] in the tokens.json file are:

for no peripheral compartment:

::

    ""
        and
    ""

and for a peripheral compartment:

::

    [
        "tq  <- log(2)     # Log intercompartmental clearance",
        "tvp <- log(40)    # Log peripheral volume"
    ]
        and
    [
        "q  <- exp(tq)",
        "vp <- exp(tvp)"
    ]


Note that values for the key:value pairs can be multiple lines simply by including the square brackets and including each
line in double quotes, separated by a comma. Related, you can include tabs as "\\t" or new lines as "\\n".

Token sets for each feature to be searched will be defined as these :ref:`token key-text pairs<token key-text pair>`
(analogous to key-value pairs in JSON, but only text values are permitted).

Each of the 3 dimensions/token groups in this search has two options. Therefore, the total number of candidate models
in the search space is the number of permutations: 2^3 = 8.



Data file path
====================
Typically, the data file is located in the project working directory. Individual models are executed in subdirectories
organized by generation and model number(home directory/generation/model). By convention, for the nlmixr2
implementation, the data set **MUST** be defined with the name dataFile (case sensitive), e.g.,

::

    dataFile  <- "{data_dir}/data.csv"

Alternatively (and possibly preferred), the full path can be given, e.g.,

::

    dataFile  <- "c:/myProject/data/data.csv"

In addition, any other of the folders defined in the options.json file (e.g., {project_dir}) can be used to provide the
path to the data set.

Estimation options
====================
Similar to the data file name, the estimation options must be specified using the variable estOptions. For example:

::

    estOptions <- "focei"


Final template file
====================
As the search space is small (and the run time is fast), we'll perform an exhaustive search.
The final template file for Example 1 is given below.

::

    library(nlmixr2)
    dataFile  <- "{data_dir}/data.csv"
    estOptions <- "focei"

    model <- function() {
      ini({
        ## You may label each parameter with a comment
        tka <- log({Ka_Init[1]}) # Log Ka
        tcl <- log({Cl_Init[1]}) # Log Cl
        {CMT[1]}
        ## You may also label the preceding line with label("label text")
        tv <- 3.45; label("log V")
        ## the label("Label name") works with all models
        eta.ka ~ 0.6
        eta.cl ~ 0.3
        eta.v ~ 0.1
        add.sd <- 1
        prop.sd <- 0.1
      })
      model({
        ka <- exp(tka + eta.ka)
        cl <- exp(tcl + eta.cl)
        v <- exp(tv + eta.v)
        {CMT[2]}
        linCmt() ~ prop(prop.sd)  + add(add.sd)
      })
    }



Example 1 nlmixr: :download:`template file <https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/EX_1_2Cmt_Inits/template.txt>`

 


.. _tokens File:

******************
The Tokens file
******************

Example 1 tokens file: :download:`json tokens file <https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/EX_1_2Cmt_Inits/tokens.json>`


The :ref:`tokens file <tokens_file_target>` provides the :ref:`token key-text pairs<token key-text pair>` that 
are substituted into the template file. This file uses a `JSON <https://www.json.org/json-en.html>`_ file format.  Unfortunately, comments are not  permitted in JSON files and so this file is without any annotation.

Requirements are that each :ref:`token set <token set>` within a :ref:`token group <token group>`  must have the same
number of tokens and new lines can be coded using the escape syntax ("\n"), not just a new line in the file
(which will be ignored in JSON) not just a new line in the file (which will be ignored in JSON). Alternatively,
multiline values can be specified using JSON arrays rather than embedding \\n escape sequences.
Tokens can also be nested to multiple levels (tokens within tokens). This is useful when searching combinations of
model features that depend on other search dimensions. Any number of levels of nested tokens (tokens within tokens)
is permitted. This can be useful, when one might want to search for covariates
on a search parameter, as in searching for an effect of FED vs FASTED state on ALAG1, when ALAG1 is also searched (see
:ref:`PK example 2 <Example2_nested_tokens>`). Additional levels of nested tokens are permitted, but the logic of correctly coding them can become quickly daunting. 
The tokens file for Example 1 is given below.

::

    {
        "Cl_Init": [
          "0.5",
          "1.1"
        ],
        "Ka_Init": [
            "0.5",
            "1.1"
        ],
        "CMT": [
          [
            "",
            ""
          ],
          [
            [
               "tq  <- log(2)     # Log intercompartmental clearance",
               "tvp <- log(40)    # Log peripheral volume"
            ],
            [
               "q  <- exp(tq)",
               "vp <- exp(tvp)"
            ]
          ]
        ]
    }



.. _The Options File:

*****************
The Options file
*****************

Example 1 :ref:`Options file <options file>`  :download:`json options file`<https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/EX_1_2Cmt_Inits/options.json>`
The options file will generally need to be modified to specify the location of :ref:`"Rscript.exe" <rscript_path_options_desc>`
on the local system.


Note that, to run in the environment used for this example, the directories are set to:

::

    "working_dir": "{project_dir}/working",
    "output_dir": "{project_dir}/output",
    "temp_dir": "{project_dir}/run",

These directories should be configured to match the user's local environment. If directories are not set, the default is:

::

	{user_dir}\pydarwin\{project_name}

where {user_dir}, on a windows system is typically c:\\users\\user_name. The resolved directory paths are displayed
in the initial and final console output, making it easier to locate files and troubleshoot problems.


::

    {
        "author": "Mark Sale",
        "algorithm": "EX",

        "engine_adapter": "nlmxr",
        "random_seed": 11,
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

        "keep_files": ["err1"],
        "remove_run_dir": false,

        "rscript_path": "C:/Program Files/R/R-4.6.1/bin/Rscript.exe",

        "working_dir": "{project_dir}/working",
        "output_dir": "{project_dir}/output",
        "temp_dir": "{project_dir}/run",

        "model_run_timeout": 1200
    }


Penalties
====================

The base value for the "fitness" (for GA) or "reward/cost" for other algorithms to evaluate candidate models is
based on the -2 log-likelihood (-2LL) reported by nlmixr2. Additional penalties can be applied to address other model
results typically indicative of a "good" model. These include:
1. Parsimony
2. Successful and numerically stable model convergence
3. Identifiable parameter estimates


For model parsimony, based on a likelihood ratio test, a null hypothesis can be tested at a p < 0.05 level
by a reduction in the -2LL or 3.84 points. In this example, we will apply a penalty of 10 points
for each additional estimated parameter. Models that successfully converge and complete the covariance step are
generally preferred, as indicators of model stability. To reflect this, a penalty of 100 points is applied for failure to converge or fails the
covariance step. Failure of the correlation test or a condition number > 1000 can indicate poor parameter
identifiability, and so a penalty of 100 points is added for failing each of these. Finally, a small penalty is applied when selected tokens do
not influence the resulting control file. This can occur with nested tokens. The penalty is intentionally small
(0.00001) and is primarily used to distinguish otherwise equivalent models.

The data file
====================

Example 1 data file: :download:`data.csv <https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/EX_1_2Cmt_Inits/data.csv>`
  

The data file MUST be called dataFile (case sensitive), as pyDarwin appends R code to the generated model file and assumes the data
set will read from the file defined as dataFile. Below is an example of the full R code including both the
model code generated from the template and tokens files (including the expanded path to the data file)
and the R code appended by pyDarwin:

::

    library(nlmixr2)
    dataFile = "C:/pyDarwin2/examples/nlmxr/user/closed_form/EX_1_2Cmt_Inits/data.csv"
    estOptions <- "focei"

    model <- function() {
      ini({
        ## You may label each parameter with a comment
        tka <- log(0.5) # Log Ka
        tcl <- log(0.5) # Log Cl
        ## You may also label the preceding line with label("label text")
        tv <- 3.45; label("log V")

        ## the label("Label name") works with all models
        eta.ka ~ 0.6
        eta.cl ~ 0.3
        eta.v ~ 0.1
        prop.sd <- 0.1
      })
      model({
        ka <- exp(tka + eta.ka)
        cl <- exp(tcl + eta.cl)
        v <- exp(tv + eta.v)

        linCmt() ~ prop(prop.sd)
      })
    }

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
    # Phenotype: ([('Cl_Init', 0), ('Ka_Init', 0), ('CMT', 0)])
    # Genotype: [0, 0, 0]
    # Num non-influential tokens: 0

This final generated file is saved in the temp folder with the name "NLMXR_Gen_Model.R" where Gen is the generation and
Model is the model number. The model results needed for pyDarwin are written to the file "NLMXR_Gen_Model.JSON" and the
model is saved to "NLMXR_Gen_Model.Rdata" where Gen is the generation number and Model is the model number in that generation.
Results from all candidate models can be found in project_directory/temp_dir/Gen/Model.

******************
Execute Search
******************

Usage details for starting a search in ``pyDarwin`` can be found :ref:`here<Execution>`.



See :ref:`"Examples"<examples_target>` for additional details about accessing example files.


The executable can be identified in the Task Manager as rscript.exe with the argument "NLMXR_Gen_Model.R", e.g.,
for generation 1, model 1 in windows:


::

   "C:\PROGRA~1\R\bin\rscript.exe NLMXR_1_1.R"



Initialization of the run should generate output similar to this:

::

     [08:14:35] Running pyDarwin2 v0.1.0
    [08:14:35] Changing directory to C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits
    [08:14:35] Options file found at options.json
    [08:14:36] Preparing project working folder...
    [08:14:36] Preparing project output folder...
    [08:14:36] Preparing project temp folder...
    [08:14:36] Model run priority is below_normal
    [08:14:36] Using darwin.MemoryModelCache
    [08:14:36] Writing intermediate output to C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits/output\results.csv
    [08:14:36] Models will be saved in C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits/working\models.json
    [08:14:36] Template file found at template.txt
    [08:14:36] Tokens file found at tokens.json
    [08:14:36] Algorithm: EX
    [08:14:36] Engine: NLMXR
    [08:14:36] random_seed: 11
    [08:14:36] use_effect_limit: False
    [08:14:36] Project dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits
    [08:14:36] Data dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits
    [08:14:36] Project working dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits/working
    [08:14:36] Project temp dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits/run
    [08:14:36] Project output dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits/output
    [08:14:36] Key models dir: C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits/working\key_models
    [08:14:36] Search space size: 8
    [08:14:36] nlmixr2 is installed
    [08:14:36] Search start time: Sun Dec 20 08:14:36 2026
    [08:14:36] Not using Post Run R code
    [08:14:36] Not using Post Run Python code
    [08:14:36] Checking files in C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits\run\0\2
    [08:14:36] Data set # 1 was found: C:/pyDarwin2/examples/nlmxr/user/closed_form/EX_1_2Cmt_Inits/data.csv
    [08:14:53] Iteration =     0, Model     1,           Done,    fitness =    65.692,  message = No important warnings, error = last objective function was not at minim
    [08:14:53] Iteration =     0, Model     2,           Done,    fitness =    77.563,  message = No important warnings, error = last objective function was not at minim

It is important to notice that the temp directory (temp_dir) is listed and since:
    
    ::

        "remove_temp_dir": false,

is set to false in the options file, the nlmixr2 files are saved here, along with an .RData to reproduce the model. During the search, the current, interim best model files can be found in the working dir, along with the messages (same content as output
to console) and a models.json file that can be used to restart searches that are interrupted. 
The final outputs will be found in the Project output dir. 
At the end of the run, the output should look like:

::
        
    [08:15:36] Current Best fitness = -25.149600000000007
    [08:15:36] Final output from best model is in C:\pyDarwin2\examples\nlmxr\user\closed_form\EX_1_2Cmt_Inits/output\FinalResultFile.out
    [08:15:36] Number of considered models: 8
    [08:15:36] Number of models that were run during the search: 8
    [08:15:36] Number of unique models to best model: 3
    [08:15:36] Time to best model: 0.5 minutes
    [08:15:36] Best overall fitness: -25.149600, iteration 0, model 4
    [08:15:36] Elapsed time: 1.0 minutes

The final best model files and a list of all runs (results.csv) can be found in the output folder. 