.. _startExamples:

################################################################
Examples
################################################################

The following examples are provided in |ReleaseVersion| to help you get started.
`Examples <https://github.com/certara/pyDarwin/tree/master/examples/user>`_ are
organized into folders with all required files available for execution.

.. toctree::
   :hidden:

   NONMEMExample1
   NONMEM Example2
   NONMEMExample3
   NONMEMExample4
   NONMEMExample5
   NONMEMExample6
   Example7
   Example8
   Example9
   Example10

* :ref:`nlmixr Example 1: Peripheral compartment and Initial Estimates <nlmixr_ex_1_2Cmt_Inits>`

* :ref:`nlmixr Example 2: Peripheral compartment and covariates <nlmixr_ex_1_2Cmt_Covs1>`

* :ref:`NONMEM Example 1: PK Model, Trivial Exhaustive Search <NONMEMExample1>`

* :ref:`NONMEM Example 2: PK Model 2, Simulation model by GP with Python code <NONMEMExample2>`

* :ref:`NONMEM Example 3: PK Model, ODE model <NONMEMExample3>`

* :ref:`NONMEM Example 4: PK Model, DMAG by GA with post-run R code <NONMEMExample4>`

* :ref:`NONMEM Example 5: PK Model, DMAG by GP <NONMEMExample5>`

* :ref:`NONMEM Example 6: PK Model, DMAG by RF with post-run Python code <NONMEMExample6>`

* :ref:`NONMEM Example 7: PK Model, Exhaustive Omega Search <startpk7>`

* :ref:`NONMEM Example 8: Emax Model, PSO <startpd8>`
 
* :ref:`NONMEM Example 9: MOGA <startmoga9>`

* :ref:`NONMEM Example 10: MOGA3 <startmoga10>`



.. _examples_target:
.. _startExamples:

################################################################
Examples
################################################################

The following examples are provided in |ReleaseVersion| to help you get started.
`Examples <https://github.com/certara/pyDarwin/tree/master/examples/user>`_ are
organized into folders with all required files available for execution.

.. toctree::
   :hidden:

   NONMEMExample1
   NONMEM Example2
   NONMEMExample3
   NONMEMExample4
   NONMEMExample5
   NONMEMExample6
   Example7
   Example8
   Example9
   Example10

* :ref:`nlmixr Example 1: Peripheral compartment and Initial Estimates <nlmixr_ex_1_2Cmt_Inits>`

* :ref:`nlmixr Example 2: Peripheral compartment and covariates <nlmixr_ex_1_2Cmt_Covs1>`

* :ref:`NONMEM Example 1: PK Model, Trivial Exhaustive Search <NONMEMExample1>`

* :ref:`NONMEM Example 2: PK Model 2, Simulation model by GP with Python code <NONMEMExample2>`

* :ref:`NONMEM Example 3: PK Model, ODE model <NONMEMExample3>`

* :ref:`NONMEM Example 4: PK Model, DMAG by GA with post-run R code <NONMEMExample4>`

* :ref:`NONMEM Example 5: PK Model, DMAG by GP <NONMEMExample5>`

* :ref:`NONMEM Example 6: PK Model, DMAG by RF with post-run Python code <NONMEMExample6>`

* :ref:`NONMEM Example 7: PK Model, Exhaustive Omega Search <startpk7>`

* :ref:`NONMEM Example 8: Emax Model, PSO <startpd8>`

* :ref:`NONMEM Example 9: MOGA <startmoga9>`

* :ref:`NONMEM Example 10: MOGA3 <startmoga10>`



.. _examples_target:

To get started with nlmixr2, download and unzip the `Examples <https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user>`_ 

To get started with NONMEM, download and unzip the `Examples <https://github.com/certara/pyDarwin/tree/master/examples/user>`_
folders from the following `link <https://certara-training.s3.amazonaws.com/Certara+Darwin+Project/pyDarwin_1_1_Examples.zip>`_.

After setting up your :ref:`Python virtual environment <install_python_venv>` and :ref:`installing pyDarwin <install_pyDarwin>`,
you can simply specify the path to the one of the Example[n] folders in the command below and the search will begin:

.. code-block:: ps1

    python -m darwin.run_search_in_folder ./NLMXR/user/closed_form/EX_1_2Cmt_Covs

.. notes::

    You may need to edit the path to NONMEM executable e.g., :ref:`nmfe_path <nmfe_path_options_desc>` in the
    :ref:`options.json <Options>` file inside each of the example folders to point to the correct location on your machine.


    Similarly, for nlmixr, you may need to edit the path to Rscript.exe e.g., :ref:`rscript_path <rscript_path_options_desc>` in the
    :ref:`options.json <Options>` file inside each of the example folders to point to the correct location on your machine.
