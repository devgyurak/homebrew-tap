# Written by the release of killerwhale: scripts/listings.py in its repository.
cask "killerwhale" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "85f6875c6210217727ce030c3184102cabe3cb5530c28b49d2cba16a3d7abc6c",
         intel: "5ae33393ea497e294843640b9cdbe13ca8281976489354bdfc171f4993c74acc"

  url "https://github.com/devgyurak/killerwhale/releases/download/v#{version}/killerwhale-#{version}-macos-#{arch}.dmg"
  name "killerwhale"
  desc "Work with coding agents in worktrees and terminals"
  homepage "https://killerwhale.devgyurak.com/"

  depends_on macos: :sequoia

  app "killerwhale.app"
  binary "#{appdir}/killerwhale.app/Contents/MacOS/kw"

  # Not all of the folder: the worktrees in it have work that may be nowhere else.
  zap trash: [
    "~/.killerwhale/avatars",
    "~/.killerwhale/backup.git",
    "~/.killerwhale/backups",
    "~/.killerwhale/bench",
    "~/.killerwhale/checkpoints",
    "~/.killerwhale/computer",
    "~/.killerwhale/daemon.log",
    "~/.killerwhale/extensions",
    "~/.killerwhale/screens",
    "~/.killerwhale/settings.toml",
    "~/.killerwhale/state.db*",
  ]

  caveats <<~EOS
    Terminals and agents go on after an update, and after killerwhale is removed.
    To end them, run `kw daemon stop --force` before that.
    Your worktrees are in ~/.killerwhale/worktrees and stay there in any case.
  EOS
end
