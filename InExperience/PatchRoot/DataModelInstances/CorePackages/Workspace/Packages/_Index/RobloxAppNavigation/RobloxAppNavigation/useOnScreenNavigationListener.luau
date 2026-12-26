-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(script:FindFirstAncestor("RobloxAppNavigation").Parent.React)
local UseIsRouteOnScreenModule = require(script.Parent.useIsRouteOnScreen)

return function(Callback, Callback1)
	-- upvalues: UseIsRouteOnScreenModule (copy), ReactModule (copy)
	local UseIsRouteOnScreenModuleResult = UseIsRouteOnScreenModule()
	local UseRefResult = ReactModule.useRef(UseIsRouteOnScreenModuleResult)
	ReactModule.useEffect(function()
		-- upvalues: UseIsRouteOnScreenModuleResult (copy), UseRefResult (copy), Callback (copy), Callback1 (copy)
		if UseIsRouteOnScreenModuleResult == UseRefResult.current then return end
		UseRefResult.current = UseIsRouteOnScreenModuleResult
		
		if UseIsRouteOnScreenModuleResult then
			if Callback ~= nil then
				Callback()
			end
		elseif Callback1 ~= nil then
			Callback1()
		end
	end, { Callback, Callback1, UseIsRouteOnScreenModuleResult })
end