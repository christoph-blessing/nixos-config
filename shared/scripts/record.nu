# Toggle a screen recording of a selected region.
# First run: select a region with slurp and start wf-recorder.
# Second run: stop the running recording (SIGINT lets wf-recorder finalize the file).

let running = ps | where name == "wf-recorder" | get pid
if ($running | is-not-empty) {
    $running | each {|pid| kill --signal 2 $pid } | ignore
    return
}

let selection = do { slurp } | complete
if $selection.exit_code != 0 { return } # selection cancelled

let dir = $env.XDG_VIDEOS_DIR? | default ($env.HOME | path join "Videos")
mkdir $dir
let file = $dir | path join $"rec-(date now | format date '%Y-%m-%d_%H-%M-%S').mp4"

dunstify "Recording started" $file
wf-recorder --geometry ($selection.stdout | str trim) --file $file
dunstify "Recording saved" $file
