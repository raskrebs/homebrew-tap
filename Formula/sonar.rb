class Sonar < Formula
  desc "CLI tool for monitoring ports and processes"
  homepage "https://github.com/RasKrebs/sonar"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RasKrebs/sonar/releases/download/v0.10.1/sonar_darwin_arm64.tar.gz"
      sha256 "07bfeb7e273a7cc598d1c102508cf6afadcfc5a101085b0cd39d146ff1d4bff9"
    end
    on_intel do
      url "https://github.com/RasKrebs/sonar/releases/download/v0.10.1/sonar_darwin_amd64.tar.gz"
      sha256 "4ecf345396c84a80919b09fba1c91ef89c44298e1e3d193a0ad57706ab7a7c08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RasKrebs/sonar/releases/download/v0.10.1/sonar_linux_arm64.tar.gz"
      sha256 "54f5133d3e86938418aa63a0224103037aac6f286a1dcbaf0af1a3560c00b660"
    end
    on_intel do
      url "https://github.com/RasKrebs/sonar/releases/download/v0.10.1/sonar_linux_amd64.tar.gz"
      sha256 "d993e079bda3863d60f6ffc0c8fe7c3c5a6d70188e4fe8f30ae1971a80e13d28"
    end
  end

  def install
    bin.install "sonar"
    bin.install "sonar-tray" if OS.mac? && File.exist?("sonar-tray")

    generate_completions_from_executable(bin/"sonar", "completion")
  end

  test do
    assert_match "sonar", shell_output("#{bin}/sonar --help")
  end
end
