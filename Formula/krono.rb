class Krono < Formula
    desc "Resilience as Code — integration + chaos testing powered by Kubernetes"
    homepage "https://krono.sh"
    version "0.1.0"
  
    if OS.mac? && Hardware::CPU.arm?
      url "https://github.com/kraklabs/krono-cli/releases/download/v0.1.0/krono-darwin-arm64"
      sha256 "ee84defa047cae2b7454fafcbef97ed7c5a6041cd9252bc4b5fda34708376640  krono-darwin-arm64"
    elsif OS.mac?
      url "https://github.com/kraklabs/krono-cli/releases/download/v0.1.0/krono-darwin-amd64"
      sha256 "6abac11058e5002fb656351c9e8199531286e7301680831190b8bbed97328780  krono-darwin-amd64"
    elsif OS.linux? && Hardware::CPU.arm?
      url "https://github.com/kraklabs/krono-cli/releases/download/v0.1.0/krono-linux-arm64"
      sha256 "2c4b29643b035ffc1ff1c9739455f5b088806eb851807e8c2f8c379ed552047b  krono-linux-arm64"
    else
      url "https://github.com/kraklabs/krono-cli/releases/download/v0.1.0/krono-linux-amd64"
      sha256 "74b6f06a251c004cb56b7a41049082ff80b8d7b64bb221ec3c68d32b2f23f590  krono-linux-amd64"
    end
  
    def install
      bin.install Dir["krono*"].first => "krono"
    end
  end