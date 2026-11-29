function herdr --wraps herdr --description 'herdr, with its server and every session it starts in takt-agents.slice'
    if test (count $argv) -eq 0; or contains -- $argv[1] server attach
        takt agent --name herdr -- (command -s herdr) $argv
    else
        command herdr $argv
    end
end
