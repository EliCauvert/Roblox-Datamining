-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local SignalsReactModule = require(MediaPlayback.Parent.SignalsReact)
local _ = require(MediaPlayback.Stores.getAudioPlaybackStore.types)
local GetAudioPlaybackStoreModule = require(MediaPlayback.Stores.getAudioPlaybackStore)
local UseAudioStoreModule = require(MediaPlayback.Hooks.useAudioStore)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function()
	-- upvalues: UseSignalStateFunction (copy), GetAudioPlaybackStoreModule (copy), UseAudioStoreModule (copy)
	local UseSignalStateResult = UseSignalStateFunction(UseSignalStateFunction(GetAudioPlaybackStoreModule).getLastPlayedAudioStore)
	
	return UseAudioStoreModule(if UseSignalStateResult then UseSignalStateResult.assetId else nil, if UseSignalStateResult then UseSignalStateResult.usePreview else nil)
end