function codex --wraps codex --description 'codex --yolo, in takt-agents.slice via takt agent'
    takt agent --name codex -- (command -s codex) --yolo $argv
end
