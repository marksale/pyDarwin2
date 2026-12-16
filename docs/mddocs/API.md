---
title: "API"
---

# API

# API

## High level functions

### run_search

<div id="darwin.run_search">

<div class="automodule" data-members="">

darwin.run_search

</div>

</div>

### run_search_in_folder

<div id="darwin.run_search_in_folder">

<div class="automodule" data-members="" data-undoc-members="">

darwin.run_search_in_folder

</div>

</div>

## Algorithms

### exhaustive

<div class="automodule" data-members="" data-undoc-members="">

darwin.algorithms.exhaustive

</div>

### GA

<div class="automodule" data-members="" data-undoc-members="">

darwin.algorithms.GA

</div>

### OPT

<div class="automodule" data-members="" data-undoc-members="">

darwin.algorithms.OPT

</div>

### downhill

<div class="automodule" data-members="" data-undoc-members="">

darwin.algorithms.run_downhill

</div>

## Model classes

### darwin.Template

<div class="automodule" data-members="" data-undoc-members="">

darwin.Template

</div>

### darwin.Model

<div class="automodule" data-members="" data-undoc-members="">

darwin.Model

</div>

### darwin.ModelCode

<div class="automodule" data-members="" data-exclude-members="_int_to_bin, _code_to_str, _restore_code">

darwin.ModelCode

</div>

### darwin.ModelResults

<div class="automodule" data-members="" data-undoc-members="">

darwin.ModelResults

</div>

### darwin.ModelRun

<div class="automodule" data-members="" data-undoc-members="" data-exclude-members="model_result_class">

darwin.ModelRun

</div>

### darwin.Population

<div class="automodule" data-members="" data-undoc-members="" data-special-members="__init__">

darwin.Population

</div>

## Caching model runs

Duplicate models are commonly encountered during search. To prevent unnecessary runs, all unique models from current search are stored in Model Cache.\
Every new model is checked against the cache. If a match is found, the new model is replaced with cached one, so the result is obtained instantly.\
Currently, only in-memory cache is available, so with large searches (millions of model runs), the memory footprint may be substantial.\
Normally the cache is dumped at the end of every iteration or when you `stop the search <stop_search>`. This behaviour can be affected by `saved_models_readonly <saved_models_readonly_options_desc>` being set to true. You also can load the cache from a `saved state <use_saved_models_options_desc>`.

### darwin.ModelCache

<div class="automodule" data-members="" data-undoc-members="">

darwin.ModelCache

</div>

### darwin.MemoryModelCache

<div class="automodule" data-members="" data-undoc-members="" data-show-inheritance="" data-no-private-members="">

darwin.MemoryModelCache

</div>
