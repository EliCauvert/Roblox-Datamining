-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local FFlagUseNavigationSelectors = require(Parent.SharedFlags).FFlagUseNavigationSelectors
local FFlagSignalsNavP3gAvatarExperience = require(Parent.SharedFlags).FFlagSignalsNavP3gAvatarExperience
local Selectors = require(Parent.NavigationRodux).Selectors
local GetLegacyNavigationStoreFunction = require(Parent.NavigationRodux).GetLegacyNavigationStore

return function(p1)
	-- upvalues: FFlagSignalsNavP3gAvatarExperience (copy), GetLegacyNavigationStoreFunction (copy), FFlagUseNavigationSelectors (copy), Selectors (copy)
	local CurrentRoute = if FFlagSignalsNavP3gAvatarExperience then GetLegacyNavigationStoreFunction(false).getCurrentRoute(false) elseif FFlagUseNavigationSelectors then p1.Navigation and Selectors.selectCurrentRoactNavigationRoute(p1) else p1.Navigation and p1.Navigation.currentRoute
	local FromAvatarRoute = CurrentRoute and (CurrentRoute.params and CurrentRoute.params.fromAvatarRoute)
	
	return FromAvatarRoute and FromAvatarRoute.current
end