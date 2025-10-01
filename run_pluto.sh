#!/bin/env sh
export JULIA_PROJECT=.

if [ ! -e Manifest.toml ]; then
   julia --project=. -e 'using Pkg; Pkg.instantiate()'
fi
#julia --project=. -e 'using Pluto; Pluto.run(launch_browser=false, require_secret_for_open_links=false, require_secret_for_access=false, auto_reload_from_file=true,disable_writing_notebook_files=true, port=8100)'
julia --project=. -e 'using Pluto; Pluto.run(launch_browser=false, require_secret_for_open_links=false, require_secret_for_access=false, port=8100)'
