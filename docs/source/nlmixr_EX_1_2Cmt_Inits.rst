:orphan:

.. _nlmixr_ex_1_2Cmt_Inits:

######################################################################
nlmixr2_EX_1_2Cmt_Inits: PK Model, Trivial Exhaustive Search in nlmixr
######################################################################

This search is quite simple, the search space consists of only 3 dimensions, each with 2 options. Thus, the total number of candidate models is
2^3 = 8 models. As the search space is very small, we'll perform an exhaustive search. See :ref:`details <The Algorithms>` on algorithm selection.

As is the usual practice in pop-PK model selection, the first step will be exploratory data analysis. This serves at least two purposes: to validate the dataset and to generate initial hypotheses. For the purpose of this tutorial, we will skip this step and assume that we have a "correct" dataset and a list of
hypotheses to be tested. However, we'll assume that we don't have good initial estimates for Ka and Cl. The dataset for this example is ``data.csv`` and can be found, along with the other required files in the examples/nlmxr/user/closed_form/Ex_1_2Cmt_inits folder. See :ref:`"Examples" <examples_target>` for more details.

The next step for constructing the template is to get a simple model running. The control file for this simple model is given below:

::

    library(nlmixr2)
    dataFile  <- "data.csv"
    estOptions <- "focei"

    model <- function() {
      ini({
        ## You may label each parameter with a comment
        tka <- log(c(0, 0.45,5)) # Log Ka
        tcl <- log(c(0, 2.7, 100)) # Log Cl
        ## This works with interactive models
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
        linCmt() ~ prop(prop.sd)  + add(add.sd)
      })
    }
    data <-   read.csv(dataFile)
    fit <- nlmixr(model, data,estOptions)


This text will serve as the starting point for developing the template file. 
Note that for the template file, the data file can either be specified as a full
path or starting with :ref:`{data_dir}<Data Directory>`).

.. _template file:

********************
The Template file
********************

The initial simple model can then be edited by adding tokens. This first example will include only a search for a peripheral compartment and for initial estimates for V and Cl.  Each token group is identified by a :ref:`token stem <token stem>`, e.g., "V2~WT" for the dimension of the
relationship between weight and a volume of distribution. Each token group includes 
2 or more :ref:`token sets <token set>`, one for each option in the dimension.

These dimensions and the associated :ref:`token stem<token stem>` are:

1. Initial Estimate for Ka
2. Initial Estimate for Cl
3. Presence/absense of a periheral compartment

Initial effects
====================


::

     {V2~WT[1]}
     and
     {V2~WT[2]} 
    

Note the curly braces, these are required for tokens in the template file. The record in the $PK will have the token appended to it, resulting in this text:

::

    TVV2=THETA(2){V2~WT[1]}
    
Two options for the text to be substituted for {V2~WT[1]} will 
be defined:

1. ""
2. "\*CWTKG**THETA(V2~WT)"

The first will have no text in that record, resulting in:

::

    TVV2=THETA(2)


and the 2nd text being substituted will result in:

::

    TVV2=THETA(2)*CWTKG**THETA(V2~WT)


The 2nd token for the initial estimate for THETA(V2~WT) will be similar. The token text options will be:

1. ""
2. "  (-4,0.8,4) \\t; THETA(V2~WT) POWER volume ~WT "

::

    $THETA  ;; must be one THETA per line.
    (0.001,100) ; THETA(1) CL UNITS =  L/HR
    (0.001,500) ; THETA(2) V  UNITS = L
    (0.001,2)   ; THETA(3) KA UNITS = 1/HR

    {V2~WT[2]}    

Note the use of the escape syntax, "\\t" for a tab. Newlines will be coded similarly as "\\n" (actual CRLFs are not permitted in JSON, and \\n must be used). 
NONMEM comments (text after ";") are permitted. However, the user must be aware of the impact that comments in token text may have on any code that follows. This $THETA block has 3 fixed THETA initial estimates - THETA(1), 
THETA(2), and THETA(3). These will appear in all control files in the search. These fixed initial estimates are then followed by searched initial estimates. Searched 
initial estimates may or may not appear, depending on the model specification (:ref:`phenotype<phenotype>`). Searched initial estimates must be placed after all 
fixed initial estimates. Each initial estimate must be on a separate line and must be surrounded by parentheses. The standard combinations of (lower, initial, upper) 
are all supported. 

Token sets for each feature to be searched will be defined as these :ref:`token key-text pairs<token key-text pair>` (analogous to key-value pairs 
in JSON, but only text values are permitted).

Each of these dimensions has two options. Therefore, the total number of candidate models 
in the search space is the number of permutations: 2^6 = 64. 

In the :download:`template text <../examples/NONMEM/user/Example1/template.txt>`, note the
special text in curly brace ({}). These are :ref:`tokens<token>`. Tokens come in sets, as typically 
multiple text substitutions must be made to result in a syntactically correct NMTRAN control file. For 
example, if ALAG1 is to be used in the $PK block, a corresponding initial estimate for 
this parameter must be provided in the $THETA block. These tokens (collectively called a token set) 
are then replaced by the corresponding text value in the :ref:`token key-text pair <token key-text pair>`. 


