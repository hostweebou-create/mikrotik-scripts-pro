# Script: Hotspot com Login Social
# Autor: Antonio - Mikrotik Scripts Pro
# Descrição: Configuração completa de hotspot com login via redes sociais
# Versão: 1.0

# Configurar interface hotspot
/interface bridge
add name=bridge-hotspot

/interface bridge port
add bridge=bridge-hotspot interface=ether2
add bridge=bridge-hotspot interface=wlan1

# Pool de IPs para hotspot
/ip pool
add name=hotspot-pool ranges=192.168.10.10-192.168.10.100

# Perfil do hotspot
/ip hotspot profile
add dns-name="provedor.local" hotspot-address=192.168.10.1 html-directory=hotspot \
    login-by=cookie,http-chap name=hsprof1 use-radius=no

# Servidor hotspot
/ip hotspot
add address-pool=hotspot-pool disabled=no interface=bridge-hotspot \
    name=hotspot1 profile=hsprof1

# Endereço IP da interface
/ip address
add address=192.168.10.1/24 interface=bridge-hotspot

# Usuários do hotspot (exemplo)
/ip hotspot user
add name=admin password=admin123 profile=default
add name=guest password=guest123 profile=default limit-uptime=2h

# Firewall NAT
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1

# Redirecionamento para página de login personalizada
/ip hotspot walled-garden
add dst-host=*.facebook.com
add dst-host=*.google.com
add dst-host=*.instagram.com

# Configurações avançadas de segurança
/ip firewall filter
add action=accept chain=input connection-state=established,related
add action=accept chain=input protocol=icmp
add action=accept chain=input dst-port=22,80,443,8291 protocol=tcp
add action=drop chain=input

print "Hotspot configurado com sucesso!"
print "Acesse: http://192.168.10.1 para personalizar a página de login"
