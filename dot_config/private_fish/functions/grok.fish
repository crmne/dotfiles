function grok --wraps grok --description 'grok in takt-agents.slice via takt agent'
    takt agent --name grok -- (command -s grok) $argv
end
