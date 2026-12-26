-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local SignalsReactModule = require(Songbird.Parent.SignalsReact)
local MediaPlaybackModule = require(Songbird.Parent.MediaPlayback)
local ReactModule = require(Songbird.Parent.React)
local GetAudioPlaybackStore = MediaPlaybackModule.getAudioPlaybackStore
local UseEffectFunction = ReactModule.useEffect
local UseCallbackFunction = ReactModule.useCallback

return function(p1, Callback)
	-- upvalues: SignalsReactModule (copy), GetAudioPlaybackStore (copy), UseCallbackFunction (copy), UseEffectFunction (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetAudioPlaybackStore)
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: UseSignalStateResult (copy), Callback (copy)
		for _, Value in UseSignalStateResult.getPlayingAudioStores(false) do
			Value.stop()
		end
		if Callback then
			Callback()
		end
	end, { UseSignalStateResult, Callback })
	UseEffectFunction(function()
		-- upvalues: p1 (copy), UseCallbackResult (copy)
		if not p1 then
			UseCallbackResult()
		end
	end, { p1, UseCallbackResult })
	UseEffectFunction(function()
		-- upvalues: UseCallbackResult (copy)
		return UseCallbackResult
	end, { UseCallbackResult })
end