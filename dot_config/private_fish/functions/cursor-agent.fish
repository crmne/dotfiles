function cursor-agent --wraps cursor-agent --description 'cursor-agent in takt-agents.slice via takt agent'
    takt agent --name cursor-agent -- (command -s cursor-agent) $argv
end
