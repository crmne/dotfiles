function gemini --wraps gemini --description 'gemini in takt-agents.slice via takt agent'
    takt agent --name gemini -- (command -s gemini) $argv
end
