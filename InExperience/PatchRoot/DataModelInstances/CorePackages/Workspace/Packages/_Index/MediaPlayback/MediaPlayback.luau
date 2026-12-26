-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	useLazyFmod = require(script.Hooks.useLazyFmod),
	getAudioPlaybackStore = require(script.Stores.getAudioPlaybackStore),
	useAudioStore = require(script.Hooks.useAudioStore),
	useLastPlayedAudioStore = require(script.Hooks.useLastPlayedAudioStore),
	enableAudioPlaybackInApp = require(script.Common.enableAudioPlaybackInApp),
	getFFlagAudioPreviewLua = require(script.Flags.getFFlagAudioPreviewLua),
	["jest.config"] = script["jest.config"]
}