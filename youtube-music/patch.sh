#!/bin/bash

APP_NAME="YouTube Music"
APP_VERSION="9.35.54"

PATCHES=(
  "App refresh rate" # Adds an option to change the app refresh rate.
  "Casting" # Adds an option to cast without ads to Cast devices, and to stream the audio to Sonos and other UPnP speakers on the same Wi-Fi network, from the Cast button.
  "Change miniplayer color" # Adds options to change the miniplayer background color to match the fullscreen player or to a custom color.
  "Change start page" # Adds an option to set which page the app opens in instead of the homepage.
  "Crossfade" # Adds a true dual-player crossfade between consecutive tracks.
  "Disable audio ducking" # Adds an option to keep the volume unchanged when another app plays a short sound, such as a notification.
  "Disable auto captions" # Adds an option to disable captions from being automatically enabled.
  "Disable dislike redirection" # Adds an option to prevent skipping to the next track when the dislike button is pressed.
  "Disable swipe to change track" # Adds options to disable changing the track by swiping left or right on the player or the miniplayer.
  "Enable audio/video switch" # Adds an option to switch between the song and the music video of a track without YouTube Music Premium, and for tracks the app has no other version for.
  "Enable exclusive audio playback" # Enables the option to play audio without video.
  "Enable forced miniplayer" # Adds an option to enable forced miniplayer when switching between music videos, podcasts, or songs.
  "Force original audio" # Adds an option to always use the original audio track.
  "Gradient effects" # Adds options to disable gradient background effects in the player, Home tab, and playlist or album headers.
  "Hide ads" # Adds options to hide fullscreen ads, Premium promotions and video ads.
  "Hide flyout menu components" # Adds options to hide individual items from the player and queue flyout menus.
  "Hide layout components" # Adds options to hide general layout components.
  "Hide music action buttons" # Adds options to hide action buttons under the player.
  "Media notification controls" # Adds options to disable the seekbar and previous/next buttons in the media notification and headphone controls.
  "MicroG support" # Allows the app to work without root by using a different package name when patched using a GmsCore instead of Google Play Services.
  "Miniplayer previous and next buttons" # Adds options to show previous and next track buttons in the miniplayer.
  "Navigation bar" # Adds options to hide and change the bottom navigation bar (such as the Upgrade button) and the upper navigation toolbar.
  "Open system share sheet" # Adds an option to always open the system share sheet instead of the in-app share sheet.
  "Pause when muted" # Adds an option to pause playback when the system volume is muted, and to resume it when the volume is raised.
  "Play album songs" # Adds an option to play the songs of albums instead of their music videos.
  "Playback speed" # Adds options to change the playback speed and pitch of tracks.
  "Playlist track tap action" # Adds an option to play only the tapped track of a playlist or album, or to add it to the queue, instead of replacing the queue with the whole playlist.
  "Remember repeat state" # Adds an option to remember the repeat state when playing a new track or playlist.
  "Remember shuffle state" # Adds an option to remember the shuffle state when playing a new track or playlist.
  "Remember video quality" # Adds options to set default video qualities and remember the last selected video quality.
  "Remove background playback restrictions" # Removes restrictions on background playback, including playing kids videos in the background.
  "Remove viewer discretion dialog" # Adds an option to remove the dialog that appears when opening a video that has been age-restricted by accepting it automatically. This does not bypass the age restriction.
  "Sanitize sharing links" # Removes the tracking query parameters from shared links.
  "Skip silence" # Adds an option to automatically skip silent pauses in audio playback.
  "Smart loudness control" # Adds an option to change the loudness target of loudness normalization from the player menu, to raise the volume of quiet tracks, and to change the sound with an equalizer, effects and 8D audio.
  "SoundProof" # Adds an option to skip tracks of artists reported as AI in the SoundProof community database.
  "SponsorBlock" # Adds options to enable and configure SponsorBlock, which can skip non-music segments.
  "Spoof video streams" # Adds options to spoof the client video streams to fix playback.
  "Theme" # Adds options for theming, and settings to change the app foreground and background colors.
  "Third-party lyrics" # Adds synced lyrics from 20+ providers with word-sync karaoke, translation, romanization, ruby, fullscreen, sharing and offline dictionaries.
  # "A-B loop" # Adds an option to loop part of a song by long-pressing the seekbar to set the loop start and end.
  # "Android Auto third-party apps" # Allows third-party Android Auto apps, such as DriveDeck, Gearslip, AARE and Flywheel, to browse Home and Library. Any installed app can then browse YouTube Music.
  # "Android Auto" # Bypasses certificate checks and restores YouTube Music Home recommendations, Library collections, and podcasts in Android Auto.
  # "Animated artwork" # Adds options to show the animated artwork of Spotify (Canvas), Apple Music and Yandex Music (video shots) in the player, to show the player action buttons with a glass style, and to show the album art of the player with square corners.
  # "Apple Music animated artwork" # Adds an option to show the animated album artwork of Apple Music in the player.
  # "Apple Music player" # Adds an option to show song artwork edge to edge at the top of the player, like the Apple Music player.
  # "Ask Music" # Adds a button to the toolbar that opens a chat with an AI of your choice, which finds songs, makes playlists and explains lyrics.
  # "Change header" # Adds an option to change the header logo in the top left corner of the app.
  # "Check watch history domain name resolution" # Checks if the device DNS server is preventing user watch history from being saved.
  # "Custom branding" # Adds options to change the app icon and app name. For mounted (root) installations the branding is applied while patching, because it cannot be changed from the app settings.
  # "Custom font" # Adds an option to show the app with the device system font or a custom TTF or OTF font file instead of YouTube Sans.
  # "Disable DRC audio" # Adds options to disable DRC (Dynamic Range Compression) audio and loudness normalization.
  # "Disable QUIC protocol" # Adds an option to disable QUIC (Quick UDP Internet Connections) network protocol.
  # "Discord Rich Presence" # Adds an option to show the playing song or video on your Discord profile.
  # "Downloads" # Adds support to download songs, albums, and playlists using the in-app download button, either inside YouTube Music or with an external downloader app, and exports songs and videos saved by the app to the device.
  # "Enable debugging" # Adds options for debugging and exporting Morphe logs to the clipboard.
  # "Enable swipe to dismiss miniplayer" # Adds an option to enable dismissing the miniplayer by swiping down on it.
  # "Force portrait orientation" # Adds an option to keep the app in portrait orientation when the device is rotated.
  # "Gemini support for Android Auto" # Adds support for Gemini voice requests in Android Auto, such as "Hey Google, play ... on Morphe Music".
  # "Glass menus" # Adds an option to show the menus as frosted glass, with the content behind the menu blurred. This patch works on Android 12 and newer.
  # "Jam queue sharing" # Shares the host queue and playback controls through an authenticated Jam bridge. Root installation is not supported.
  # "Manual song replacement" # Adds an option to replace songs of playlists with another song or video, using a YouTube or YouTube Music link.
  # "Network proxy" # Adds settings to route supported network requests through an HTTP or HTTPS proxy. Including this patch may cause connectivity problems on certain devices
  # "No automatic mix" # Adds an option to play a single song without filling the queue with a mix. The mix becomes autoplay songs instead, so the autoplay setting decides whether it plays.
  # "Open other music player links" # Opens Spotify, Apple Music, Deezer and TIDAL song, album, artist and playlist links in YouTube Music. The links must be turned on in the "Open by default" settings of the app. Root installation is not supported.
  # "Player view count" # Adds an option to show the view count of the song or video before the like button of the player.
  # "Playlist tags" # Adds an option to tag playlists from their menu, and to filter the Library playlists by tag.
  # "Queue likes filter" # Adds an option to remove songs with few likes from auto-generated mixes and radio, using the like counts of Return YouTube Dislike. Playlists and albums are left unchanged.
  # "Return YouTube Dislike" # Adds an option to show the dislike count of tracks with Return YouTube Dislike.
  # "Save start time" # Adds an option to set a custom start time for each song, which is used whenever the song plays again.
  # "Scrobbling" # Adds options to add played tracks to Last.fm and ListenBrainz.
  # "Settings assistant" # Adds AI search to the settings search: describe what you want to do, and on-device Gemini Nano or a downloaded AI model finds the settings.
  # "Settings menu filter" # Adds an option to hide items on the standard YouTube Music settings screen by their visible name.
  # "Share links of other music services" # Adds a button to the system share sheet of songs that copies the Spotify, Apple Music, Deezer or TIDAL link of the song. The title and artist are sent to Apple Music or Deezer to find their link, and to ListenBrainz to find the Spotify link.
  # "Shuffle only unplayed album tracks" # Adds an option to shuffle only the album tracks that have not played yet when shuffle is turned on during an album.
  # "Smart downloads" # Adds an option to automatically download the songs that are played often, and to remove them when they are no longer played.
  # "Spoof app version" # Adds an option to trick the app into thinking you are running an older version.
  # "Video effects" # Adds an option to change the colors of videos or add visual effects, such as black and white.
)

THIS=$(realpath "$(dirname "$0")")
"$THIS/../patch-with-morphe.sh" "$THIS" "$APP_NAME" "$APP_VERSION" "${PATCHES[@]}"
