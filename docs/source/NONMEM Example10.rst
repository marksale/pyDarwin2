.. _startmoga10:

###########################################################
NONMEM Example 10: MOGA3
###########################################################
MOGA3 requires user defined code. The template.txt and tokens.json files are identical to those used for other single 
objective algorithms. For additional background on general principles of MOGA3 post-processing and user-defined R/Python code,
see :ref:`MOGA3 post-processing <moga3_postprocessing>`.



Partitions and population size
--------------------------------

In theory, with more than two or more continuous objective, there can be an infinite number of non-dominated 
solutions. Keep in mind that to be dominated requires that ALL objective in some other solution are better. 
One can imagine a set of solutions with 2 continuous objectives with a list of objectives with values 
alternating with decrements of 0.000001, such that all are non-dominated. The solution to this problem, as
well as to improve performance, is to partition the search space such that the direction of the search 
is divided into a finite number of directions. The number of parititions will influence the number of 
non-dominated returned by the algorithm, with the number of non-dominated being (roughly) equal to or 
less than the number of partitions. The non-dominated solutions returned will typically be distributed 
throughout the search space. That is, the you are unlikely to get all 2 compartment models with additive 
residual error, and just varying by covariates. More likely there will be a mix of 1 and 2 compartment models, 
with and without ALAG, different residual errors and a range of covariates.

The number of partitions possible will be limited by the population size. A useful (although very technical) 
guide can be found here:
`Cheng et al <https://journals.sagepub.com/doi/10.3233/ICA-170542>`_.

Practically, the population size will be 50-100 (potentially larger with more complex searchs). The number of 
partitions will then be driven by the number of non-dominated models that the user would like returned for 
further consideration. Perhaps 6-12 partitions might typically be used.

The number of partitions is set in the options.json file (`Options.json <https://certara.github.io/pyDarwin/html/Options.html>`_).
An example is below:
 

.. code-block:: JSON

    {
    "MOGA" : {
        "attribute_mutation_probability" : 0.1,
        "constraints" : 1,
        "crossover" : "single",
        "crossover_rate" : 0.95,
        "mutation_rate" : 0.95,
        "names" : [
            "OFV",
            "Nparms",
            "NFailedRSEs"
        ],
        "objectives" : 3,
        "partitions" : 6
    },
    "algorithm" : "MOGA3",
    "postprocess": {
            "use_r": false,
            "use_python": true,
            "post_run_python_code": "{project_dir}/RSE3penalty.py",
            "r_timeout": 30
        },
    "author" : "Certara", 
    "downhill_period" : 3,
    "engine_adapter" : "nlmxr",
    "final_downhill_search" : true,
    "keep_extensions" : ["csv"],
    "keep_files" : ["res.csv","residuals.csv"],
    "local_2_bit_search" : false,
    "model_run_timeout" : 1200,
    "niche_radius" : 2,
    "num_generations" : 6,
    "num_niches" : 2,
    "num_parallel" : 1,
    "population_size" : 30,
    
    "project_name" : "MOGA3",
    "random_seed" : 51424319,
    "rscript_path" : "C:/Program Files/R/R-4.5.1/bin/Rscript.exe",
    "working_dir" : "{project_dir}"
    }




Post Run R code
---------------
It is important to insure that R returns (to standard output) the correct number of value in all cases. 
This requires using the suppress function for all other output, e.g., to load the xpose package, the
syntax would be:

.. code-block:: R

    suppressPackageStartupMessages(library(xpose))


and to load the NONMEM output into an xpose data base:

.. code-block:: R

        suppressWarnings(xpdb <- xpose_data(file = lstfile, quiet = TRUE))

NONMEM
---------------

NONMEM Post Run R code
~~~~~~~~~~~~~~~~~~~~~~~~
Below is R code to return 3 objectives (OFV, n parameters and the number of parameter estimates with RSE > 0.5), 
and a constraint if anything goes wrong (0 = feasible solution, 1 = infeasible solution).
Note again that this is a script, not a function.

.. code-block:: R
    
    suppressPackageStartupMessages(library(dplyr))
    suppressPackageStartupMessages(library(xpose))
    suppressPackageStartupMessages(library(stringr))
    suppressWarnings({
        suppressMessages({
            OFV <- nparms  <- nfailedRSEs <- 99999
            tryCatch({
                lstfile <- list.files(path = ".",
                                    pattern = "lst$")
                if(length(lstfile) == 0){
                    print(c(OFV, nparms, nfailedRSEs))
                    print(c(1))
                } else{
                    suppressWarnings({
                        xpdb <- xpose_data(file = lstfile, quiet = TRUE)
                    })
                    res <- get_summary(xpdb)
                    OFVpos <- which(res$descr == 'Objective function value')
                    OFV <- res$value[OFVpos]
                    if(OFV == "na") OFV <- 99999
                    res <- tryCatch(
                        prm <- get_prm(xpdb, quiet = TRUE),
                        error = function(e) e
                    )
                    if (inherits(res, "error")) {
                        print(c(OFV, nparms, nfailedRSEs))
                        print(c(1))
                    } else{
                    nparms <- length(prm$name)
                    values <- prm$value
                    ses <- prm$se
                    if(!is.na(ses[1])){
                        rses <- ses/values
                        nfailedRSEs <- sum(rses > 0.5)
                    }else{
                        nfailedRSEs <- nparms
                    }
                    print(c(OFV, nparms, nfailedRSEs))
                    print(c(0))
                    }
                }
                }, error = function(){
                    print(c(OFV, nparms, nfailedRSEs))
                    print(c(1))
            })
        })
    })



