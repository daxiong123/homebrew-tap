cask "cloudstorage" do
  version "0.6.0"
  sha256 "a92953658d6e09f2438294ff405768cb8cd2223296d32022b3aa6a0189dfc656"

  url "https://github.com/daxiong123/object-storage-manager/releases/download/v#{version}/CloudStorage-v#{version}-macos-arm64.zip"
  name "CloudStorage"
  desc "Native object storage manager for Qiniu Kodo, Aliyun OSS and Tencent COS"
  homepage "https://github.com/daxiong123/object-storage-manager"

  deprecate! date: "2026-12-26", because: "was renamed to Stratum; run `brew install --cask daxiong123/tap/stratum`", replacement_cask: "daxiong123/tap/stratum"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CloudStorage.app"

  caveats <<~EOS
    CloudStorage has been renamed to Stratum.
    Please migrate by running:
      brew uninstall --cask cloudstorage
      brew install --cask daxiong123/tap/stratum
  EOS
end
