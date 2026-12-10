# pmarkowsky/safecurl

Homebrew tap for [safecurl](https://github.com/pmarkowsky/safecurl), a
curl-like HTTP client for macOS that checks each URL with Safari's Safe
Browsing service before it fetches it.

```bash
brew tap pmarkowsky/safecurl
brew install safecurl
```

Or in one step:

```bash
brew install pmarkowsky/safecurl/safecurl
```

In a `Brewfile`:

```ruby
tap "pmarkowsky/safecurl"
brew "safecurl"
```

Homebrew may ask you to trust the tap before it installs from it. Follow the
command it prints.
