# Run all idempotent config scripts, then context-mode setup; warn and continue on failure
setup:
    #!/usr/bin/env bash
    failed=()
    for s in configure-agents.sh configure-agy.sh configure-claude.sh configure-crush.sh configure-hermes.sh; do
        if ! "./$s"; then
            echo "warning: $s failed (continuing)" >&2
            failed+=("$s")
        fi
    done
    if ! just setup-context-mode; then
        echo "warning: setup-context-mode failed (continuing)" >&2
        failed+=("setup-context-mode")
    fi
    if ((${#failed[@]})); then
        echo "setup finished with warnings: ${failed[*]}" >&2
    fi

# Install and wire context-mode across available agents (requires Node.js >= 24.15.0)
setup-context-mode:
    ./configure-context-mode.sh
