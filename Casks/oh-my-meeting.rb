cask "oh-my-meeting" do
  version "2.0.1"
  sha256 "2eab531edb7870c8bdbb81c2e6f5acf4553f816deb155856f431fcd3be72850b"

  url "https://github.com/Fisher-Wang/homebrew-tap/releases/download/v#{version}/oh-my-meeting-#{version}-arm64.zip"
  name "Oh My Meeting"
  desc "Bot-free macOS meeting workbench with silent recording, local Qwen3-ASR & speaker voiceprints"
  homepage "https://github.com/Fisher-Wang/homebrew-tap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma
  depends_on formula: "uv"

  app "OhMyMeeting.app"
  binary "#{appdir}/OhMyMeeting.app/Contents/Resources/bin/omm"
  binary "#{appdir}/OhMyMeeting.app/Contents/Resources/bin/isozoom"

  if respond_to?(:postflight_steps)
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OhMyMeeting.app"]
    end
  else
    postflight do
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{appdir}/OhMyMeeting.app"]
    end
  end

  uninstall quit: "com.ohmymeeting.app"

  zap trash: [
    "~/Library/Application Support/OhMyMeeting",
    "~/Library/Preferences/com.ohmymeeting.app.plist",
  ]

  caveats <<~EOS
    1. 首次检测到会议声音时，请在系统弹窗中允许 Oh My Meeting 的「仅系统音频录制」(System Audio Recording Only) 权限。
    2. 默认启用本地离线 Qwen3-ASR 语音转写与 3D-Speaker 跨会议实名声纹识别（首次使用时自动配置推理环境，也可运行 `omm --setup-local` 预热）。
    3. 如需启用会议中途一键「🎤 临时发言」，可额外安装开源虚拟声卡驱动：
         brew install --cask blackhole-2ch
    4. 启动与转写方式：
         - 在启动台 / 应用程序中打开 OhMyMeeting.app
         - 终端命令：omm "https://us06web.zoom.us/j/..."
         - 离线实名转写：omm --transcribe recording.m4a
    5. 录音、实时转写稿与字幕保存在 ~/OhMyMeeting/recordings/，声纹库保存在 ~/OhMyMeeting/voiceprints/。
  EOS
end
