
Installation
============

Requirements
------------

* Python 3.10 or later.
* NONMEM, if using the NONMEM execution engine.
* NLME, if using the NLME execution engine.
* R, if required by the selected functionality.

Install from GitHub
-------------------

Clone the repository::

    git clone https://github.com/marksale/pyDarwin2.git

Navigate to the project directory::

    cd pyDarwin2

Create a virtual environment::

    python -m venv .venv

Activate the environment on Windows::

    .venv\Scripts\activate

Install the package::

    pip install -e .
