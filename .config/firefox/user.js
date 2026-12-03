// ============================================================
// Firefox rice — user.js
// Mirrors: niri + noctalia (Eldritch / One Dark Warmer)
// Read on every launch and applied over prefs.js.
// ============================================================

// ---------- userChrome.css / userContent.css ----------
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
user_pref("svg.context-properties.content.enabled", true); // recolor icons via CSS

// ---------- theme / appearance ----------
user_pref("extensions.activeThemeID", "firefox-compact-dark@mozilla.org");
user_pref("browser.tabs.allow_transparent_browser", true);
user_pref("browser.compactmode.show", true);
user_pref("browser.display.background_color", "#0d0c0c");       // kill white flash
user_pref("browser.display.background_color.dark", "#0d0c0c");
user_pref("layout.css.prefers-color-scheme.content-override", 0); // 0 = force dark everywhere

// ---------- fonts (Noto Sans UI / JetBrains Mono) ----------
user_pref("font.name.sans-serif.x-western", "Noto Sans");
user_pref("font.name.monospace.x-western", "JetBrainsMono Nerd Font");

// ---------- tabs ----------
user_pref("browser.tabs.tabMinWidth", 80);
user_pref("browser.tabs.warnOnClose", false);

// ---------- bookmarks toolbar (styled, always on) ----------
user_pref("browser.toolbars.bookmarks.visibility", "always");
user_pref("browser.tabs.loadBookmarksInTabs", true); // open bookmarks in new tab

// ---------- url bar ----------
user_pref("browser.urlbar.trimURLs", true);
user_pref("browser.urlbar.suggest.topsites", false);

// ---------- session ----------
user_pref("browser.startup.page", 3); // restore previous session

// ---------- performance ----------
user_pref("gfx.webrender.all", true);
user_pref("media.hardware-video-decoding.enabled", true);
user_pref("layers.acceleration.force-enabled", true);
user_pref("network.prefetch-next", false);          // don't prefetch links you won't open
user_pref("browser.sessionstore.interval", 30000);  // fewer disk writes
user_pref("browser.tabs.animate", true);
user_pref("toolkit.cosmeticAnimations.enabled", true);

// ---------- privacy / telemetry off (less background chatter) ----------
user_pref("datareporting.policy.dataSubmissionEnabled", false);
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("toolkit.telemetry.enabled", false);
user_pref("toolkit.telemetry.unified", false);
user_pref("toolkit.telemetry.archive.enabled", false);
user_pref("browser.ping-centre.telemetry", false);
user_pref("browser.newtabpage.activity-stream.feeds.telemetry", false);
user_pref("browser.newtabpage.activity-stream.telemetry", false);
user_pref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
user_pref("extensions.pocket.enabled", false);
user_pref("browser.discovery.enabled", false);
