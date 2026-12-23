cask "agent-guardrails" do
  version "1.1.1"

  on_arm do
    sha256 "16aae761b0eb997b3841f2a99a09a8b3303c4207b3a5ec30bb37e21916170780"
    url "https://github.com/qjx12388/agent-guardrails/releases/download/v#{version}/AgentGuardrails-#{version}-arm64.dmg"
  end

  on_intel do
    sha256 "e3164d3c641e9c6148f357439b808cb84232879122126e73bb9d359ec4c6a65f"
    url "https://github.com/qjx12388/agent-guardrails/releases/download/v#{version}/AgentGuardrails-#{version}-x86_64.dmg"
  end

  name "AgentGuardrails"
  desc "Desktop control center and spend firewall for AI coding agents"
  homepage "https://qjx12388.github.io/agent-guardrails/"

  depends_on macos: ">= :ventura"

  app "AgentGuardrails.app"
  binary "#{appdir}/AgentGuardrails.app/Contents/MacOS/aguard"

  uninstall quit: "dev.agentguardrails.app"

  zap trash: [
    "~/Library/Application Support/dev.agentguardrails.app",
    "~/Library/Preferences/dev.agentguardrails.app.plist",
  ]
end
