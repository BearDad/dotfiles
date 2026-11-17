function ethlan --description 'Ethernet solo LAN (sin gateway/DNS) on/off/cam'
    set -l conf /etc/systemd/network/20-ethernet.network.d/50-lan-only.conf
    # IP fija del portátil en la red de la cámara Hikrobot (GigE, sin DHCP).
    # Va en el drop-in y no con `ip addr add`, porque `networkctl reconfigure` borra las IP puestas a mano.
    set -l cam_addr 192.168.10.1/24
    set -l lan_only '[DHCPv4]' 'UseGateway=no' 'UseRoutes=no' 'UseDNS=no' '' '[IPv6AcceptRA]' 'UseGateway=no' 'UseDNS=no'

    switch "$argv[1]"
        case on
            printf '%s\n' $lan_only | sudo tee $conf >/dev/null
            or return 1
        case cam
            printf '%s\n' $lan_only '' '[Network]' "Address=$cam_addr" | sudo tee $conf >/dev/null
            or return 1
        case off
            sudo rm -f $conf
            or return 1
        case '' status
            if test -f $conf; and grep -q '^Address=' $conf
                echo "ethlan: cam (solo LAN + "(string replace -r '^Address=' '' (grep '^Address=' $conf))" para la cámara)"
            else if test -f $conf
                echo "ethlan: on (ethernet solo LAN, internet por WiFi)"
            else
                echo "ethlan: off (ethernet normal, puede dar internet)"
            end
            return 0
        case '*'
            echo "usage: ethlan [on|cam|off|status]"
            return 1
    end

    sudo networkctl reload
    and sudo networkctl reconfigure enp2s0 2>/dev/null
    ethlan status
end
