-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local ReactModule = require(MediaPlayback.Parent.React)
local EnableAudioPlaybackInAppModule = require(MediaPlayback.Common.enableAudioPlaybackInApp)
local UseEffectFunction = ReactModule.useEffect
local InitializeFmodMsDelay = game:DefineFastInt("InitializeFmodMsDelay", 0)

return function()
	-- upvalues: UseEffectFunction (copy), InitializeFmodMsDelay (copy), EnableAudioPlaybackInAppModule (copy)
	UseEffectFunction(function()
		-- upvalues: InitializeFmodMsDelay (upval), EnableAudioPlaybackInAppModule (upval)
		task.delay(InitializeFmodMsDelay / 1000, function()
			-- upvalues: EnableAudioPlaybackInAppModule (upval)
			EnableAudioPlaybackInAppModule()
		end)
	end, {})
end