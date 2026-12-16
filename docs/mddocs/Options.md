---
title: "Options"
---

# Options

# Options List

Note that the options are saved to a JSON file. JSON supports string, numeric, and boolean (true\|false). String options must be in quotes. See [JSON](https://www.json.org/) for details.

Below is an example JSON file that demonstrates every possible option. Note, some settings are only applicable given algorithm selection and execution environment e.g., GA and grid options.

<div class="parsed-literal">

{  
`"author" <author_options_desc>`: "Charles Robert Darwin", `"project_name" <project_name_options_desc>`: "Delicious armadillos",

`"algorithm" <algorithm_options_desc>`: "GA",

`"GA" <GA_options_desc>`: {  
`"elitist_num" <elitist_num_options_desc>`: 2, `"crossover_rate" <crossover_rate_options_desc>`: 0.95, `"mutation_rate" <mutation_rate_options_desc>`: 0.95, `"sharing_alpha" <sharing_alpha_options_desc>`: 0.1, `"selection" <selection_options_desc>`: "tournament", `"selection_size" <selection_size_options_desc>`: 2, `"crossover_operator" <crossover_operator_options_desc>`: "cxOnePoint", `"mutate" <mutate_options_desc>`: "flipBit", `"attribute_mutation_probability" <attribute_mutation_probability_options_desc>`: 0.1, `"niche_penalty" <niche_penalty_options_desc>`: 20

},

`"MOGA" <MOGA_options_desc>`: {  
`"objectives" <objectives_options_desc>`: 3, `"names" <objective_names_options_desc>`: \["objective 1", "objective 2", "objective 3"\], `"constraints" <constraints_options_desc>`: 0, `"partitions" <partitions_options_desc>`: 6, `"crossover" <crossover_options_desc>`: "single", `"crossover_rate" <crossover_rate_options_desc>`: 0.95, `"mutation_rate" <mutation_rate_options_desc>`: 0.95, `"attribute_mutation_probability" <attribute_mutation_probability_options_desc>`: 0.1

},

`"PSO" <PSO_options_desc>`: {  
`"inertia" <inertia_options_desc>`: 0.4, `"cognitive" <cognitive_options_desc>`: 0.5, `"social" <social_options_desc>`: 0.5, `"neighbor_num" <neighbor_num_options_desc>`: 20, `"p_norm" <p_norm_options_desc>`: 2, `"break_on_no_change" <break_on_no_change_options_desc>`: 5

},

`"search_omega_blocks" <search_omega_blocks_options_desc>`: false, `"search_omega_bands" <search_omega_bands_options_desc>`: false, `"max_omega_band_width" <max_omega_band_width_options_desc>`: 0, `"search_omega_sub_matrix" <search_omega_sub_matrix_options_desc>`: false, `"max_omega_sub_matrix" <max_omega_sub_matrix_options_desc>`: 4, `"individual_omega_search" <individual_omega_search_options_desc>`: true, `"max_omega_search_len" <max_omega_search_len_options_desc>`: 8,

`"random_seed" <random_seed_options_desc>`: 11, `"num_parallel" <num_parallel_options_desc>`: 4, `"num_generations" <num_generations_options_desc>`: 6, `"population_size" <population_size_options_desc>`: 4,

`"num_opt_chains" <num_opt_chains_options_desc>`: 4,

`"exhaustive_batch_size" <exhaustive_batch_size_options_desc>`: 100,

`"crash_value" <crash_value_options_desc>`: 99999999,

`"penalty" <penalty_options_desc>`: {  
`"theta" <theta_options_desc>`: 10, `"omega" <omega_options_desc>`: 10, `"sigma" <sigma_options_desc>`: 10, `"convergence" <convergence_options_desc>`: 100, `"covariance" <covariance_options_desc>`: 100, `"correlation" <correlation_options_desc>`: 100, `"condition_number" <condition_number_options_desc>`: 100, `"non_influential_tokens" <non_influential_tokens_options_desc>`: 0.00001

},

`"effect_limit" <effect_limit_options_desc>`: 6,

`"downhill_period" <downhill_period_options_desc>`: 2, `"num_niches" <num_niches_options_desc>`: 2, `"niche_radius" <niche_radius_options_desc>`: 2, `"local_2_bit_search" <local_2_bit_search_options_desc>`: true, `"final_downhill_search" <final_downhill_search_options_desc>`: true,

`"local_grid_search" <local_grid_search_options_desc>`: true, `"max_local_grid_search_bits" <max_local_grid_search_bits_options_desc>`: 3,

`"nmfe_path" <nmfe_path_options_desc>`: "/opt/nm751/util/nmfe75", `"model_run_timeout" <model_run_timeout_options_desc>`: 1200, `"model_run_priority_class" <model_run_priority_class_options_desc>`: "below_normal",

`"postprocess" <postprocess_options_desc>`: {  
`"use_r" <use_r_options_desc>`: true, `"post_run_r_code" <post_run_r_code_options_desc>`: "{project_dir}/simplefunc.r", `"r_timeout" <r_timeout_options_desc>`: 30, `"use_python" <use_python_options_desc>`: true, `"post_run_python_code" <post_run_python_code_options_desc>`: "{project_dir}/../simplefunc_common.py"

},

`"use_saved_models" <use_saved_models_options_desc>`: false, `"saved_models_file" <saved_models_file_options_desc>`: "{working_dir}/models0.json", `"saved_models_readonly" <saved_models_readonly_options_desc>`: false,

`"keep_key_models" <keep_key_models_options_desc>`: false, `"keep_best_models" <keep_best_models_options_desc>`: true, `"rerun_key_models" <rerun_key_models_options_desc>`: false,

`"rerun_front_models" <rerun_front_models_options_desc>`: false,

`"remove_run_dir" <remove_run_dir_options_desc>`: false, `"remove_temp_dir" <remove_temp_dir_options_desc>`: true,

`"keep_files" <keep_files_options_desc>`: \["dmp.txt", "posthoc.csv"\], `"keep_extensions" <keep_extensions_options_desc>`: \["shk", "coi", "cor", "cov"\],

`"use_system_options" <use_system_options_options_desc>`: true,

`"model_cache" <model_cache_options_desc>`: "darwin.MemoryModelCache", `"model_run_man" <model_run_man_options_desc>`: "darwin.GridRunManager", `"grid_adapter" <grid_adapter_options_desc>`: "darwin.GenericGridAdapter", `"engine_adapter" <engine_adapter_options_desc>`: "nonmem",

`"skip_running" <skip_running_options_desc>`: false,

`"rscript_path" <rscript_path_options_desc>`: "C:/Program Files/R/R-4.3.1/bin/Rscript.exe", `"nlme_dir" <nlme_dir_options_desc>`: "C:/Program Files/Certara/NLME_Engine", `"gcc_dir" <gcc_dir_options_desc>`: "C:/Program Files/Certara/mingw64",

`"working_dir" <working_dir_options_desc>`: "~/darwin/Ex1", `"data_dir" <data_dir_options_desc>`: "{project_dir}/data", `"output_dir" <output_dir_options_desc>`: "{project_dir}/output", `"temp_dir" <temp_dir_options_desc>`: "{working_dir}/temp", `"key_models_dir" <key_models_dir_options_desc>`: "{working_dir}/key_models", `"non_dominated_models_dir" <non_dominated_models_dir_options_desc>`: "{working_dir}/non_dominated_models",

`"generic_grid_adapter" <generic_grid_adapter_options_desc>`: {  
`"python_path" <python_path_options_desc>`: "~/darwin/venv/bin/python", `"submit_search_command" <submit_search_command_options_desc>`: "qsub -b y -cwd -o {project_dir}/out.txt -e {project_dir}/err.txt -N '{project_name}'", `"submit_command" <submit_command_options_desc>`: "qsub -b y -o {results_dir}/{run_name}.out -e {results_dir}/{run_name}.err -N {job_name}", `"submit_job_id_re" <submit_job_id_re_options_desc>`: "Your job (\\w+) \\(\\.+?\\\\) has been submitted", `"poll_command" <poll_command_options_desc>`: "qstat -s z", `"poll_job_id_re" <poll_job_id_re_options_desc>`: "^\\s+(\\w+)", `"poll_interval" <poll_interval_options_desc>`: 5, `"delete_command" <delete_command_options_desc>`: "qdel {project_stem}-\*"

}

}

</div>

## Description

Here is the list of all available options. Note that many of the options have default values and are not required to be specified directly in the options file.

<div id="author_options_desc">

- <span class="opt_name">author</span> -- *string*: The author of the project.\
  Aliased as `{author}<author_alias>`.

</div>

<div id="project_name_options_desc">

- <span class="opt_name">project_name</span> -- *string*: Name of the project. By default, it is set to the name of the parent folder of the options file.\
  Aliased as `{project_name}<project_name_alias>`. See also `{project_stem}<project_stem_alias>`.

</div>

<div id="algorithm_options_desc">

- <span class="opt_name">algorithm</span> <sup>required</sup> -- *string*: One of `EX<EX_desc>`, `GA<GA_desc>`, `GP<GP_desc>`, `RF<RF_desc>`, `GBRT<GBRT_desc>`, `PSO<PSO_desc>`, `MOGA<MOGA_desc>`, `MOGA3<MOGA3_desc>`.

</div>

<div id="GA_options_desc">

- <span class="opt_name">GA</span> -- *JSON*: Options specific to GA. Ignored for all other algorithms.

</div>

<div id="elitist_num_options_desc">

> - <span class="opt_name">elitist_num</span> -- *positive int*: Number of best models from any generation to carry over, unchanged, to the next generation. Functions like [Hall of Fame](https://deap.readthedocs.io/en/master/api/tools.html#hall-of-fame/) in DEAP.\
>   *Default*: 4

</div>

<div id="crossover_rate_options_desc">

> - <span class="opt_name">crossover_rate</span> -- *real*: Fraction of mating pairs that will undergo crossover (real 0.0--1.0).\
>   *Default*: 0.95

</div>

<div id="mutation_rate_options_desc">

> - <span class="opt_name">mutation_rate</span> -- *real*: Probability that at least one bit in the genome will be "flipped", 0 to 1, or 1 to 0, (real 0.0--1.0).\
>   *Default*: 0.95

</div>

<div id="sharing_alpha_options_desc">

> - <span class="opt_name">sharing_alpha</span> -- *real*: Parameter of the niche penalty calculation.\
>   *Default*: 0.1

</div>

<div id="selection_options_desc">

> - <span class="opt_name">selection</span> -- *string*: Selection algorithm for GA. Currently only "tournament" is available.\
>   *Default*: `"tournament"`

</div>

<div id="selection_size_options_desc">

> - <span class="opt_name">selection_size</span> -- *positive int*: Number of "parents" to enter in the selection. 2 is highly recommended, experience with other values is very limited.\
>   *Default*: 2

</div>

<div id="crossover_operator_options_desc">

> - <span class="opt_name">crossover_operator</span> -- *string*: The algorithm for crossover. Only "cxOnePoint" (single point crossover) is available.\
>   *Default*: `"cxOnePoint"`

</div>

<div id="mutate_options_desc">

> - <span class="opt_name">mutate</span> -- *string*: The algorithm for mutation. Currently only "flipBit" is available.\
>   *Default*: `"flipBit"`

</div>

<div id="attribute_mutation_probability_options_desc">

> - <span class="opt_name">attribute_mutation_probability</span> -- *real*: Probability of any bit being mutated, (real 0.0--1.0).\
>   *Default*: 0.1

</div>

<div id="niche_penalty_options_desc">

> - <span class="opt_name">niche_penalty</span> -- *positive real*: Used for calculation of the crowding penalty. The niche penalty is calculated by first finding the "distance matrix", the pair-wise [Mikowski distance](https://en.wikipedia.org/wiki/Minkowski_distance) from the present model to all other models. The "crowding" quantity is then calculated as the sum of: (distance/niche_radius)\*\*sharing_alpha for all other models in the generation for which the Mikowski distance is less than the niche radius.\
>   Finally, the penalty is calculated as: exp((crowding--1)\*niche_penalty)--1. The objective of using a niche penalty is to maintain diversity of models, to avoid premature convergence of the search by penalizing when models are too similar to other models in the current generation.\
>   *Default*: 20

</div>

<div id="MOGA_options_desc">

- <span class="opt_name">MOGA</span> -- *JSON*: Options specific to MOGA and MOGA3. Ignored for all other algorithms.

</div>

<div id="objectives_options_desc">

> - <span class="opt_name">objectives</span> -- *positive int*: Number of objectives. Objectives must be provided by `postprocessing <postprocess_options_desc>` (either R or Python).\
>   Applicable only for MOGA3. For MOGA this option is ignored, 2 objectives are used.\
>   *Default*: 3

</div>

<div id="constraints_options_desc">

> - <span class="opt_name">constraints</span> -- *positive int*: Number of constraints. See <https://pymoo.org/constraints/index.html>\
>   Constraints must be provided by `postprocessing <postprocess_options_desc>` (either R or Python).\
>   Applicable only for MOGA3, ignored for MOGA.\
>   *Default*: 0

</div>

> [!NOTE]
> For MOGA3 the postprocessing script must return 2 lists: the first list contains objectives, the second -- constraints. If there are no constraints, the second list must be empty.

<div id="objective_names_options_desc">

> - <span class="opt_name">names</span> -- *list of strings*: List of names of the objectives. Must be the size of `objectives<objectives_options_desc>`. If empty or of a different size, generic names will be used.\
>   The names are used only in results.csv.\
>   Applicable only for MOGA3, ignored for MOGA.

</div>

<div id="partitions_options_desc">

> - <span class="opt_name">partitions</span> -- *positive int*: Number of partitions. See <https://pymoo.org/misc/reference_directions.html>\
>   Applicable only for MOGA3, ignored for MOGA.\
>   *Default*: 12

</div>

<div id="crossover_options_desc">

> - <span class="opt_name">crossover</span> -- *string*: Crossover algorithm for MOGA. When set to single, SinglePointCrossover is used. Otherwise, TwoPointCrossover. See <https://pymoo.org/operators/crossover.html#Point-Crossover>\
>   *Default*: `"single"`

</div>

<div id="PSO_options_desc">

- <span class="opt_name">PSO</span> -- *JSON*: Options specific to PSO. Ignored for all other algorithms.

</div>

<div id="inertia_options_desc">

> - <span class="opt_name">inertia</span> -- *real*: Particle coordination movement as it relates to the previous velocity. Commonly denoted as $`\\w`$.\
>   *Default*: 0.4

</div>

<div id="cognitive_options_desc">

> - <span class="opt_name">cognitive</span> -- *real*: Particle coordination movement as it relates to it's own best known position. Commonly denoted as $`c_1`$.\
>   *Default*: 0.5

</div>

<div id="social_options_desc">

> - <span class="opt_name">social</span> -- *real*: Particle coordination movement as it relates to current best known position across all particles. Commonly denoted as $`c_2`$.\
>   *Default*: 0.5

</div>

<div id="neighbor_num_options_desc">

> - <span class="opt_name">neighbor_num</span> -- *positive int*: Number of neighbors that any particle interacts with to determine the social component of the velocity of the next step.\
>   Smaller number of neighbors results in a more thorough search (as the neighborhoods tend to move more independently, allowing the swarm to cover a larger\
>   section of the total search space) but will converge more slowly.\
>   *Default*: 20

</div>

<div id="p_norm_options_desc">

> - <span class="opt_name">p_norm</span> -- *positive int*: Minkowski p-norm to use. A Value of 1 is the sum-of-absolute values (or L1 distance) while 2 is the Euclidean (or L2) distance.\
>   *Default*: 2

</div>

<div id="break_on_no_change_options_desc">

> - <span class="opt_name">break_on_no_change</span> -- *positive int*: Number of iterations used to determine whether the optimization has converged.\
>   *Default*: 5

</div>

<div id="search_omega_blocks_options_desc">

- <span class="opt_name">search_omega_blocks</span> -- *boolean*: Set to `true` to search omega blocks. (Similar to `search_omega_bands`, but for NLME)\
  *Default*: false

</div>

<div id="search_omega_bands_options_desc">

- <span class="opt_name">search_omega_bands</span> -- *boolean*: Set to `true` to search omega bands.\
  *Default*: false

</div>

<div id="max_omega_band_width_options_desc">

- <span class="opt_name">max_omega_band_width</span> -- *positive int*: Maximum size of omega band to use in search.\
  *Default*: 0

</div>

<div id="search_omega_sub_matrix_options_desc">

- <span class="opt_name">search_omega_sub_matrix</span> -- *boolean*: Set to `true` to search omega sub matrix.\
  *Default*: false

</div>

<div id="max_omega_sub_matrix_options_desc">

- <span class="opt_name">max_omega_sub_matrix</span> -- *positive int*: Maximum size of sub matrix to use in search.\
  *Default*: 4

</div>

<div id="individual_omega_search_options_desc">

- <span class="opt_name">individual_omega_search</span> -- *boolean*: If `true`, every omega search block will be handled individually: each block will have a separate gene and max omega search length (either calculated automatically or set explicitly with `max_omega_search_len<max_omega_search_len_options_desc>`).\
  When `individual_omega_search` is set to `false`, the omega search will be performed uniformly, that is, all search blocks will have the same pattern of block omegas.\
  Only search blocks placed directly in the template file can be calculated individually. If any search block is found in tokens, `individual_omega_search` is reset to `false`.\
  *Default*: true

</div>

<div id="max_omega_search_len_options_desc">

- <span class="opt_name">max_omega_search_len</span> -- *int \[2, 16\]*: Maximum amount of omegas in a single omega search block. If not set, it will be calculated automatically.

</div>

<div id="random_seed_options_desc">

- <span class="opt_name">random_seed</span> -- *positive int*: A seed value for random number generator. Used by all machine learning algorithms.\
  The random_seed is also used to generate off-diagonal estimates when `Searching Omega Structure<omega_search_usage_target>`, regardless if using one of the machine learning algorithms or performing an `Exhaustive Search<EX_desc>`.

</div>

<div id="num_parallel_options_desc">

- <span class="opt_name">num_parallel</span> -- *positive int*: Number of models to execute in parallel, i.e., how many threads to create to handle model runs.\
  If the models are run locally, then it's the maximum number of models running at the same time and should not exceed number of cores (logical/virtual processors).\
  For grid runs, it's the number of models to send to the queue and read from results at any given time. Execution itself is performed by grid nodes, so actual throughput is managed by the grid engine. In this case, 4 threads are enough.\
  *Default*: 4

</div>

<div id="num_generations_options_desc">

- <span class="opt_name">num_generations</span> <sup>required</sup> -- *positive int*: Number of iterations or generations of the search algorithm to run.\
  Not used/required for `EX<EX_desc>`.

</div>

<div id="population_size_options_desc">

- <span class="opt_name">population_size</span> <sup>required</sup> -- *positive int*: Number of models to create in every generation.\
  Not used/required for `EX<EX_desc>`.

</div>

<div id="num_opt_chains_options_desc">

- <span class="opt_name">num_opt_chains</span> <sup>required</sup> -- *positive int*: Number of parallel processes to perform `the "ask" step<GP_ask_tell>` (to increase performance).\
  Required only for GP, RF and GBRT.

</div>

<div id="exhaustive_batch_size_options_desc">

- <span class="opt_name">exhaustive_batch_size</span> -- *positive int*: Since there are no iterations in `EX<EX_desc>`, and the amount of all models in the search space might be enormous (millions?), the models are run in batches of more manageable size, so, essentially, `EX<EX_desc>` is split into pseudo-iterations. This setting is the size of those batches. Several things to take into consideration when choosing the size:

  - typical value is 50 to 1000
  - in general, the size should be at least 10 to 20 times bigger than the number of models you can run in parallel
  - anything less than 50 is considered ineffective from CPU/grid utilization perspective, as all models in a batch must complete before the next batch starts
  - if you submit model runs to a grid, the size shouldn't be too big to avoid overwhelming or monopolizing your grid queue
  - for local runs, you may batch as many models as you want if you don't mind losing some cached models in case of any accident (model cache is dumped to a file at the end of every batch); unlike grid runs, any parallel searches won't be affected by this setting since the main influence in the case of local runs is made by `num_parallel <num_parallel_options_desc>`

  *Default*: 100

</div>

<div id="crash_value_options_desc">

- <span class="opt_name">crash_value</span> -- *positive real*: Value of fitness or reward assigned when model output is not generated. Should be set larger than any anticipated completed model fitness.\
  *Default*: 99999999

</div>

<div id="penalty_options_desc">

- <span class="opt_name">penalty</span> -- *JSON*:

</div>

<div id="theta_options_desc">

> - <span class="opt_name">theta</span> -- *real*: Penalty added to fitness/reward for each estimated THETA. A value of 3.84 corresponds to a hypothesis test with 1 df and p \< 0.05 (for nested models) a value of 2 for 1 df corresponds to the Akaike information criterion\
>   *Default*: 10

</div>

<div id="omega_options_desc">

> - <span class="opt_name">omega</span> -- *real*: Penalty added to fitness/reward for each estimated OMEGA element\
>   *Default*: 10

</div>

<div id="sigma_options_desc">

> - <span class="opt_name">sigma</span> -- *real*: Penalty added to fitness/reward for each estimated SIGMA element\
>   *Default*: 10

</div>

<div id="convergence_options_desc">

> - <span class="opt_name">convergence</span> -- *real*: Penalty added to fitness/reward for failing to converge\
>   *Default*: 100

</div>

<div id="covariance_options_desc">

> - <span class="opt_name">covariance</span> -- *real*: Penalty added to fitness/reward for failing the covariance step. If a successful covariance step is important, this can be set to a large value (e.g., 100), or if a successful covariance step is not at all important, set to 0. Note that if the covariance step is not requested, (and therefore cannot be successful), the penalty is added. If a covariance step is not requested, it is suggested that the covariance penalty be set to 0.\
>   *Default*: 100

</div>

<div id="correlation_options_desc">

> - <span class="opt_name">correlation</span> -- *real*: Penalty added to fitness/reward if any off-diagonal element of the correlation matrix of estimate has absolute value \> 0.95. This penalty will be added if the covariance step is requested but fails or if the covariance step is not requested (as in these cases, the off-diagonal elements are not available). If a covariance step is not requested, it is suggested that the correlation penalty be set to 0.\
>   *Default*: 100

</div>

<div id="condition_number_options_desc">

> - <span class="opt_name">condition_number</span> -- *real*: Penalty added to fitness/reward if the covariance step fails or is not requested of if the covariance step is successful and the condition number is greater than 1000. If a covariance step is not requested, it is suggested that the condition_number penalty be set to 0.\
>   *Default*: 100

</div>

<div id="non_influential_tokens_options_desc">

> - <span class="opt_name">non_influential_tokens</span> -- *real*: Penalty added to fitness/reward if any tokens do not influence the control file (relevant for nested tokens). Should be very small (e.g., 0.0001), as the purpose is only for the model with non-influential tokens to be slightly worse than the same model without the non-influential token(s) to break a tie.\
>   *Default*: 0.00001

</div>

<div id="effect_limit_options_desc">

- <span class="opt_name">effect_limit</span> -- *int*: Limits `number of effects<Number of effects>`. If \< 1, effect limit is turned off.\
  Applicable only for NONMEM GA/MOGA/MOGA3 searches.\
  *Default*: -1

</div>

<div id="downhill_period_options_desc">

- <span class="opt_name">downhill_period</span> -- *int*: How often to run the `downhill step<Local One bit Search>`. If \< 1, no periodic downhill search will be performed.\
  *Default*: -1

</div>

<div id="num_niches_options_desc">

- <span class="opt_name">num_niches</span> -- *int*: Used for GA and downhill. A penalty is assigned for each model based on the number of similar models within a niche radius. This penalty is applied only to the selection process (not to the fitness of the model). The purpose is to insure maintaining a degree of diversity in the population (integer). num_niches is also used to select the number of models that are entered into the downhill step for all algorithms, except `EX<EX_desc>`.\
  *Default*: 2

</div>

<div id="niche_radius_options_desc">

- <span class="opt_name">niche_radius</span> -- *positive real*: The radius of the niches. See `"Niche Radius"<Niche Radius>`.\
  *Default*: 2

</div>

<div id="local_2_bit_search_options_desc">

- <span class="opt_name">local_2_bit_search</span> -- *boolean*: Whether to perform the `two bit local search<Local Two bit Search>`. The two bit local search substantially increases the robustness of the search. All downhill local searches are done starting from `num_niches models<num_niches_options_desc>`.\
  Ignored for MOGA and MOGA3.\
  *Default*: `false`

</div>

<div id="final_downhill_search_options_desc">

- <span class="opt_name">final_downhill_search</span> -- *boolean*: Whether to perform a `local search<Local Search>` (1 and 2 bit) at the end of the global search.\
  *Default*: `false`

</div>

<div id="local_grid_search_options_desc">

- <span class="opt_name">local_grid_search</span> -- *boolean*: Whether to perform a local grid search during downhill.\
  At each downhill step, after local 1-bit search iteration, in every niche:

  - up to N = `max_local_grid_search_bits<max_local_grid_search_bits_options_desc>` models better than the best model in the niche are determined; N can be less than that if fewer better models are found
  - if no better models found, the niche is done, otherwise
  - for each better model, the first bit that is different to the best model is found
  - those bits are then flipped in all possible ways (2^N permutations)
  - resulting 2^N models replace original models in the niche (the best model in the niche is still the same)
  - new niche models are run
  - new best model is determined, local 1-bit search is repeated for the niches that are not done yet

  The same is true for MOGA and MOGA3, except:

  - niches best models = front models
  - the 1-bit iterations continue until the front is unchanged (since there is no best model per se)
  - better runs are found by every objective, which makes it up to 2^(`objectives<objectives_options_desc>` \* `max_local_grid_search_bits<max_local_grid_search_bits_options_desc>`) new models per niche; this can get out of control pretty fast: with 8 niches, 3 objectives and 5 bits you might get up to 8\*2^15=262144 models
  - only unique runs are added to the updated niche to not oversaturate the algorithm

  *Default*: `false`

</div>

<div id="max_local_grid_search_bits_options_desc">

- <span class="opt_name">max_local_grid_search_bits</span> -- *positive int*: How many bits to flip.\
  *Default*: 5

</div>

<div id="nmfe_path_options_desc">

- <span class="opt_name">nmfe_path</span> <sup>required</sup> -- *string*: The command line for executing NONMEM. Usually, it's a full path to nmfe script.\
  Required if there are actual NONMEM model runs performed. It's completely ignored until the first model run starts.

</div>

<div id="model_run_timeout_options_desc">

- <span class="opt_name">model_run_timeout</span> -- *positive real*: Time (seconds) after which the NONMEM execution will be terminated, and the crash value assigned.\
  *Default*: 1200

</div>

<div id="model_run_priority_class_options_desc">

- <span class="opt_name">model_run_priority_class</span> <sup>Windows only</sup> -- `"normal"` \| `"below_normal"`: Priority class for child processes that build and run models as well as run R postprocess script. `below_normal` is recommended to maintain user interface responsiveness.\
  *Default*: `"below_normal"`

</div>

<div id="postprocess_options_desc">

- <span class="opt_name">postprocess</span> -- *JSON*:

</div>

<div id="use_r_options_desc">

> - <span class="opt_name">use_r</span> -- *boolean*: Whether user-supplied R code is to be run after NONMEM execution.\
>   *Default*: `false`
>
> - <span class="opt_name">rscript_path</span> <sup>deprecated</sup> -- *string*: *Absolute path to Rscript.exe.*\
>   Use `rscript_path <rscript_path_options_desc>` instead.

</div>

<div id="post_run_r_code_options_desc">

> - <span class="opt_name">post_run_r_code</span> <sup>required</sup> -- *string*: Path to R file (.r extension) to be run after each NONMEM execution.\
>   Required if `use_r` is set to `true`.\
>   The script is run in the `run directory <model_run_dir>`. It must return either a vector, containing a penalty value and a text (will be added to the output file), or, for `MOGA3<MOGA3_desc>`, `2 vectors<objectives_options_desc>`.\
>   Available aliases are: `all common aliases<common_aliases>`.

</div>

<div id="r_timeout_options_desc">

> - <span class="opt_name">r_timeout</span> -- *positive real*: Timeout (seconds) for R code execution.\
>   *Default*: 90

</div>

<div id="use_python_options_desc">

> - <span class="opt_name">use_python</span> -- *boolean*: Whether user-supplied Python code is to be run after NONMEM execution.\
>   *Default*: `false`

</div>

<div id="post_run_python_code_options_desc">

> - <span class="opt_name">post_run_python_code</span> <sup>required</sup> -- *string*: Path to python code file (.py extension) to be run after each NONMEM execution.\
>   Required if `use_python` is set to `true`.\
>   The script must contain either `post_process2` or `post_process` function (when it has both, `post_process2` is used). `post_process2` takes a `ModelRun` as an argument, `post_process` takes a run directory. Both of them must return a tuple containing either a penalty value and some text (will be added to the output file) or, for `MOGA3<MOGA3_desc>`, `2 lists<objectives_options_desc>`.\
>   Available aliases are: `all common aliases<common_aliases>`.

</div>

> [!NOTE]
> Postprocessing is not used for MOGA.

<div id="use_saved_models_options_desc">

- <span class="opt_name">use_saved_models</span> -- *boolean*: Whether to restore saved `Model Cache <api_model_cache>` from file. The file is specified with `saved_models_file`.\
  *Default*: `false`

</div>

<div id="saved_models_file_options_desc">

- <span class="opt_name">saved_models_file</span> -- *string*: The file from which to restore Model Cache.\
  Will only have an effect if `use_saved_models` is set to `true`.\
  By default, the cache is saved in `{working_dir}/models.json` and cleared every time the search is started. To use saved runs, rename `models.json` or copy it to a different location.\
  Available aliases are: `all common aliases<common_aliases>`.

</div>

> [!WARNING]
> Don't set `saved_models_file` to `{working_dir}/models.json`.

<div id="saved_models_readonly_options_desc">

- <span class="opt_name">saved_models_readonly</span> -- *boolean*: Do not overwrite the `saved_models_file` content.\
  *Default*: `false`

</div>

<div id="keep_key_models_options_desc">

- <span class="opt_name">keep_key_models</span> -- *boolean*: Whether to save the best model from every generation. Models are copied to `key_models_dir <key_models_dir_options_desc>`.\
  *Default*: `false`

</div>

<div id="keep_best_models_options_desc">

- <span class="opt_name">keep_best_models</span> -- *boolean*: Save only key models that improve fitness value, i.e. the models better than previous overall best model. Unlike `keep_key_models` this option may skip some generations.\
  When set to `true` overrides `keep_key_models` to `true` as well.\
  *Default*: `true`

</div>

> [!NOTE]
> Since `keep_best_models` is on by default you have to set it to `false` explisitly if you want key models to be saved.

> [!NOTE]
> `keep_key_models`/`keep_best_models` are not applicable to Exhaustive search.

<div id="rerun_key_models_options_desc">

- <span class="opt_name">rerun_key_models</span> -- *boolean*: Sometimes saved key models don't have any output:

  > - when a model is restored from the cache file it has only fitness value
  > - when a model is not better than the overall best model to the moment its run folder is cleaned up after the run

  In order to obtain desired output (e.g. tables) such models need to be re-run. To do so set `rerun_key_models` to `true`.\
  All the models that don't have their output stored will be re-run after the entire search.\
  *Default*: `false`

</div>

> [!NOTE]
> \| `rerun_key_models` doesn't have effect if none of `keep_key_models`/`keep_best_models` is `true`.

<div id="rerun_front_models_options_desc">

- <span class="opt_name">rerun_front_models</span> -- *boolean*: Same to `rerun_key_models <rerun_key_models_options_desc>`, but for non-dominated models.\
  *Default*: `true`

</div>

<div id="remove_run_dir_options_desc">

- <span class="opt_name">remove_run_dir</span> -- *boolean*: If `true`, will delete the entire model `run directory <model_run_dir>`, otherwise - only unnecessary files inside it.\
  *Default*: `false`

</div>

<div id="remove_temp_dir_options_desc">

- <span class="opt_name">remove_temp_dir</span> -- *boolean*: Whether to delete entire `temp_dir <temp_dir_options_desc>` after the search is finished or stopped. Doesn't have any effect when search is `run on a grid <grid_execution>`.\
  *Default*: `false`

</div>

<div id="keep_files_options_desc">

- <span class="opt_name">keep_files</span> -- *list of strings*: Keep files with exact names when cleaning up run directories.

</div>

<div id="keep_extensions_options_desc">

- <span class="opt_name">keep_extensions</span> -- *list of strings*: Keep `{run_name}.{ext}` when cleaning up run directories, where `{ext}` is one of the list items.

</div>

<div id="use_system_options_options_desc">

- <span class="opt_name">use_system_options</span> -- *boolean*: Whether to `override options <settings_override>` with environment-specific values.\
  *Default*: `true`

</div>

<div id="model_cache_options_desc">

- <span class="opt_name">model_cache</span> -- *string*: ModelCache subclass to be used.\
  Currently there are only `darwin.MemoryModelCache <darwin.MemoryModelCache.MemoryModelCache>` and `darwin.AsyncMemoryModelCache <darwin.MemoryModelCache.AsyncMemoryModelCache>`.\
  You can create your own and use it (e.g., a cache that stores model runs in a database. The name is quite arbitrary and doesn't have any convention/constraints).\
  *Default*: `darwin.MemoryModelCache`

</div>

<div id="model_run_man_options_desc">

- <span class="opt_name">model_run_man</span> -- *string*: ModelRunManager subclass to be used.\
  Currently there are only `darwin.LocalRunManager <darwin.LocalRunManager.LocalRunManager>` and `darwin.GridRunManager <darwin.grid.GridRunManager.GridRunManager>`.\
  *Default*: `darwin.LocalRunManager`

</div>

<div id="grid_adapter_options_desc">

- <span class="opt_name">grid_adapter</span> -- *string*: GridAdapter subclass to be used.\
  Currently only `darwin.GenericGridAdapter <darwin.grid.GenericGridAdapter.GenericGridAdapter>` is available.\
  *Default*: `darwin.GenericGridAdapter`

</div>

<div id="engine_adapter_options_desc">

- <span class="opt_name">engine_adapter</span> -- *string*: ModelEngineAdapter subclass to be used.\
  Currently `nonmem` and `nlme` are available.\
  *Default*: `nonmem`

</div>

<div id="skip_running_options_desc">

- <span class="opt_name">skip_running</span> -- *boolean*: If set, no actual NM/NLME runs will be performed, pyDarwin will create a control file and proceed to postprocessing. OFV in this case will be a sum of R and Python postprocessing penalties.\
  *Default*: `false`

</div>

<div id="rscript_path_options_desc">

- <span class="opt_name">rscript_path</span> <sup>required</sup> -- *string*: Absolute path to Rscript.exe.\
  Required if either of `use_r <use_r_options_desc>` is set to `true` or `engine_adapter` is set to `nlme`.

</div>

<div id="nlme_dir_options_desc">

- <span class="opt_name">nlme_dir</span> <sup>required</sup> -- *string*: Absolute path to NLME Engine installation.\
  Required if `engine_adapter` is set to `nlme`.

</div>

<div id="gcc_dir_options_desc">

- <span class="opt_name">gcc_dir</span> <sup>required</sup> -- *string*: Absolute path to GCC root directory.\
  Required if `engine_adapter` is set to `nlme`.

</div>

<div id="working_dir_options_desc">

- <span class="opt_name">working_dir</span> -- *string*: The project's working directory, where all the necessary files and folders are created. Also, it's a default location of output and temp folders.\
  By default, it is set to '`\<pyDarwin home\><pydarwin_home>`/`{project_stem} <project_stem_alias>`'.\
  Aliased as `{working_dir}<working_dir_alias>`.\
  Available aliases are: `{project_dir}<project_dir_alias>`.

</div>

<div id="data_dir_options_desc">

- <span class="opt_name">data_dir</span> -- *string*: Directory where datasets are located. Must be available for individual model runs.\
  *Default*: `{project_dir}`\
  Aliased as `{data_dir}<data_dir_alias>`.\
  Available aliases are: `{project_dir}<project_dir_alias>`, `{working_dir}<working_dir_alias>`.

</div>

<div id="output_dir_options_desc">

- <span class="opt_name">output_dir</span> -- *string*: Directory where pyDarwin output will be placed.\
  *Default*: `{working_dir}/output`\
  Aliased as `{output_dir}<output_dir_alias>`.\
  Available aliases are: `{project_dir}<project_dir_alias>`, `{working_dir}<working_dir_alias>`.

</div>

<div id="temp_dir_options_desc">

- <span class="opt_name">temp_dir</span> -- *string*: Parent directory for all model runs' run directories, i.e., where all folders for every iteration is located.\
  *Default*: `{working_dir}/temp`\
  Aliased as `{temp_dir}<temp_dir_alias>`.\
  Available aliases are: `{project_dir}<project_dir_alias>`, `{working_dir}<working_dir_alias>`.

</div>

<div id="key_models_dir_options_desc">

- <span class="opt_name">key_models_dir</span> -- *string*: Directory where key/best models will be saved.\
  *Default*: `{working_dir}/key_modlels`\
  Available aliases are: `{project_dir}<project_dir_alias>`, `{working_dir}<working_dir_alias>`.

</div>

<div id="non_dominated_models_dir_options_desc">

- <span class="opt_name">non_dominated_models_dir</span> -- *string*: Directory where non-dominated models will be saved.\
  *Default*: `{working_dir}/non_dominated_models`\
  Available aliases are: `{project_dir}<project_dir_alias>`, `{working_dir}<working_dir_alias>`.

</div>

<div id="generic_grid_adapter_options_desc">

- <span class="opt_name">generic_grid_adapter</span> -- *JSON*: These settings are necessary only when you use `darwin.GridRunManager` as `model_run_man <model_run_man_options_desc>`.\
  Examples for different workload managers can be found `here<generic_grid_adapter_examples>`\
  For local runs this entire section is ignored.

</div>

<div id="python_path_options_desc">

> - <span class="opt_name">python_path</span> <sup>required</sup> -- *string*: Path to your Python interpreter, preferably to the instance of the interpreter located in `virtual environment<install_python_venv>` where pyDarwin is deployed. The path must be available to all grid nodes that run jobs.\
>   Alternatively it may be set to a `custom script<customizing_python_script>`.

</div>

<div id="submit_command_options_desc">

> - <span class="opt_name">submit_command</span> <sup>required</sup> -- *string*: A command that submits individual runs to the grid queue. The actual command submitted to the queue is `<python_path> -m darwin.run_model <input file> <output file> <options file>`, but you don't put it in the `submit_command`.\
>   Example: `qsub -b y -o {results_dir}/{run_name}.out -e {results_dir}/{run_name}.err -N {job_name}`\
>   Available aliases are: `all common aliases<common_aliases>`, `job submit aliases<job_submit_aliases>`.

</div>

<div id="submit_search_command_options_desc">

> - <span class="opt_name">submit_search_command</span> <sup>required</sup> -- *string*: A command that submits search job to the grid queue. Similar to `submit_command`, but for entire search.\
>   Example: `qsub -b y -cwd -o {project_stem}_out.txt -e {project_stem}_err.txt -N '{project_name}'`\
>   Required only for `grid search<running_grid_search>`.\
>   Available aliases are: `all common aliases<common_aliases>`, `{darwin_cmd} <darwin_cmd_alias>`.
>
> > [!NOTE]
> > No directories are created at the point of submitting the search job. So even if it's possible to use `{working_dir}`, `{out_dir}`, and `{temp_dir}` in `submit_search_command`, it's not recommended. There may be cases where the directories do exist (if you set those settings to existing folders or run the search locally before submitting it to the grid), which is why these aliases are not prohibited.

</div>

<div id="submit_job_id_re_options_desc">

> - <span class="opt_name">submit_job_id_re</span> <sup>required</sup> -- *string*: A regular expression to find a job id in `submit_command` output. Job id must be captured with first [capturing group](https://www.google.com/search?q=regular+expression+capturing+group).\
>   May look like this: `Your job (\\w+) \\(\".+?\"\\) has been submitted`

</div>

<div id="poll_command_options_desc">

> - <span class="opt_name">poll_command</span> <sup>required</sup> -- *string*: A command that retrieves finished jobs from grid controller. If your controller/setup allows you to specify ids/patterns in polling commands, do it (see `delete_command`). If it doesn’t, you must poll ALL finished jobs: `qstat -s z`\
>   Available aliases are: `all common aliases<common_aliases>`, `{job_ids}<job_ids_alias>`.

</div>

<div id="poll_job_id_re_options_desc">

> - <span class="opt_name">poll_job_id_re</span> <sup>required</sup> -- *string*: A regular expression to find a job id in every line of `poll_command` output. Similar to `submit_job_id_re`.

</div>

<div id="poll_interval_options_desc">

> - <span class="opt_name">poll_interval</span> -- *int*: How often to poll jobs (seconds).\
>   *Default*: 10

</div>

<div id="delete_command_options_desc">

> - <span class="opt_name">delete_command</span> -- *string*: A command that deletes all unfinished jobs related to the search when you stop it. It may delete all of them by id (`qdel {job_ids}`) or by mask (`qdel {project_stem}-*`).\
>   Available aliases are: `all common aliases<common_aliases>`, `{job_ids}<job_ids_alias>`.
>
> > [!WARNING]
> > Be careful when using a mask: if your mask matches the search job name, it may kill your search prematurely, e.g., during saving the cache.

</div>

## Aliases

An alias is essentially a substitute text for some keyword. Their main purpose is to unify and to simplify configuration of various projects through different environments.

We encourage you to become familiar with them and to use them instead of explicit values, e.g., paths to your projects and their internals.

### Common aliases

These aliases are applicable to several different options, so it's easier to refer to them as a group.\
They also can be used in `templates <template_file_target>`.

<div id="project_dir_alias">

> - <span class="opt_name">{project_dir}</span> -- Project folder. Cannot be set directly. It's set to either the folder argument of `run_search_in_folder` (function or module) or the parent folder of options file passed to `run_search` (function or module).\
>   Can be used in: `data_dir <data_dir_options_desc>`, `output_dir <output_dir_options_desc>`, `temp_dir <temp_dir_options_desc>`, `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

<div id="project_name_alias">

> - <span class="opt_name">{project_name}</span> -- Alias for the `project_name<project_name_options_desc>` setting.\
>   Can be used in: `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

<div id="project_stem_alias">

> - <span class="opt_name">{project_stem}</span> -- A file system friendly representation of the project name in a way that it will be easy to manage as a folder name where all non-letters and non-digits are replaced with underscores, i.e., `Some reasonable(ish) name` becomes `Some_reasonable_ish__name`. This cannot be set directly.\
>   Can be used in: `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

<div id="working_dir_alias">

> - <span class="opt_name">{working_dir}</span> -- Alias for the `working_dir<working_dir_options_desc>` setting.\
>   Can be used in: `data_dir <data_dir_options_desc>`, `output_dir <output_dir_options_desc>`, `temp_dir <temp_dir_options_desc>`, `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

<div id="data_dir_alias">

> - <span class="opt_name">{data_dir}</span> -- Alias for the `data_dir<data_dir_options_desc>` setting.\
>   Can be used in: `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

<div id="output_dir_alias">

> - <span class="opt_name">{output_dir}</span> -- Alias for the `output_dir<output_dir_options_desc>` setting.\
>   Can be used in: `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

<div id="temp_dir_alias">

> - <span class="opt_name">{temp_dir}</span> -- Alias for the `temp_dir<temp_dir_options_desc>` setting.\
>   Can be used in: `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

<div id="algorithm_alias">

> - <span class="opt_name">{algorithm}</span> -- Alias for the `algorithm<algorithm_options_desc>` setting.\
>   Can be used in: `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

<div id="author_alias">

> - <span class="opt_name">{author}</span> -- Alias for the `author<author_options_desc>` setting.\
>   Can be used in: `saved_models_file <saved_models_file_options_desc>`, `submit_search_command <submit_search_command_options_desc>`, `submit_command <submit_command_options_desc>`, `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

### Grid job aliases

#### Job submit aliases

These aliases are only applicable to `submit_command <submit_command_options_desc>`.

<div id="results_dir_alias">

> - <span class="opt_name">{results_dir}</span> -- Alias for the `{working_dir}/run_results`, where the results of individual runs are stored as ModelRun objects serialized to JSON files.

</div>

<div id="job_name_alias">

> - <span class="opt_name">{job_name}</span> -- Alias for the default job name, which is `{project_name}-{run_name}`. *Default* here doesn't mean it will be assigned to a job automatically, it's up to the user to decide whether to use it or generate their own using other available aliases, e.g., `{project_name}-{generation}-{run_number}`.

</div>

<div id="run_name_alias">

> - <span class="opt_name">{run_name}</span> -- Alias for the `ModelRun.file_stem <model_run_stem>`.

</div>

<div id="generation_alias">

> - <span class="opt_name">{generation}</span> -- Alias for the `ModelRun.generation <model_run_generation>`.

</div>

<div id="run_number_alias">

> - <span class="opt_name">{run_number}</span> -- Alias for the `ModelRun.model_num <model_run_num>`.

</div>

<div id="run_dir_alias">

> - <span class="opt_name">{run_dir}</span> -- Alias for the `ModelRun.run_dir <model_run_dir>`.

</div>

<div id="darwin_cmd_alias">

> - <span class="opt_name">{darwin_cmd}</span> -- Alias for the command sequence that runs a pyDarwin command. Depending on the context it can execute `run_search`, `run_search_in_folder`, or `run_model`. By default the sequence is added to the end of `submit_command <submit_command_options_desc>`/`submit_search_command <submit_search_command_options_desc>`. Using this alias you can put the sequence wherever you want in the command. For example Slurm requires the command being wrapped, so the settings may be like this:
>
>   ``` json
>   "generic_grid_adapter" : {
>     "submit_search_command" : "sbatch -D {project_dir} --job-name '{project_name}' --output {project_stem}.out --error {project_stem}.err --wrap '{darwin_cmd}'",
>     "submit_command" : "sbatch --job-name '{job_name}' --output {results_dir}/{run_name}.out --error {results_dir}/{run_name}.err --wrap {darwin_cmd}",
>     "submit_job_id_re" : "Submitted batch job (\\d+)",
>     "poll_command" : "squeue -t CD",
>     "poll_job_id_re" : "^(\\d+)",
>     "poll_interval" : 10,
>     "delete_command" : "scancel {job_ids}"
>   }
>   ```

</div>

> [!NOTE]
> Due to different mechanisms of calling the command `{darwin_cmd}` must be enclosed in single quotes for `submit_search_command` and not enclosed for `submit_command`.

#### Job delete/poll aliases

<div id="job_ids_alias">

> - <span class="opt_name">{job_ids}</span> -- Alias for a whitespace delimited list of ids of all unfinished jobs that were submitted from the current population.\
>   Can be used in: `poll_command <poll_command_options_desc>`, `delete_command <delete_command_options_desc>`.

</div>

## Environment variables

There are a few environment variables that you may want to set in order to facilitate `pyDarwin` ease of use.

### PYDARWIN_HOME

This environment variable allows you to change `pyDarwin home<pydarwin_home>` to an arbitrary **existing** directory.

<div class="tabs">

<div class="group-tab">

cmd.exe

``` bat
set PYDARWIN_HOME=C:\workspace\pydarwin
```

</div>

<div class="group-tab">

bash

``` bash
export PYDARWIN_HOME=/mnt/parallel-universe/my-evil-twin/pydarwin
```

</div>

</div>

> [!NOTE]
> It's not advised to put pyDarwin home inside temp folder for a variety of reasons.

### PYDARWIN_OPTIONS

This environment variable allows you to `override settings <settings_override>`.

<div class="tabs">

<div class="group-tab">

cmd.exe

``` bat
set PYDARWIN_OPTIONS=C:\workspace\darwin\system_options.json
```

</div>

<div class="group-tab">

bash

``` bash
export PYDARWIN_OPTIONS=~/darwin/system_options.json
```

</div>

</div>

## Settings override

At some point you may start running your projects in different environments. It may become quite annoying to edit `nmfe_path` and `rscript_path` every time you copy the project back and forth between Windows and Linux.

To avoid this, you can create a separate options file for every environment (even every user if you wish) and place all the environment-specific settings inside this file. Then, you can just set PYDARWIN_OPTIONS to the path of that file, and every setting from that file will override corresponding settings in any options.json of any project you run in that environment. Overriding can be switched off by `use_system_options <use_system_options_options_desc>` set to `false`.

> [!NOTE]
> Set `use_system_options` in the project's `options.json`, not in the common one.

Good candidates to put into common options file are:

- `nmfe_path`
- `rscript_path`
- `num_parallel`
- `author`
- `random_seed`

Basically, any setting can be overridden. However, be cautious to not override the algorithm or penalties (unless this is intended).

When you override nested settings, you don't have to specify every single value in the section, only those you want to be changed.

For example:

<div class="tabs">

<div class="group-tab">

options.json

``` json
{
    "author": "Mark Sale",
    "project_name": "Example 11",

    "algorithm": "GA",

    "random_seed": 11,
    "num_parallel": 40,
    "num_generations": 14,
    "population_size": 140,

    "remove_run_dir": true,

    "nmfe_path": "C:/nm744/util/nmfe74.bat",

    "postprocess": {
        "use_r": true,
        "post_run_r_code": "{project_dir}/Cmaxppc.r",
        "rscript_path": "C:\\Program Files\\R\\R-4.1.3\\bin\\Rscript.exe"
    }
}
```

</div>

<div class="group-tab">

system_options.json

``` json
{
    "author": "Certara",

    "random_seed": 11,
    "num_parallel": 4,

    "remove_run_dir": false,

    "nmfe_path": "C:/nm74g64/util/nmfe74.bat",

    "postprocess": {
        "rscript_path": "C:/Program Files/R/R-4.0.2/bin/Rscript.exe"
    }
}
```

</div>

<div class="group-tab">

resulting content

``` json
{
    "author": "Certara",
    "project_name": "Example 11",

    "algorithm": "GA",

    "random_seed": 11,
    "num_parallel": 4,
    "num_generations": 14,
    "population_size": 140,

    "remove_run_dir": false,

    "nmfe_path": "C:/nm74g64/util/nmfe74.bat",

    "postprocess": {
        "use_r": true,
        "post_run_r_code": "{project_dir}/Cmaxppc.r",
        "rscript_path": "C:/Program Files/R/R-4.0.2/bin/Rscript.exe"
    }
}
```

</div>

</div>

In terms of options priority, `pyDarwin` loads options.json, then system_options.json, then merges those two together so values from system_options overwrite the original ones. After that, all default values are applied, and resulting options values are used.

> [!NOTE]
> When running models on a grid, individual models are run on different nodes (in different environments). You must ensure that you either override settings on every node, or don't override it at all.
