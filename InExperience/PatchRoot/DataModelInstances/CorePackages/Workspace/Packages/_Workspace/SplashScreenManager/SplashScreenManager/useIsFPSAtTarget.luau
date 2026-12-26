-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("SplashScreenManager").Parent.React)
local SplashScreenManagerModule = require(script.Parent.SplashScreenManager)

return function()
	-- upvalues: ReactModule (copy), SplashScreenManagerModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(SplashScreenManagerModule.isFPSAtTarget())
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p1)
	end, { UseStateResult2 })
	ReactModule.useEffect(function()
		-- upvalues: SplashScreenManagerModule (upval), UseResult (copy)
		SplashScreenManagerModule.addStatusChangeListener(UseResult)
		
		return function()
			-- upvalues: SplashScreenManagerModule (upval), UseResult (upval)
			SplashScreenManagerModule.removeStatusChangeListener(UseResult)
		end
	end, {})
	
	return UseStateResult
end