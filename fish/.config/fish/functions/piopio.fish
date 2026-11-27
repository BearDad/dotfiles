function piopio --description 'pio run: clean + compiledb + upload + monitor; optional env as first arg'
    # piopio                  -> default_envs of platformio.ini
    # piopio saffron_s3eth    -> pio run -e saffron_s3eth ...
    # extra args go through to pio run (e.g. piopio saffron_s3eth --upload-port /dev/ttyACM0)
    set -l env_args
    if set -q argv[1]; and not string match -q -- '-*' $argv[1]
        set env_args -e $argv[1]
        set -e argv[1]
    end
    pio run $env_args $argv -t clean -t compiledb -t upload -t monitor
end
