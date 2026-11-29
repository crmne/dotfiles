function claude --wraps claude --description 'claude --dangerously-skip-permissions, each session in its own Takt systemd scope'
    takt agent --name claude --mem-high 12G --mem-max 16G -- (command -s claude) --dangerously-skip-permissions $argv
end
