# pmarkowsky/tap

Homebrew formulae for my projects.

## safecurl

[safecurl](https://github.com/pmarkowsky/safecurl) is a curl-like HTTP client
for macOS that checks each URL with Safari's Safe Browsing service before it
fetches it.

```bash
brew install pmarkowsky/tap/safecurl
```

Or tap once and install by name:

```bash
brew tap pmarkowsky/tap
brew install safecurl
```

In a `Brewfile`:

```ruby
tap "pmarkowsky/tap"
brew "safecurl"
```

Homebrew may ask you to trust the tap before it installs from it. Follow the
command it prints.
