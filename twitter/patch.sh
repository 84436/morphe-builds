#!/bin/bash

APP_NAME="Twitter"
APP_VERSION="12.53.0-prod.01"

PATCHES=(
  "Disable Play Store updates" # Prevents the patched app from being listed in Play Store updates by setting the version code to the maximum allowed. This also allows downgrading an existing app install to an older app version.

  ### New Twitter
  "NewX: Custom sharing domain" # Allows for using domains like fxtwitter when sharing tweets/posts.
  "NewX: Customize drawer items" # Lets you hide selected items from the NewX navigation drawer, and optionally add Messages and Grok shortcuts.
  "NewX: Customize inline actions" # Lets you hide selected actions from NewX post action bars.
  "NewX: Customize media menu items" # Lets you hide selected items from the NewX photo and video long-press menu.
  "NewX: Customize navigation bar" # Reorder, hide, and replace NewX bottom navigation bar items.
  "NewX: Customize post menu items" # Lets you hide selected items from the NewX post menu.
  "NewX: Customize profile tabs" # Reorder and hide the tabs shown on profile screens.
  "NewX: Customize timeline tabs" # Lets you hide the For You or Following tab from the NewX home timeline.
  "NewX: Disable automatic timeline refresh" # Prevents automatic timeline jumps on startup and foregrounding.
  "NewX: Disable blur effects" # Disables Haze blur in NewX Compose UI while preserving configured fallback tint and scrim effects.
  "NewX: Disable video player scrolling" # Disables vertical swipes in the NewX video player while keeping playback controls and other gestures available.
  "NewX: Enable quality-of-life feature flags" # Enables profile Photos and Videos tabs and sharing post screenshots.
  "NewX: Hide AI-generated posts" # Hides selected AI-generated posts from NewX timelines.
  "NewX: Hide compose button" # Hides the floating compose button on NewX timelines.
  "NewX: Hide Discover more" # Removes the Discover more module from post-detail timelines.
  "NewX: Hide new posts pill" # Hides the new posts pill in NewX timelines.
  "NewX: Hide post author actions" # Hides the Follow and Message buttons for post authors on post details.
  "NewX: Hide post dividers" # Removes post and reply dividers shown in NewX timelines.
  "NewX: Hide post reply bar" # Hides the persistent post-detail reply bar while keeping the compose button available.
  "NewX: Hide posts by verified account type" # Hides posts and replies authored by selected timeline-reported verification types.
  "NewX: Hide premium upsell" # Hides the premium upsell chip from the NewX home top bar.
  "NewX: Hide Spaces bar" # Hides the Spaces bar above NewX timelines.
  "NewX: Hide timeline tabs bar" # Removes the For You and Following tabs bar from NewX home timelines, with an option to hide the add-tab (+) button.
  "NewX: Hide Videos for you" # Removes the Videos for you carousel from NewX timelines.
  "NewX: Hide who to follow" # Hides recommended-user sections ("Who to follow") from NewX timelines and profile pages.
  "NewX: Open canonical URLs" # Opens the expanded (canonical) URL directly when clicking links instead of the shortened t.co link.
  "NewX: Permanent share links" # Uses stable account and post IDs in shared links when enabled.
  "NewX: Remove ads" # Filters promoted posts and modules from NewX timelines.
  "NewX: Remove share tracking parameters" # Adds a Links setting to remove the a= and s= attribution parameters from shared X URLs.
  "NewX: Restore timeline position" # Persists supported timeline positions, then restores them after the app process restarts.
  "NewX: Restore Twitter branding" # Bring back old Twitter icons and name
  "NewX: Set default profile post sorting" # Lets you choose whether profile posts open sorted by the most recent or popular posts.
  "NewX: Set default reply sorting" # Lets you choose the default reply sorting order for NewX post detail.
  "NewX: Show poll results" # Adds an option to show NewX poll results without voting.
  "NewX: Show sensitive media" # Shows sensitive and age-restricted media without confirmation in NewX.
  "NewX: Translator" # Adds a Translate post-menu option and optional inline translation with free or custom translators (Google, FxTwitter, OpenAI-compatible, DeepL, LibreTranslate).
  "NewX: Unlock color customization" # Unlocks the built-in app color selector for non-Premium users.
  "NewX: Unlock downloads" # Unlocks media downloads and offline video saving in NewX.
  "NewX: Hide profile Grok button" # Hides the Grok button from NewX profile headers.
  "NewX: Native text selection menu" # Restores Android's native floating text selection menu with Share and standard PROCESS_TEXT actions.
  # "NewX: Browse tweet object" # Adds a debug option to browse the tweet object in NewX post menus.
  # "NewX: Client-side bookmark folders" # Organize posts into local bookmark folders by long-pressing the bookmark icon, without X Premium.
  # "NewX: Clone" # Changes the package name and the app name. This allows you to install the patched X alongside the original X or other patched X.
  # "NewX: Crash logs" # Saves crash logs and shows a notification with share and copy actions.
  # "NewX: Custom font" # Customise font style
  # "NewX: Feature switch overrides" # Adds searchable, typed NewX feature switch overrides.
  # "NewX: Filter For You by topic" # Restricts the NewX For You timeline to selected topics.
  # "NewX: Filter posts by keyword" # Filters NewX posts using user-defined words and phrases.
  # "NewX: Gallery profile Photos tab" # Replaces the profile Photos timeline with a three-column media gallery.
  # "NewX: Inline download button" # Adds a Download button below NewX posts and saves media to a folder you choose, with a customizable filename template.
  # "NewX: Redirect downloads to chosen folder" # Saves media downloaded with NewX's own download buttons, including the gallery viewer's Save button, into the folders chosen for the download feature, using the configured filename template.
  # "NewX: Restore pinned home tab" # Reopens the pinned list, topic or community tab you last viewed when the app starts.
  # "NewX: Server error logging" # Captures parsed NewX server errors in memory and exports them on demand.
  # "NewX: Set default media tab" # Lets you choose the default sub-tab (Photos or Videos) for the NewX profile media tab.
  # "NewX: Theme" # Chooses between the original NewX colors and the Material You, high-contrast, and Dim themes.

  ### Old Twitter
  # "Add ability to copy media link"
  # "Block redirecting to X Lite" # Blocks redirecting to the new X Android UI on launch
  # "Block update screen" # Blocks the 'This app is out of date' update screen from being shown on launch
  # "Bring back twitter" # Bring back old twitter logo and name
  # "Clear tracking params" # Removes tracking parameters when sharing links
  # "Control video auto scroll" # Control video auto scroll in immersive view
  # "Custom download folder" # Change the download directory for video downloads
  # "Custom share menu" # Overrides existing share menu and adds a new one
  # "Custom sharing domain" # Allows for using domains like fxtwitter when sharing tweets/posts.
  # "Customize default reply sorting"
  # "Customize explore tabs"
  # "Customize Inline action Bar items"
  # "Customize Navigation Bar items"
  # "Customize notification tabs"
  # "Customize profile tabs"
  # "Customize search suggestions"
  # "Customize search tab items"
  # "Customize side bar items"
  # "Customize timeline top bar"
  # "Delete from database" # Delete entries from database(cache)
  # "Disable auto timeline scroll on launch"
  # "Disable chirp font"
  # "Download patch" # Unlocks the ability to download videos and gifs from Twitter
  # "Enable force HD videos" # Videos will be played in highest quality always
  # "Enable Undo Posts" # Enables ability to undo posts before posting
  # "Fix 20 photos support" # Fix the issue where photos turn black in gallery for posts containing more than 4 images. This patch does not increase the limit for posting.
  # "Handle custom twitter links" # Adds support for opening custom twitter links such as vxtwitter, fxtwitter, and fixupx within the app. These will have to be manually enabled under the "Open by default" section in the app info!
  # "Hide badges from navigation bar icons" # Hides notification nudges & counts from navigation bar icons
  # "Hide Banner" # Hide new post banner
  # "Hide bookmark icon in timeline"
  # "Hide community badges"
  # "Hide Community Notes"
  # "Hide FAB Menu Buttons"
  # "Hide FAB" # Adds an option to hide Floating action button
  # "Hide followed by context" # Hides followed by context under profile
  # "Hide hidden replies"
  # "Hide immersive player" # Removes swipe up for more videos in video player
  # "Hide Live Threads"
  # "Hide nudge button" # Hides follow/subscribe/follow back buttons on posts
  # "Hide post metrics" # Hides like, reposts etc counts.
  # "Hide promote button" # Hides promote button under self posts
  # "Hide recommendation items" # Adds options to hide recommendation items such as "Who to follow" and "Today's news" in timeline, search, and replies.
  # "Hide Recommended Users" # Hide recommended users that pops up when you follow someone
  # "Import/Export login token" # Adds an feature to export and import the token of accounts. This is useful when logging in on your second device or when re-installing piko.
  # "Legacy share links" # Brings back username on post share links. Works post 11.4x.xx
  # "More information on profile" # Adds more details on the profile page
  # "Native downloader" # Requires X 11.0.0-release.0 or higher.
  # "Native translator" # Requires X 11.0.0-release.0 or higher.
  # "No shortened URL" # Get rid of t.co short urls.
  # "Pause search suggestions" # Search suggestions will not be saved locally
  # "Remove Ads" # Removed promoted posts, trends and google ads
  # "Remove premium upsell" # Removes premium upsells
  # "Remove search suggestions" # Hide/Remove search suggestion in explore section
  # "Remove view count" # Removes the view count from the bottom of tweets
  # "Restore legacy follower lists" # Restores the legacy follower and following list screen.
  # "Round off numbers" # Enable or disable rounding off numbers
  # "Selectable Text" # Makes bio and username selectable
  # "Show poll results" # Adds an option to show poll results without voting
  # "Show post source label" # Source label will be shown only on public posts
  # "Show sensitive media"
  # "Spoof client version" # Reports a newer app version to XChat's servers, which refuse old versions with "Update Required" (ClientRequiresUpdate). The rest of the app keeps reporting its real version.

  ### Old Twitter (disabled)
  # "Change app icon"
  # "Custom emoji font" # Customise emoji font style
  # "Custom font" # Customise font style
  # "Customise post font size"
  # "Dynamic color" # Replaces the default Twitter Blue with the user's Material You palette.
  # "Enable debug menu for posts"
  # "Enable PiP mode automatically" # Enables PiP mode when you close the app
  # "Export all activities" # Makes all app activities exportable.
  # "Force enable translate" # Get translate option for all posts
  # "Hook feature flag"
  # "Log server response" # Log json responses received from server
  # "Native reader mode" # Requires X 11.0.0-release.0 or higher.
  # "Share Tweet as Image" # Share tweets as rendered image. Requires X 11.0.0-release.0 or higher.
  # "Show changelogs" # Shows changelogs when new a patch is installed.
  # "Support external downloader"
)

THIS=$(realpath "$(dirname "$0")")
"$THIS/../patch-with-piko.sh" "$THIS" "$APP_NAME" "$APP_VERSION" "${PATCHES[@]}"
