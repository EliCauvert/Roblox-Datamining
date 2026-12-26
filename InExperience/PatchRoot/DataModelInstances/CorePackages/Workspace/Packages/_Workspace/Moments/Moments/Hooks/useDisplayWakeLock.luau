-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local ReactModule = require(Moments.Parent.React)
local GetDeviceDisplayServiceModule = require(Moments.Utils.getDeviceDisplayService)
local IsDisplayWakeLockSupportedModule = require(Moments.Utils.isDisplayWakeLockSupported)

return function(p1)
	-- upvalues: ReactModule (copy), IsDisplayWakeLockSupportedModule (copy), GetDeviceDisplayServiceModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), IsDisplayWakeLockSupportedModule (upval), GetDeviceDisplayServiceModule (upval)
		if not p1 or not IsDisplayWakeLockSupportedModule() then return end
		local MomentsWatchFeed = GetDeviceDisplayServiceModule():AcquireWakeLock("Moments.WatchFeed")
		
		return function()
			-- upvalues: MomentsWatchFeed (copy)
			MomentsWatchFeed:Destroy()
		end
	end, { p1 })
end