**Note !!!**
In order to parse the text in the initial estimates blocks (THETA, OMEGA, and SIGMA), the user MUST include token stem text as a comment (i.e., after ";"). There is 
no other way to identify which initial estimates are to be associated with which THETA. 
For example, if a token stem has two THETAs and the text in the $PK block is:

Effect = THETA(EMAX) * CONC/(THETA(EC50) + CONC)

The resulting $THETA block for this initial feature will be:

::

     "  (0,100) \t; THETA(EMAX) "
     "  (0,1000) \t; THETA(EC50) "

Where \\t is a tab. Without this THETA(EMAX) and THETA(EC50) as a comment, there wouldn't be any way to identify which initial estimate is to be associated with which 
THETA. Note that NONMEM assigns THETAs by sequence of appearance in $THETA. Given that the actual indices for THETA cannot be determined until the control file 
is created, this approach would lead to ambiguity. Each initial estimate must be on a new line and include the THETA (or ETA or EPS) + parameter identifier.

Other covariate effects are coded similarly. 


Data file path
====================
Typically, the NMTRAN data file will be in the :ref:`working directory<working directory>`. As the models are run in a directory two levels down 
(home directory/generation/model). The path to the dataset can be given as:

::

    $DATA {data_dir}/data.csv

Alternatively (and possibly preferred), the full path can be given.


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
        ## This works with interactive models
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
    
.. _tokens File:

******************
The Tokens file
******************

Example 1 tokens file: :download:`json tokens file <../examples/nlmxr/user/closed_form/EX_1_2Cmt_Inits/tokens.json>`

The :ref:`tokens file <tokens_file_target>` provides the :ref:`token key-text pairs<token key-text pair>` that 
are substituted into the template file. This file uses a `JSON <https://www.json.org/json-en.html>`_ file format.  Unfortunately, comments are not  permitted in JSON files and so this file is without any annotation. Requirements are that
each :ref:`token set <token set>` within a :ref:`token group <token group>` must have the same number of :ref:`tokens <token>` 
and new lines must be coded using the escape syntax ("\\n"), not just a new line in the file (which will be ignored in JSON). Any number of levels of 
nested tokens (tokens within tokens) is permitted. This can be useful, when one might want to search for covariates 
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


Note again, the **required** parameter identifier as a comment in all initial estimates, e.g., 

::

      "  (-4,0.8,4) \t; THETA(V2~WT) POWER volume ~WT "
      "  (-4,0.1,4) \t; THETA(V2~GENDER) POWER volume ~SEX "
      "  0.1\t\t; ETA(KAETA) ETA ON KA"
      "  0.3 \t; EPS(RESERRA) proportional error\n  0.3 \t; EPS(RESERRB) additive error"


.. _The Options File:

*****************
The Options file
*****************

Example 1 :ref:`Options file <options file>`  :download:`json options file <../examples/NONMEM/user/Example1/options.json>`
The options file will likely need to be edited, as the path to nmfe??.bat (Windows) or nmfe?? (Linux) must be provided

The user should provide an appropriate path for :ref:`"nmfe_path"<nmfe_path_options_desc>`. NONMEM version 7.4 and 7.5 are supported. 


Note that, to run in the environment used for this example, the directories are set to:

::

    "working_dir": "{project_dir}/working",
    "output_dir": "{project_dir}/output",
    "temp_dir": "{project_dir}/run",

It is recommended that the user set the directories to something appropriate for their environment. If directories are not set, the default is:

::

	{user_dir}\pydarwin\{project_name}

In either case, the folder names are given in the initial and final output to facilitate finding the files and debugging.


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

The base value for the "fitness" (for GA) or "reward/cost" for other algorithms is the -2LL value from the NONMEM output. Typically, penalties for increased complexity are added to this. If one 
parameter is added, and the models are nested, a value of 3.84 points per parameter corresponds to p< 0.05. We'll use 10 points for each estimated parameter. Generally, a model that converges 
and has a successful covariance step is viewed as "better" than a model that doesn't. Therefore, to capture this, we'll add 100 points for failing to converge, failing a covariance step, 
and failing the correlation test. Note that if the covariance step is not requested, the failed covariance penalty is added, as is the failed correlation test and the failed condition number test. 
Similarly, if the PRINT=E option is not included in the $COV record, the eigenvalues will not be printed and this will be regarded as a failed condition number test. 
The non_influential_tokens penalty is added if any tokens selected for this model do not influence the final control file, as may be the case for nested tokens. This number should be small, as 
it is only intended to break ties between otherwise identical models.

The data file
====================

Example 1 data file: :download:`dataExample1.csv <../examples/NONMEM/user/Example1/dataExample1.csv>`
  

******************
Execute Search
******************

Usage details for starting a search in ``pyDarwin`` can be found :ref:`here<Execution>`.

See :ref:`"Examples"<examples_target>` for additional details about accessing example files.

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