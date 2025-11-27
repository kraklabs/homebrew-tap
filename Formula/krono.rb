class Krono < Formula
    desc "Resilience as Code — integration + chaos testing powered by Kubernetes"
    homepage "https://krono.sh"
    version "0.1.0"
  
    if OS.mac? && Hardware::CPU.arm?
      url "https://downloads.krono.sh/krono-darwin-arm64"
      sha256 "<SHA256_DARWIN_ARM64>"
    elsif OS.mac?
      url "https://downloads.krono.sh/krono-darwin-amd64"
      sha256 "<SHA256_DARWIN_AMD64>"
    elsif OS.linux? && Hardware::CPU.arm?
      url "https://downloads.krono.sh/krono-linux-arm64"
      sha256 "<SHA256_LINUX_ARM64>"
    else
      url "https://downloads.krono.sh/krono-linux-amd64"
      sha256 "<SHA256_LINUX_AMD64>"
    end
  
    def install
      bin.install Dir["krono*"].first => "krono"
    end
  end