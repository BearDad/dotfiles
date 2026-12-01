# Subcommands of ethlan (functions/ethlan.fish); only the first argument
complete -c ethlan -f
complete -c ethlan -n 'test (count (commandline -opc)) -eq 1' -a on -d 'Ethernet solo LAN, internet por WiFi'
complete -c ethlan -n 'test (count (commandline -opc)) -eq 1' -a cam -d 'Solo LAN + 192.168.10.1/24 para la Hikrobot'
complete -c ethlan -n 'test (count (commandline -opc)) -eq 1' -a off -d 'Ethernet normal, puede dar internet'
complete -c ethlan -n 'test (count (commandline -opc)) -eq 1' -a status -d 'Muestra el modo actual'
