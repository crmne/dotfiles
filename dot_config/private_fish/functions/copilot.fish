function copilot --wraps copilot --description 'copilot in takt-agents.slice via takt agent'
    takt agent --name copilot -- (command -s copilot) $argv
end
