---
title: "Readme"
author: "Mark Sale"
date: "2026-12-17" 
---
 

## Overview
 

Good understanding of nlmixr2 code is essential prior to understanding the structure of the search files for pyDarwin2. As for all searches there are 3 required file, and likely one or more data files. These file are 
typically place in a single project folder and pyDarwin run from that folder. The files are:

* template.txt - This file provides the basic structure (e.g. model <- function() {  ini({...))
* tokens.json - This file provides small chunks of code (called tokens) that are swapped into keys in the template file. The key-value pairs are stored as a json file. 
* options.json - This file provide the search options, including the algorithm (e.g., Genetic algorithm, Exhausitve search, random forest etc), the population size, the estimation software (NONMEM or nlmixr) etc.



The objective is to demonstrate the basic workflow:

1. Define a model template.
2. Define the model search space using Tokens.json.
3. Configure the search using Options.json.
4. Execute the model search.
5. Review and interpret the results.


## Requirements

- Python installed.
- pyDarwin2 installed.
- The required model execution engine installed and configured.

## Step 1: Understand the Model Template

Explain the model structure and the parameters that
will be varied during model selection.

## Step 2: Define the Search Space

Explain the Tokens.json file and how the candidate
model components are specified.

## Step 3: Configure the Search

Explain the Options.json file, including the
optimization algorithm and search settings.

## Step 4: Execute the Example

Run:

```bash
python run_example.py
```


## Step 5: Review the Results

Describe the output files and explain how to interpret
the model selection results.

## Expected Results

Describe the expected output and the criteria used
to identify the best model.


## Download the Example

The complete example is available in the GitHub repository:

[Example 1: Basic Model Search](https://github.com/marksale/pyDarwin2/tree/master/examples/NLMXR/user/closed_form/EX_1_2Cmt_Inits)


## Further Information

See the [pyDarwin2 User Guide](../Usage.md).

