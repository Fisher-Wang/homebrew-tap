cask "iso-zoom" do
  version "1.2.4"
  sha256 "4793a3331a327167c7c93d727d10690951e96c36cd8794f1d1799c174e6a7cc3"

  url "https://github.com/Fisher-Wang/homebrew-tap/releases/download/v#{version}/IsoZoom-#{version}-arm64.zip"
  name "IsoZoom"
  desc "Isolated Zoom silent recorder with local Qwen3-ASR transcription & speaker voiceprints"
  homepage "https://github.com/Fisher-Wang/homebrew-tap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on formula: "uv"

  app "IsoZoom.app"
  binary "#{appdir}/IsoZoom.app/Contents/Resources/bin/isozoom"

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
    2. 默认启用本地离线 Qwen3-ASR 语音转写与 3D-Speaker 跨会议实名声纹识别（首次使用时自动配置推理环境，也可运行 `isozoom --setup-local` 预热）。
    3. 如需启用会议中途一键「🎤 临时发言」，可额外安装开源虚拟声卡驱动：
         brew install --cask blackhole-2ch
    4. 启动与转写方式：
         - 在启动台 / 应用程序中打开 IsoZoom.app
         - 终端命令：isozoom "https://us06web.zoom.us/j/..."
         - 离线实名转写：isozoom --transcribe recording.m4a
    5. 新录音和随录音生成的转写稿、字幕保存在 ~/IsoZoom/recordings/，旧录音保留在原目录。
  EOS
end
