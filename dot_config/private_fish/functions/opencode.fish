function opencode --wraps opencode --description 'opencode in takt-agents.slice via takt agent'
    takt agent --name opencode -- (command -s opencode) $argv
end
