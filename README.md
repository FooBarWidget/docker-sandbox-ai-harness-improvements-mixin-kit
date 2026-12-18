This is a Docker Sandbox mixin kit (v3) that provides quality-of-life improvements for OpenCode.

- Auto mode by default
- Network policy whitelists search providers
- Place Git worktrees in the project mount directory by default instead of ~/.local, so that worktrees can be accessed more easily by the editor
- Configures a cheaper model for exploration instead of the active model (which can be more expensive as well as overkill for the purpose)
  - Set `opencode_explore_model`
- Configures cache warming
  - Disable with `opencode_cache_warming: "false"`
- Persists chat history across sandbox recreations
  - This uses a volume, default 1 GB. Configure the max size with the kit arg `opencode_history_db_max_size`.

## Usage

Add me to your Docker Sandbox allowed sources, like this:

```bash
sbx settings set kit.allowedSources '["docker.io/","dhi.io/","github.com/FooBarWidget/"]'
```

Then in your `sbxenv.yaml`:

```yaml
kits:
  # Replace 'v1.1.0' with the latest Git tag
  - source: "git+https://github.com/FooBarWidget/docker-sandbox-ai-harness-improvements-mixin-kit.git#ref=v1.1.0"
    args:
      opencode_explore_model: "your-preferred-model" # required; example: openai/gpt-6-luna#medium
      opencode_cache_warming: "false" # default: true
      opencode_history_db_max_size: "2g" # default: 1g
```
