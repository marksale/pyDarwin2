# [pyDarwin](https://github.com/marksale/pyDarwin)

Python solution for using several machine learning methods to search a candidate solution space for the optimal population models in NLME or NONMEM.

Visit [pyDarwin2 Documentation](https://github.com/marksale/pyDarwin/blob/master/docs/mddocs/Algorithms.md) to learn more.

## System Requirements

* Windows 10
* Windows Server 2018, 2019
* CentOS8/RHEL8
* Ubuntu >= 18.04

## Installation Prerequisites

* Python >= 3.10
* nlmixr >= 7.0.1
* NONMEM >= 7.4.3
* R >= 4.0.0 

 


## Installation

If needed, create a new virtual environment: 

`python -m venv .venv`

This will create a virtual environment in the folder `.venv`

Next, use `pip` to install the `pyDarwin2` package from the Certara managed `PyPi` repo:

### Released Version

`pip install pyDarwin2`


## Usage

`python -m darwin.run_search <template_path> <tokens_path> <options_path>`

To execute, call the `run_search` function from the `darwin` module and provide the following file paths as arguments:

1. Template file (e.g., template.txt) - basic shell for NONMEM control files
2. Tokens file (e.g., tokens.json) - json file describing the dimensions of the search space and the options in each dimension
3. Options file (e.g., options.json) - json file describing algorithm, run options, and post-run penalty code configurations.

### Example

After cloning https://github.com/marksale/pydarwin2 from GitHub, navigate to one of the example folders e.g., 

`cd .\pyDarwin\examples\user\Example1`

Then execute:

`python -m darwin.run_search template.txt tokens.json options.json`

*Note: Both absolute and relative file paths are supported.*
