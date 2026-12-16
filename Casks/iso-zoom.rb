cask "iso-zoom" do
  version "1.0.0"
  sha256 "815805a295e2339e7c56f9057de6f2de3b546c130dcb88e3305a03e7c1957428"

  url "https://github.com/Fisher-Wang/iso_zoom/releases/download/v#{version}/IsoZoom-#{version}-arm64.zip"
  name "IsoZoom"
  desc "Isolated Zoom Web Client silent background recorder with 1-click speaking"
  homepage "https://github.com/Fisher-Wang/iso_zoom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "IsoZoom.app"
  binary "#{appdir}/IsoZoom.app/Contents/Resources/bin/iso_zoom"
  binary "#{appdir}/IsoZoom.app/Contents/Resources/bin/iso_zoom", target: "isozoom"

  if respond_to?(:postflight_steps)
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/IsoZoom.app"]
    end
  else
    postflight do
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{appdir}/IsoZoom.app"]
    end
  end

  uninstall quit: "com.isozoom.app"

  zap trash: [
    "~/Library/Application Support/IsoZoom",
    "~/Library/Preferences/com.isozoom.app.plist",
  ]

  caveats <<~EOS
    1. 首次检测到会议声音时，请在系统弹窗中允许 IsoZoom 的「仅系统音频录制」(System Audio Recording Only) 权限。
    2. 如需启用会议中途一键「🎤 临时发言」，可额外安装开源虚拟声卡驱动：
         brew install --cask blackhole-2ch
    3. 启动方式：
         - 在启动台 / 应用程序中打开 IsoZoom.app
         - 或终端直接运行：iso_zoom "https://us06web.zoom.us/j/..."（也可用别名 isozoom）
  EOS
end
