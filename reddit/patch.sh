#!/bin/bash

APP_NAME="Reddit"
APP_VERSION="2026.40.0"

PATCHES=(
  "Always show Hide" # Adds an option to always show Hide in the menu of feed posts, also when Reddit replaces it with recommendation options. This patch works with Reddit 2026.40.0 and newer.
  "App icon" # Adds an option to select from the Reddit app icons available in the manifest.
  "Change start page" # Adds an option to open a navigation bar tab, shortcut or custom feed when launching Reddit from the app icon.
  "Collapse all comments" # Adds an option to show a button next to the comment count of a post that collapses or expands all comments. This patch works with Reddit 2026.40.0 and newer.
  "Colorize comment indent lines" # Adds an option to give each reply level in a comment thread its own line color.
  "Copy text" # Adds an option to make post and comment text selectable and copyable. This patch works with Reddit 2026.24.0 and newer.
  "Custom Feeds sidebar row" # Adds an option to show Custom Feeds as its own row above Favorites in the sidebar. With Reddit 2026.40.0 and newer, it is a collapsible section with a row for each of your custom feeds.
  "Customize navigation bar" # Adds options to restyle the bottom navigation bar, or the side rail on tablets, as a floating translucent or solid capsule. This patch works with Reddit 2026.24.0 and newer.
  "Customize post layout" # Adds options to show or hide the view count of posts, to move the vote and comment buttons of posts to the right side, to swap the vote and comment buttons, to hide the username, user avatar, subreddit icon and mod badges in the header of posts in the feeds, to hide the whole header of posts that show the author, and to hide the menu button of posts in the feeds. Moving and swapping the buttons works with Reddit 2026.39.0 and newer, and the header options work with Reddit 2026.24.0 and newer. While a header option is on, Reddit 2026.47.0 and newer show the header layout of the home feed in feeds that would use the newer credit bar layout.
  "Default video quality" # Adds options to set the default video quality on Wi-Fi and mobile networks.
  "Disable bottom bar auto-hide" # Adds options to keep the bottom navigation bar visible while scrolling, and to turn this on or off by swiping up or down on the bar.
  "Disable home feed auto-refresh" # Adds an option to stop the home feed from reloading and jumping to the top when you return to the app.
  "Disable modern home" # Adds an option to disable the modern home UI. This patch works with Reddit 2026.24.0 and earlier, and 2026.40.0 and later.
  "Disable Play Store updates"
  "Disable post detail swipe" # Adds an option to stop swiping sideways in a post from opening the next or previous post.
  "Disable refresh on back to exit" # Adds an option to exit the app with back on the home feed without first scrolling to the top and reloading. This patch works with Reddit 2026.24.0 and newer.
  "Disable screenshot popup" # Adds an option to disable the popup that appears when taking a screenshot.
  "Disable trackers" # Disables the AppsFlyer attribution SDK and Firebase Analytics, Crashlytics and Sessions data collection.
  "Downloads" # Adds options to choose the folder and file name of downloaded images and videos, to download videos that Reddit offers no download for, such as the videos of some subreddits and videos in comments, and to download every item of a gallery post. Downloading videos in comments works with Reddit 2026.37.0 and newer, and downloading every item of a gallery works with Reddit 2026.44.0 and newer.
  "Feed media max height" # Adds an option to change the maximum height of images, videos and galleries in the feed.
  "Fix NSFW warnings and unintended reveals" # Makes the NSFW warning and the back gesture return to the previous screen instead of the home screen. This patch works with Reddit 2026.24.0 and newer. With Reddit 2026.40.0 and newer, also prevents brief flashes of NSFW posts and profiles and stops tagged feed images from opening when NSFW viewing is off.
  "Full width feed media" # Adds an option to show images and videos edge to edge in the feed and post details, without side padding and rounded corners.
  "Full-screen reply" # Adds an option to write replies in the older full-screen editor, which shows the comment you are replying to with a button to quote it. This patch works with Reddit 2026.24.0 and newer.
  "Hide ads" # Adds options to hide ads.
  "Hide Answers preview" # Adds an option to hide the Reddit Answers preview at the top of search results.
  "Hide Ask button" # Adds an option to hide Ask button in the search bar.
  "Hide communities shelf" # Adds an option to hide the related or suggested communities shelf in subreddits.
  "Hide community highlights" # Adds an option to hide the Community highlights section at the top of subreddits.
  "Hide community menu badge" # Adds an option to hide the red dot on the community menu button.
  "Hide home tabs" # Adds options to hide the For You, Following and Popular tabs of the home feed. This patch works with Reddit 2026.40.0 and later.
  "Hide interactive posts" # Adds an option to hide game and other interactive app posts from the home feed and other recommended feeds.
  "Hide media viewer components" # Adds options to hide the "See the conversation" button, the title, buttons and video controls of the media viewer, and the status bar with them. Hiding the title, buttons and video controls requires Reddit 2026.38.0 or newer, and hiding the status bar requires Reddit 2026.40.0 or newer.
  "Hide navigation buttons" # Adds an editor to reorder, remove and add back buttons or add shortcut buttons in the navigation bar, and an option to show a Create post button in communities when the Create button is removed.
  "Hide People also search for section" # Adds an option to hide the 'People also search for' section from search results.
  "Hide post buttons" # Adds options to hide the buttons of posts in the feeds, the post detail screen and the media viewer, such as the Join, vote, comment, award, repost and share buttons. Hiding the buttons below posts works with Reddit 2026.24.0 and newer.
  "Hide Reddit search" # Permanently hides the Reddit search in the contextual menu. This patch does not work with root mounting
  "Hide Related Posts section" # Adds an option to hide the 'Related Posts' section below the comments of a post.
  "Hide search bar logo" # Adds an option to hide the Reddit logo in the search bar.
  "Hide sidebar components" # Adds options to hide the sidebar components.
  "Hide Trending shelves" # Adds an option to hide the Trending shelves from feed and search suggestions.
  "Hide Videos for you shelf" # Adds an option to hide the 'Videos for you' shelf in the home feed. This patch works with Reddit 2026.40.0 and newer.
  "High quality avatars" # Adds an option to show user avatars in full resolution instead of the low resolution version.
  "Home feed tabs" # Adds options to show the For You, Following and Popular tabs on the home feed, and to switch them by swiping or only by tapping. This patch works with Reddit 2026.40.0 and newer.
  "Keep media viewer in subreddit" # Adds an option to show only posts from the same subreddit when swiping through the full screen media viewer.
  "Media viewer black background" # Adds an option to use a black background behind images and videos in the media viewer, instead of the theme background color.
  "Media viewer fade" # Adds an option to lower or remove the dark fade behind the caption when viewing images and videos.
  "Open links directly" # Adds an option to skip over redirection URLs in external links.
  "Open links externally" # Adds an option to always open links in your browser instead of with the in-app-browser.
  "Open system share sheet" # Adds an option to always open the system share sheet instead of the in-app share sheet. This patch works with Reddit 2026.24.0 and newer.
  "Post side panel" # Adds options to open posts in a panel next to the feed on wide tablet screens, or in a bottom sheet over the feed on narrower screens.
  "Private browsing mode" # Adds an option to choose whether private browsing uses Anonymous Browsing or Incognito. This patch works with Reddit 2026.40.0 to 2026.47.0.
  "Redgifs audio" # Adds an option to play the original Redgifs video, which has audio, instead of Reddit's silent copy.
  "Remove subreddit dialog" # Adds options to remove the NSFW community warning, mature post and notifications suggestion dialogs by dismissing them automatically.
  "Sanitize sharing links" # Adds options to remove tracking query parameters from shared links and to share them with an embed-friendly domain.
  "Saved tab in Home" # Adds an option to show a tab in the home feed tab bar that opens your saved posts. This patch works with Reddit 2026.40.0 and newer.
  "Search hidden profiles" # Adds an option to make the profile search find the posts of profiles that hide their posts or comments.
  "Settings in sidebar" # Adds an option to show the Morphe settings at the top of the sidebar.
  "Share post content" # Adds an option to share the image, video or text of a post instead of its link when using app shortcuts or "Share via..." in the share sheet.
  "Show flairs in home feed" # Adds an option to show post flair badges in the home feed. This patch works with Reddit 2026.24.0 and newer.
  "Show post text in feed" # Adds an option to show the text of image, gallery and video posts below the media in feeds, like the preview text of text posts. This patch works with Reddit 2026.24.0 and newer.
  "Snap feed scrolling" # Adds an option to make each flick on a feed glide to the next or previous post. This patch works with Reddit 2026.37.0 and newer.
  "Spoof signature" # Spoofs the signature of the app to fix notification issues.
  "Start as guest" # Skips the forced startup login screen using Reddit's native guest browsing mode.
  "Swipe up for comments" # Adds an option to open the comments by swiping up in the media viewer, and to swipe sideways for the next post. This patch works with Reddit 2026.24.0 and newer.
  "Tablet grid feed" # Adds an option to show feeds as a grid with 2 or 3 columns on tablets.
  "Video playback speed" # Adds an option to show Reddit's playback speed controls in the full-screen video player. This patch works with Reddit 2026.40.0 and newer.
  # "AutoModerator comments" # Adds an option to collapse or hide comments from u/AutoModerator, other bot accounts and comments pinned by moderators.
  # "Chat bubbles" # Adds an option to open a chat in a floating bubble from the long-press menu of a chat. This patch works with Reddit 2026.45.0 and newer.
  # "Collapsed page headers" # Adds an option to open communities, custom feeds and profiles with the header collapsed into the top bar. Collapsing community headers works with Reddit 2026.24.0 and newer.
  # "Comment emoji reply" # Adds an option to reply to a comment with an emoji by pressing and holding it. This patch works with Reddit 2026.40.0 and newer.
  # "Content-type filter" # Adds an option to show only video, image, text or link posts in the Home and Popular feeds.
  # "Custom branding name for Reddit" # Changes the Reddit app name to the name specified in patch options.
  # "Custom font" # Adds an option to replace Reddit Sans / Roboto with a custom TTF or OTF font file at runtime.
  # "Disable swipe to delete notifications" # Adds an option to disable swiping to delete notifications, and to delete them from the More menu instead.
  # "Double-tap to upvote" # Adds an option to upvote a post in the feed by double-tapping it. This patch works with Reddit 2026.24.0 and newer.
  # "Enable debugging" # Adds options for exporting Morphe logs and for blocking or forcing Reddit experiments.
  # "Feed auto-scroll" # Adds an option to slowly scroll the feed on screen automatically.
  # "Finer text size" # Adds an option to give the Increase text size slider finer steps, from 85% to 200%.
  # "Flair filters" # Adds an option to hide feed posts with a flair of a community.
  # "Force system font" # Adds an option that renders Reddit with the device system font instead of Reddit Sans / Roboto.
  # "Hide comment flairs and badges" # Adds options to hide user avatars, user flairs and community badges next to the authors of comments.
  # "Hide exit hint" # Adds an option to hide the "swipe again to exit" hint when pressing back on the home feed.
  # "Hide in-app toasts" # Adds an option to hide Reddit's in-app toast messages.
  # "Hide pinned posts" # Adds an option to hide pinned posts in subreddit feeds.
  # "Hide suspension banner" # Adds an option to hide the banner shown while your account is suspended or banned.
  # "Hide viewed posts" # Adds an option to hide posts you have already viewed from the Home, Following and Popular feeds.
  # "High-contrast navigation buttons" # Adds an option to show the unselected buttons of the navigation bar and the top tabs in black or white instead of grey.
  # "Immersive mode" # Adds an option to hide the system status bar throughout Reddit.
  # "Keep feed position" # Adds an option to keep the feed at the same position after closing a post, image or video, instead of moving the opened post to the top of the screen.
  # "Keyword filters" # Adds an option to hide feed posts with a title or text that matches a regular expression.
  # "Navigation icon size" # Adds an option to change the size of the navigation bar button icons.
  # "Navigation label size" # Adds an option to change the text size of the navigation bar button names.
  # "Permanently disable NSFW content" # Adds an option to permanently disable NSFW content and NSFW search results. This patch works with Reddit 2026.40.0 and newer.
  # "Post quick buttons" # Adds options to choose the two buttons on the right of the bar below posts (Repost, Share, Download, Copy link, Copy text, Award, Save, Follow post or Hide), or to hide them. This patch works with Reddit 2026.40.0 and newer.
  # "Recently visited community limit" # Adds an option to set how many communities Reddit keeps in Recently Visited.
  # "Remember collapsed comments" # Adds an option to keep comments you collapsed collapsed when reopening a post.
  # "Rounded post cards" # Adds an option to show feed posts as rounded cards with space between them, optionally stacked as a deck on home feeds. This patch works with Reddit 2026.40.0 and newer.
  # "See-through status bar" # Adds an option to let the home feed scroll up under the status bar, with an optional fade. This patch works with Reddit 2026.40.0 and newer.
  # "Settings assistant" # Adds AI search to the settings search: describe what you want to do, and on-device Gemini Nano or a downloaded AI model finds the settings.
  # "Subreddit filters" # Adds an option to hide feed posts from subreddits with a name that matches a regular expression. Posts are not hidden inside the subreddit itself.
  # "Swipe posts" # Adds an option to swipe posts in the feed left or right to save, hide, mark as viewed or run another action. This patch works with Reddit 2026.40.0 and newer.
  # "Theme" # Adds options to change the background, secondary background and accent colors of the light and dark themes, to use the wallpaper colors, and to color the Reddit logo. This patch works with Reddit 2026.37.0 and newer.
  # "Video picture-in-picture" # Adds options to continue a playing full screen video in a small window or in the background when you leave the app. This patch works with Reddit 2026.40.0 and newer.
  # "Volume key navigation" # Adds an option to use the volume keys to move between posts on feeds and between top-level comments on a post's page. This patch works with Reddit 2026.37.0 and newer.
)

THIS=$(realpath "$(dirname "$0")")
"$THIS/../patch-with-morphe.sh" "$THIS" "$APP_NAME" "$APP_VERSION" "${PATCHES[@]}"
