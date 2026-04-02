# nix-daemon-container

This project demonstrates how to share the Nix store (i.e. Nix build database) between different containers.

## Usage

Use `rake` to run a demo. This sets up the Nix daemon in a container, and uses the daemon in a separate container.

```sh
rake

...
Store URL: daemon
Version: 2.34.4
Trusted: 1
bash-5.3# 
exit
```

To run only the container containing the daemon, so that you can reuse the daemon in a custom container, run this: 
```sh
rake run
```

Stop the container:
```sh
rake stop
```

For other commands, check the rakefile.