NONMEM Post Run python code - post_process
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Note that the pharmpy-core package is required for post run NONMEM code.


.. code-block:: python    

    import math
    import numpy as np
    import os
    import re 
    from pharmpy.tools import *
    import warnings
    import sys
    def read_nmoutput(rundir):
        """
        uses pharmpy function to read nonmem outputd return OFV,  nparms and n failed RSEs.
        Parameters
        ----------
        rundir : pyDarwin model run directory

        Returns
        -------
        OFV, nparms, nfailedRSEs

        """

        try:
            ofv = nparms = nfailedRSEs = 99999
            mod_file = None
            for filename in os.listdir(rundir):
                if filename.endswith(".mod") and filename.startswith("NM_") and os.path.isfile and filename[3].isdigit():
                    os.path.join(rundir, filename)
                    mod_file = os.path.join(rundir, filename)
                    break
            if mod_file is None:
                return [ofv, nparms, nfailedRSEs], [1]
            else:
                warnings.filterwarnings("ignore") #pharmpy function throws warning about parameter name THETA etc duplicated
                res = read_modelfit_results(mod_file)
                warnings.filterwarnings("default")
                ofv = getattr(res, "ofv", 9999999)
                if np.isnan(ofv):
                    ofv = 99999
                parms = getattr(res, "parameter_estimates", 999999)
                nparms = len(parms)
                if getattr(res, 'covstep_successful'):
                    rses = getattr(res,'relative_standard_errors')
                    nfailedRSEs  = sum(1 for item in rses if item > 0.5)
                else:
                    nfailedRSEs = nparms
            return ofv, nparms, nfailedRSEs
        except:
            return ofv, nparms, nfailedRSEs




    def post_process(rundir):
        """post run processing for MOGA3 in python. post_process2 takes the run directory as the argument, return
        ofv, number of parameters and number of parameters with RSE > 0.5. Excepteion return available values
        and constraint = 1

        Parameters
        ----------
        rundir : pyDarwin model run directory

        Returns
        -------
        objectives, constraint [float, float, float],[constraint]


        Examples
        --------
        post_process(rundir)
        [10.2, 8, 1],[0]
        """

        try:
            ofv, nparms, nfailedRSEs = read_nmoutput(rundir)
            return [ofv, nparms, nfailedRSEs], [0]
        except Exception as e:
            return [ofv, nparms, nfailedRSEs], [1]

    if __name__ == '__main__':
        print(post_process(sys.argv[1]))


the 

.. code-block:: python

    if __name__ == '__main__':
        print(post_process(sys.argv[1]))


code is again included so that it can be run from command line for checking. An example of code 
to run from command line is:


.. code-block:: console

    python RSE3penalty.py temp/1/01
    ([np.float64(5668.41945648538), 11, 11], [0])


NONMEM Post Run python code - post_process2
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


The pharmpy-core package is required for the python code below. while some results are available in the run 
object (OFV, number of parameters), others are not (RSEs in this case). The run directory (run_dir in the results 
object) is then used to identify the NM_*.mod file. The read_modelfit_results function in pharmpy-tools is then 
called with the .mod file to return the requred RSEs. It is not possible to run the post_process2 code from command 
line.


.. code-block:: python

    import math
    import numpy as np
    import os
    import re 
    from pharmpy.tools import *
    import warnings
    def read_nmoutput(rundir):
        """
        uses pharmpy function to read nonmem outputd return OFV,  nparms and n failed RSEs.
        Parameters
        ----------
        rundir : pyDarwin model run directory

        Returns
        -------
        OFV, nparms, nfailedRSEs

        """

        try:
            ofv = nparms = nfailedRSEs = 99999
            mod_file = None
            for filename in os.listdir(rundir):
                if filename.endswith(".mod") and filename.startswith("NM_") and os.path.isfile and filename[3].isdigit():
                    os.path.join(rundir, filename)
                    mod_file = os.path.join(rundir, filename)
                    break
            if mod_file is None:
                return [ofv, nparms, nfailedRSEs], [1]
            else:
                warnings.filterwarnings("ignore") #pharmpy function throws warning about he parameter name THETA is duplicated.
                res = read_modelfit_results(mod_file)
                warnings.filterwarnings("default")
                ofv = getattr(res, "ofv", 9999999)
                if np.isnan(ofv):
                    ofv = 99999
                parms = getattr(res, "parameter_estimates", 999999)
                nparms = len(parms)
                if getattr(res, 'covstep_successful'):
                    rses = getattr(res,'relative_standard_errors')
                    nfailedRSEs  = sum(1 for item in rses if item > 0.5)
                else:
                    nfailedRSEs = nparms
            return ofv, nparms, nfailedRSEs
        except:
            return ofv, nparms, nfailedRSEs




    def post_process2(run):
        """post run processing for MOGA3 in python. post_process2 takes the run object as the argument, return
        ofv, number of parameters and number of parameters with RSE > 0.5. Excepteion return available values
        and constraint = 1

        Parameters
        ----------
        run : pyDarwin model

        Returns
        -------
        objectives, constraint [float, float, float],[constraint]


        Examples
        --------
        post_process(run)
        [10.2, 8, 1],[0]
        """

        try:
            # read ofv from run, just to demonstrate
            results = getattr(run, "result")
            ofv = getattr(results, 'ofv')
            # but rses are not in run, need to use pharmpy to read output
            rundir = getattr(run, "run_dir")
            ofv, nparms, nfailedRSEs = read_nmoutput(rundir)
            return [ofv, nparms, nfailedRSEs], [0]
        except Exception as e:
            return [ofv, nparms, nfailedRSEs], [1]









