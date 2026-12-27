# Written by the release of killerwhale: scripts/listings.py in its repository.
cask "killerwhale" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "66b373bd8cc911f04c9f7cf6105475204c3f94f63d2824fe685ddfc514de1d30",
         intel: "a435e51fa9538c01a9ec778f18aa33ccd481112e5e5160df4e37d3558bf633db"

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
