-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local UseLoadingTimersFunction = require(Parent.SocialLuaAnalytics).Analytics.Timing.useLoadingTimers

return function(Callback)
	-- upvalues: UseLoadingTimersFunction (copy), ReactModule (copy), CryoModule (copy)
	local UseLoadingTimersResult = UseLoadingTimersFunction({})
	local UseRefResult = ReactModule.useRef({})
	local UseResult = ReactModule.useCallback(function(p1)
		-- upvalues: UseRefResult (copy), CryoModule (upval), UseLoadingTimersResult (copy), Callback (copy)
		if not UseRefResult.current[p1] then
			UseRefResult.current = CryoModule.Dictionary.join(UseRefResult.current, { [p1] = true })
			Callback(p1, (UseLoadingTimersResult.getTime("carouselLoadingTime")))
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: UseLoadingTimersResult (copy)
		UseLoadingTimersResult.start("carouselLoadingTime")
	end, {})
	
	return { onSuccessfulRender = UseResult }
end