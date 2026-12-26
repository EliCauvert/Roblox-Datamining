-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("SocialCarousel").Parent
local ReactModule = require(Parent.React)
local RobloxAppHooksModule = require(Parent.RobloxAppHooks)
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local FFlagEnableOnScreenAPIIntegration = require(Parent.SharedFlags).FFlagEnableOnScreenAPIIntegration
local UseIsRouteOnScreen = if FFlagEnableOnScreenAPIIntegration then require(Parent.RobloxAppNavigation).useIsRouteOnScreen else nil
local UseScreenSizeFunction = RobloxAppHooksModule.useScreenSize

return function(p1, p2)
	-- upvalues: FFlagEnableOnScreenAPIIntegration (copy), UseIsRouteOnScreen (copy), UseNavigationFocusFunction (copy), UseScreenSizeFunction (copy), ReactModule (copy)
	local UseIsRouteOnScreenResult = if FFlagEnableOnScreenAPIIntegration then UseIsRouteOnScreen() else UseNavigationFocusFunction()
	local UseScreenSizeResult = UseScreenSizeFunction()
	
	return ReactModule.useCallback(function(): boolean
		-- upvalues: p1 (copy), UseIsRouteOnScreenResult (copy), p2 (copy), UseScreenSizeResult (copy)
		if not p1 or not UseIsRouteOnScreenResult then
			return false
		end
		local Current = if p2 then p2.current else nil
		
		if Current then
			local Y = Current.AbsolutePosition.Y
			
			return Y + Current.AbsoluteSize.Y > 0 and Y < UseScreenSizeResult.Y
		else
			return false
		end
	end, { p2, p1, UseIsRouteOnScreenResult, UseScreenSizeResult })
end