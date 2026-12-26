-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local ReactModule = require(MediaPlayback.Parent.React)
local _ = require(MediaPlayback.Stores.getAudioPlaybackStore.types)
local GetAudioPlaybackStoreModule = require(MediaPlayback.Stores.getAudioPlaybackStore)
local UseEffectFunction = ReactModule.useEffect
local UseMemoFunction = ReactModule.useMemo

return function(p1, p2)
	-- upvalues: UseMemoFunction (copy), GetAudioPlaybackStoreModule (copy), UseEffectFunction (copy)
	local p3 = p1 or "-1"
	local UseMemoResult = UseMemoFunction(function()
		-- upvalues: GetAudioPlaybackStoreModule (upval), p3 (copy), p2 (copy)
		return GetAudioPlaybackStoreModule(false).getOrCreateAudioStore(p3, p2)
	end, { p3, p2 })
	UseEffectFunction(function()
		-- upvalues: GetAudioPlaybackStoreModule (upval), p3 (copy), p2 (copy)
		return function()
			-- upvalues: GetAudioPlaybackStoreModule (upval), p3 (upval), p2 (upval)
			GetAudioPlaybackStoreModule(false).destroyAudioStore(p3, p2)
		end
	end, { p3, p2 })
	
	return UseMemoResult
end