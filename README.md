# coding-agents

Unsophisticated  set of scripts and dockerfiles to build and run
images for `pi` and `opencode` agents, focused mainly on Java 
development, with some Node support for web frontend implementation.

> [!IMPORTANT]
> This repo is my **personal** approach to run containerized
> open source AI agents, powered by any LLM made available through 
> LiteLLM. It is not (and will never be) a general solution 
> for anybody. At most, it might be a useful starting point or
> inspiration for others.

## Structure
- [podman](./podman) - contains Dockerfiles to build all container
  images
- [config](./config) - contains essential (sample) config files to
  make agents work

## Requirements
- `macOS` (Apple Silicon)
- `Podman`
- `LiteLLM` with at least one available LLM through API

> [!TIP]
> Some paths (like Node installed through Homebrew) might be different
> depending on the platform (Apple Silicon vs. Intel). Some commands in
> Bash might not work on Linux/Unix platform.

## Setup
- Setup directories and base configuration for `pi` and/or `opencode`
- Export required environment variables
  - `LITELLM_BASE_URL` - Base URL to access LLMs through `LiteLLM`,
    something like `https://litellm.example.org`
  - `LITELLM_API_KEY` - API token to access LLMs through `LiteLLM`
  - `OPENSERP_BASEURL` - Base URL to access `OpenSERP` for web access and
    search
- Make sure all required environment variables get exposed to the
  containers by checking the `.env` files in [config/env](./config/env)
- Models are auto-detected via `LiteLLM`
- Create `allowed-dirs.conf` from `allowed-dirs.conf.template` and add all
  directories that are allowed to be used with agents

## Run
- build required Podman images via `./buildAgentImages.sh`
- run agents via `./launchAgent.sh <image>`, were `image` can be one
  of the following values:
  - `devbase` - start the foundational dev image (without any agents)
  - `pi` - start `Pi Coding Agent`
  - `opencode` - start `OpenCode` Agent

## FAQ

### How to provide plugins from (private) repositories?

It is an option to use locally installed `OpenCode` or `Pi Coding Agent`
to just manage plugins. They are stored in configuration directories in 
user's home directory that are mounted to the containers. This way they
can be made available inside the container, without giving credentials
to them.

```shell
# Install/update pi packages
pi install npm:<package>
pi update npm:<update>

# Install/update OpenCode packages
opencode plugin add <package>
opencode plugin update <package>
```

### How to configure LiteLLM AI-API Virtual Keys to allow budget access?

Set allowed routes:

```shell
llm_api_routes, /key/info, /model/info, /v1/model/info, /v2/model/info, /user/info, /v2/user/info, /team/info, /model_group/info
```s