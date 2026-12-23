# Pi Coding Agent

Config goes to `~/.pi/agent`. 

Uses `npm:pi-provider-litellm` plugin to auto-detect models via `LiteLLM`.
The plugin expects the `LiteLLM` url and token to be in environment
variables named `LITELLM_BASE_URL` and `LITELLM_API_KEY`.