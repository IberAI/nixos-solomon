# Networking Tools on the Native Host

The active system configuration is in `modules/networking.nix`,
`modules/networking/i2p.nix`, and `modules/services.nix`. User tools are in
`home/dev/cli.nix`; SSH settings are in `home/dev/ssh.nix`. Rebuild the host after
changing a NixOS module. Connection profiles and private credentials stay on
the machine, outside the repository.

## NetworkManager and Wi-Fi

NetworkManager manages ordinary Ethernet, Wi-Fi, and VPN connections. The Sway
session includes `nm-applet`; `nmcli` is useful from a terminal:

```sh
nmcli general status
nmcli device status
nmcli device wifi list
nmcli --ask device wifi connect 'Your SSID'
nmcli connection show --active
```

`--ask` prompts for the Wi-Fi password instead of putting it in shell history.
To reconnect to a saved profile, run `nmcli connection up 'profile name'`.
NetworkManager keeps system connection profiles in
`/etc/NetworkManager/system-connections/`; include them in a machine migration.
Use `journalctl -u NetworkManager -b` if a connection fails.

The configuration also installs the NetworkManager OpenConnect plugin and the
`openconnect` CLI. For a VPN managed by NetworkManager, create and activate its
profile in the NetworkManager UI, or inspect it with `nmcli connection show`.
The CLI is available for VPNs that require a manual OpenConnect invocation;
consult your VPN provider for its gateway and authentication method. Keep VPN
passwords and tokens out of the Nix files.

## Tor and I2P

The system Tor client provides a local SOCKS proxy at `127.0.0.1:9050`. The
`torsocks` command can run a supported TCP program through it, for example
`torsocks curl https://example.org/`. The `simplex-tor` wrapper uses the same
proxy and reads its private SMP settings from
`~/.config/simplex/smp.env`. Check the service with:

```sh
systemctl status tor
journalctl -u tor -b
```

The I2P client runs separately through `i2pd`. Its local HTTP proxy is
`127.0.0.1:4444`, SOCKS proxy is `127.0.0.1:4447`, and router console is
`http://127.0.0.1:7070`. Configure a separate browser profile for I2P rather
than changing the system proxy. See [I2P With i2pd](networking-i2pd.md) for
all endpoints, checks, and routing policy. Tor and I2P proxies are different;
choose the one required by the destination.

## SSH and packet capture

Home Manager supplies host entries for GitHub, Codeberg, and the local Forgejo
host. The private include file is `~/.ssh/config.local`. Inspect the effective
settings for a host with `ssh -G github.com`, then test Git access with
`ssh -T git@github.com` when your key is installed. Keep private keys in
`~/.ssh/`, not in the flake.

The NixOS Wireshark module supplies the capture wrapper and `wireshark` group.
After a rebuild and a new login, `dumpcap -D` lists capture interfaces and
`wireshark` opens the GUI. Captures may contain private traffic; save them
outside the repository.

## Firewall and basic checks

The firewall is enabled. This host opens TCP/UDP 22000 and UDP 21027 for
Syncthing; the Tor and I2P proxies bind locally. To inspect listening sockets
and routes:

```sh
ss -ltnu
ip route
nmcli connection show --active
```

See the [NetworkManager `nmcli` manual](https://networkmanager.dev/docs/api/latest/nmcli),
[OpenConnect manual](https://casper.infradead.org/openconnect/manual.html), and
[Tor client documentation](https://support.torproject.org/little-t-tor/).
