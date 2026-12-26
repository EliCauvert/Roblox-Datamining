-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.types)

return {
	AudioPlaybackTimeline = require(script.Components.AudioPlaybackTimeline),
	AudioPlayer = require(script.Components.AudioPlayer),
	AudioPlayerActions = require(script.Components.AudioPlayerActions),
	ChromeWindowWrapper = require(script.Components.ChromeWindowWrapper),
	ReportSongDialog = require(script.Components.ReportSongDialog),
	DebugAudioEmitters = require(script.Components.DebugAudioEmitters),
	useCurrentSong = require(script.Hooks.useCurrentSong),
	useSongAlbumArt = require(script.Hooks.useSongAlbumArt),
	useAudioMetadata = require(script.Hooks.useAudioMetadata),
	Analytics = {
		sendAudioPlayerAnalytics = require(script.Analytics.sendAudioPlayerAnalytics),
		AnalyticActions = require(script.Analytics.AnalyticActions)
	},
	["jest.config"] = script["jest.config"]
}