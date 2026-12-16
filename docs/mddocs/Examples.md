---
title: "Examples"
---

# Examples

# Examples

The following examples are provided in [\|ReleaseVersion\|](##SUBST##|ReleaseVersion|) to help you get started. [Examples](https://github.com/certara/pyDarwin/tree/master/examples/user) are organized into folders with all required files available for execution.

<div class="toctree" hidden="">

Example1 Example2 Example3 Example4 Example5 Example6 Example7 Example8 Example9 Example10

</div>

- `Example 1: PK Model, Trivial Exhaustive Search <startpk1>`
- `Example 2: PK Model 2, Simulation model by GP with Python code <startpk2>`
- `Example 3: PK Model, ODE model <startpk3>`
- `Example 4: PK Model, DMAG by GA with post-run R code <startpk4>`
- `Example 5: PK Model, DMAG by GP <startpk5>`
- `Example 6: PK Model, DMAG by RF with post-run Python code <startpk6>`
- `Example 7: PK Model, Exhaustive Omega Search <startpk7>`
- `Example 8: Emax Model, PSO <startpd8>`
- `Example 9: MOGA <startmoga9>`
- `Example 10: MOGA3 <startmoga10>`

<div id="examples_target">

To get started, download and unzip the [Examples](https://github.com/certara/pyDarwin/tree/master/examples/user) folders from the following [link](https://certara-training.s3.amazonaws.com/Certara+Darwin+Project/pyDarwin_1_1_Examples.zip).

</div>

After setting up your `Python virtual environment <install_python_venv>` and `installing pyDarwin <install_pyDarwin>`, you can simply specify the path to the one of the Example\[n\] folders in the command below and the search will begin:

``` ps1
python -m darwin.run_search_in_folder ./Example1
```

> [!NOTE]
> You may need to edit the path to NONMEM executable e.g., `nmfe_path <nmfe_path_options_desc>` in the `options.json <Options>` file inside each of the example folders to point to the correct location on your machine.
