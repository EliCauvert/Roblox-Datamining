-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("Impressions").Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local UseRouteNameFunction = require(Parent.Navigation).useRouteName
local _ = require(script.Parent.ImpressionsVisualizer)
local ImpressionsTrackerWithoutNavigationModule = require(script.Parent.ImpressionsTrackerWithoutNavigation)

return function(p1)
	-- upvalues: UseRouteNameFunction (copy), CryoModule (copy), ReactModule (copy), ImpressionsTrackerWithoutNavigationModule (copy)
	local JoinResult = CryoModule.Dictionary.join(p1, { routeName = UseRouteNameFunction() })
	
	return ReactModule.createElement(ImpressionsTrackerWithoutNavigationModule, JoinResult)
end