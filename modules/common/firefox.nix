{ config, pkgs, ... }:

  let
    lock-false = {
      Value = false;
      Status = "locked";
    };
    lock-true = {
      Value = true;
      Status = "locked";
    };
  in
{
  programs = {
    firefox = {
      #package = pkgs.firefox-esr;
      enable = true;
      languagePacks = [ "ru" "en-US" ];

      /* ---- POLICIES ---- */
      # Check about:policies#documentation for options.
      policies = {
        DNSOverHTTPS = {
          Enabled = false; # im usin pihole
          ProviderURL = "https://dns.quad9.net/dns-query";
          Locked = true;
          Fallback = true;
        };
        DisableTelemetry = true;
        DisableFirefoxStudies = true;
        EnableTrackingProtection = {
          Value= true;
          Locked = true;
          Cryptomining = true;
          Fingerprinting = true;
        };
        DisableFormHistory = true;
        DisablePocket = true;
        DisableFirefoxAccounts = false;
        DisableAccounts = false;
        DisableFirefoxScreenshots = true;
        OverrideFirstRunPage = "";
        OverridePostUpdatePage = "";
        DontCheckDefaultBrowser = true;
        DisplayBookmarksToolbar = "always"; # alternatives: "always" or "newtab"
        DisplayMenuBar = "never"; # alternatives: "always", "never" or "default-on"
        #SearchBar = "separate"; # alternative: "separate"

        /* ---- EXTENSIONS ---- */
        # Check about:support for extension/add-on ID strings.
        # Valid strings for installation_mode are "allowed", "blocked",
        # "force_installed" and "normal_installed".
        ExtensionSettings = {
          #"*".installation_mode = "blocked"; # blocks all addons except the ones specified below
          # Kanagawa theme:
          "{26690e10-862d-456f-8bf2-50117a3cb206}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/kanagawa-theme/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
          # enhanced-h264ify
          "{9a41dee2-b924-4161-a971-7fb35c053a4a}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/enhanced-h264ify/latest.xpi";
            installation_mode = "force_installled";
            default_area = "hidden";
            private_browsing = "true";
          };
          # Search on GGL Lens
          "{56b8308e-566b-4dc0-9957-f6341ceb8552}" = { 
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/search-on-google-lens/latest.xpi";
            installation_mode = "force_installled";
            default_area = "hidden";
          };
          # Disable WebRtc
          "jid1-5Fs7iTLscUaZBgwr@jetpack" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/happy-bonobo-disable-webrtc/latest.xpi";
            installation_mode = "force_installed";
            default_area = "navbar";
            private_browsing = "true";
          };
          # Image Max
          "maxurl@qsniyg" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/image-max-url/latest.xpi";
            installation_mode = "force_installed";
            default_area = "navbar";
            private_browsing = "true";
          };
          # Proxy PAC switcher
          "{ac7e7f4e-789f-4cd8-9778-eee764aba375}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/proxy-pac-switcher/latest.xpi";
            installation_mode = "force_installed";
            default_area = "navbar";
            private_browsing = "true";
          };
          # 7TV
          "moz-addon-prod@7tv.app" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/7tv-extension/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
          # Tampermonkey
          # "firefox@tampermonkey.net" = {
          #   install_url = "https://addons.mozilla.org/firefox/downloads/latest/tampermonkey/latest.xpi";
          #   installation_mode = "force_installed";
          #   default_area = "navbar";
          # };
          # Ruffle
          "{b5501fd1-7084-45c5-9aa6-567c2fcf5dc6}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/ruffle_rs/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
          # ClearUrls: 
          "{74145f27-f039-47ce-a470-a662b129930a}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/clearurls/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
          # Mtab homepage
          "contact@maxhu.dev" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/mtab/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
          # FastForward
          "addon@fastforward.team" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/fastforwardteam/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
          # Privacy Badger:
          "jid1-MnnxcxisBPnSXQ@jetpack" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/privacy-badger17/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
          # Don`t accept webp
          "dont-accept-webp@jeffersonscher.com" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/dont-accept-webp/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
          # Return YT dislike
          "{762f9885-5a13-4abd-9c77-433dcd38b8fd}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/return-youtube-dislikes/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden"; 
          };
          # SponsorBlock
          "sponsorBlocker@ajay.app" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden"; 
          };
          # Stylus
          "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/styl-us/latest.xpi";
            installation_mode = "force_installed";
            default_area = "navbar";
          };
          # Torrent Control
          "{e6e36c9a-8323-446c-b720-a176017e38ff}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/torrent-control/latest.xpi";
            installation_mode = "force_installed";
            default_area = "navbar";
          };
          # User-agen switcher
          "{a6c4a591-f1b2-4f03-b3ff-767e5bedf4e7}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/user-agent-string-switcher/latest.xpi";
            installation_mode = "force_installed";
            default_area = "navbar";
          };
          # YT high def
          "{7b1bf0b6-a1b9-42b0-b75d-252036438bdc}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/youtube-high-definition/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden"; 
          };
          # Load Reddit Images Directly
          "{4c421bb7-c1de-4dc6-80c7-ce8625e34d24}" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/load-reddit-images-directly/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden"; 
          };
          # KeepassXC-Browser
          "keepassxc-browser@keepassxc.org" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/keepassxc-browser/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden"; 
          };
          # Dark Reader
          "addon@darkreader.org" = {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
            installation_mode = "force_installed";
            default_area = "hidden";
          };
       };

        /* ---- SEARCH ENGINES ---- */
        SearchEngines = {
          # Добавляем свои поисковики
          Add = [
            {
              Name = "NixPKGS";
              URLTemplate = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}";
              Method = "GET";
              IconURL = "https://search.nixos.org/favicon.ico";
              Alias = "@nix";
              Description = "Search nixpkgs repo";
            }
            {
              Name = "LibreTranslate";
              URLTemplate = "http://[205:cee4:b872:1881:adc1:b984:8402:a9f4]/libretranslate/?source=auto&target=ru&q={searchTerms}";
              Method = "GET";
              IconURL = "http://[205:cee4:b872:1881:adc1:b984:8402:a9f4]/libretranslate/favicon.ico";
              Alias = "@tr";
              Description = "Selfhosted translator";
            }
            {
              Name = "RuTracker@YGG";
              URLTemplate = "http://rutracker.ygg/forum/tracker.php?nm={searchTerms}";
              Method = "GET";
              IconURL = "http://rutracker.ygg/forum/favicon.ico";
              Alias = "@rut";
              Description = "Search rutracker";
            }
            {
              Name = "RuTor@YGG";
              URLTemplate = "http://rutor.ygg/search/{searchTerms}";
              Method = "GET";
              IconURL = "http://rutor.ygg/favicon.ico";
              Alias = "@rutor";
              Description = "Search rutor";
            }
            {
              Name = "The Pirate Bay";
              URLTemplate = "http://thepiratebay.org/search.php?q={searchTerms}";
              Method = "GET";
              IconURL = "http://thepiratebay.org/favicon.ico";
              Alias = "@tpb";
              Description = "Search pirate bay";
            }
            {
              Name = "SearXNG";
              URLTemplate = "http://[205:cee4:b872:1881:adc1:b984:8402:a9f4]/searxng/search?q={searchTerms}";
              Method = "GET";
              IconURL = "http://[205:cee4:b872:1881:adc1:b984:8402:a9f4]/searxng/favicon.ico";
              Description = "Search searxng";
              SuggestURLTemplate = "http://[205:cee4:b872:1881:adc1:b984:8402:a9f4]/searxng/autocompleter?q={searchTerms}";
            }
            {
              Name = "2ip";
              URLTemplate = "https://2ip.ru/whois/?ip={searchTerms}";
              Method= "GET";
              IconURL = "https://2ip.ru/favicon.ico";
            }
            {
              Name = "UDM 14";
              URLTemplate = "https://google.com/search?q={searchTerms}&udm=14&hl=en";
              Method = "GET";
              IconURL = "https://google.com/favicon.ico";
              Alias = "@ggl";
              SuggestURLTemplate = "https://www.google.com/complete/search?client=firefox&q={searchTerms}";
              Description = "Search anti-slopped google";
            }
            {
              Name = "Яндех";
              URLTemplate = "https://yandex.ru/search/?text={searchTerms}";
              Method = "GET";
              IconURL = "https://yandex.ru/favicon.ico";
              Alias = "@yan";
              SuggestURLTemplate = "https://suggest.yandex.com.tr/suggest-ff.cgi?part={searchTerms}";
              Description = "Search yandex";
            }
          ];
          # Удаляем стандартные (если надо)
          Remove = [ "Google" "Bing" "Amazon.com" "eBay" "Twitter" "Wikipedia (en)" ];
          # Устанавливаем поиск по умолчанию (опционально)
          Default = "SearXNG";
        };


        /* ---- PREFERENCES ---- */
        # Check about:config for options.
        Preferences = { 
          "browser.contentblocking.category" = { Value = "strict"; Status = "locked"; };
          "browser.toolbars.bookmarks.visibility" = { Value = "newtab"; Status = "locked"; };
          "extensions.pocket.enabled" = lock-false;
          "extensions.screenshots.disabled" = lock-true;
          "browser.topsites.contile.enabled" = lock-false;
          "browser.formfill.enable" = lock-false;
          # autosuggestions
          "browser.search.suggest.enabled" = lock-true;
          "browser.search.suggest.enabled.private" = lock-false;
          "browser.urlbar.suggest.searches" = lock-true;
          "browser.urlbar.suggest.bookmark" = lock-true;
          "browser.urlbar.suggest.quicksuggest.sponsored" = lock-false;
          "browser.urlbar.suggest.sports"	= lock-false;
          "browser.urlbar.suggest.topsites"	= lock-false;
          "browser.urlbar.suggest.trending" = lock-false;
          "browser.urlbar.suggest.engines" = lock-true;
          "browser.urlbar.showSearchSuggestionsFirst" = lock-false;
          "browser.newtabpage.activity-stream.feeds.section.topstories" = lock-false;
          "browser.newtabpage.activity-stream.feeds.snippets" = lock-false;
          "browser.newtabpage.activity-stream.section.highlights.includePocket" = lock-false;
          "browser.newtabpage.activity-stream.section.highlights.includeBookmarks" = lock-false;
          "browser.newtabpage.activity-stream.section.highlights.includeDownloads" = lock-false;
          "browser.newtabpage.activity-stream.section.highlights.includeVisited" = lock-false;
          "browser.newtabpage.activity-stream.showSponsored" = lock-false;
          "browser.newtabpage.activity-stream.system.showSponsored" = lock-false;
          "browser.newtabpage.activity-stream.showSponsoredTopSites" = lock-false;
          "browser.tabs.closeWindowWithLastTab" = lock-false;
          "browser.tabs.tabClipWidth" = { Value = 999; Status = "locked"; };
          "browser.translations.enable" = lock-false;
          "widget.use-xdg-desktop-portal.file-picker" = { Value = 1; Status = "locked"; };
          "browser.sessionstore.max_resumed_crashes" = { Value = 0; Status = "locked"; };
          "browser.urlbar.decodeURLsOnCopy" = lock-true;
          "network.http.http3.enabled" = lock-true;
          # YGGdrasil
          "network.http.fast-fallback-to-IPv4" = lock-false;
          "browser.fixup.fallback-to-https" = lock-false;
          "browser.fixup.alternate.enabled" = lock-false;
          "browser.fixup.domainsuffixwhitelist.ygg" = lock-true; 
          "browser.fixup.domainsuffixwhitelist.mesh" = lock-true;
          # I2P
          "browser.fixup.domainsuffixwhitelist.i2p" = lock-true;
          # FUCK AI
          "browser.ml.enable" = lock-false;
          "browser.ml.chat.enabled" = lock-false;
          "browser.ml.chat.sidebar" = lock-false;
          "browser.ml.chat.shortcuts" = lock-false;
          "browser.ml.chat.page" = lock-false;
          "browser.ml.chat.page.footerBadge" = lock-false;
          "browser.ml.chat.page.menuBadge" = lock-false;
          "browser.ml.chat.menu" = lock-false;
          "browser.ml.linkPreview.enabled" = lock-false;
          "extensions.ml.enabled" = lock-false;
          "browser.ml.pageAssist.enabled" = lock-false;
          "browser.tabs.groups.smart.enabled" = lock-false;
          "browser.tabs.groups.smart.userEnable" = lock-false;
          # Custom syncserver
          #"identity.sync.tokenserver.uri" = { Value = "http://192.168.0.25:8000/1.0/sync/1.5"; Status = "locked"; };
          # Fullscreen qol tweaks
          "full-screen-api.warning.delay" = { Value = 1; Status = "locked"; };
          "full-screen-api.transition-duration.enter" = { Value = "0 0"; Status = "locked"; };
          "full-screen-api.transition-duration.leave" = { Value = "0 0"; Status = "locked"; };
          # Hardware decoding/encoding
          "media.hardware-video-encoding.force-enabled" = lock-true;
          "media.hardware-video-decoding.force-enabled" = lock-true;
          # Disable ads in account menu
          "identity.fxaccounts.toolbar.pxiToolbarEnabled" = lock-false;
          # Disable firefox password saving
          "signon.formlessCapture.enabled" = lock-false;
          "signon.privateBrowsingCapture.enabled" = lock-false;
          # Anti fingerprinting
          "webgl.disabled" = lock-true;
          "privacy.resistFingerprinting" = lock-false; # that shit disables dark theme
          # Force dark theme
          # "browser.theme.content-theme" = { Value = "0"; Status = "locked"; }; 
          # "layout.css.prefers-color-scheme.content-override" = { Value = "0"; Status = "locked"; };
        };
      };
    };
  };
}
