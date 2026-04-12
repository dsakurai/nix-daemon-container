require 'json'
require 'json5'
require 'fileutils'

namespace :"nix-daemon" do

    desc "Run the nix daemon in a container."
    task :devconainer_json do |t|
        default = ".devcontainer/devcontainer.json"
        $stdout.print("Which .devcontainer.json file to copy from? (default: #{default}): ")
        devcontainer_path = $stdin.gets.chomp
        devcontainer_path = ".devcontainer/devcontainer.json" if devcontainer_path.empty?

        devcontainer_json = JSON5.parse(File.read(devcontainer_path))
        
        devcontainer_json["mounts"] ||= []
        devcontainer_json["mounts"] |= [
            "source=nix-root,target=/nix,type=volume",
            "source=nix-daemon-socket,target=/nix/var/nix/daemon-socket,type=volume"
        ]

        devcontainer_json["remoteEnv"] ||= {}
        devcontainer_json["remoteEnv"]["NIX_REMOTE"] = "daemon"
        
        nix_daemon_dir = File.join(File.dirname(devcontainer_path), "nix-daemon")
        FileUtils.mkdir_p(nix_daemon_dir)

        output_path = File.join(nix_daemon_dir, "devcontainer.json")
        File.write(output_path, JSON.pretty_generate(devcontainer_json))
        $stdout.puts "Wrote #{output_path}"
    end

end