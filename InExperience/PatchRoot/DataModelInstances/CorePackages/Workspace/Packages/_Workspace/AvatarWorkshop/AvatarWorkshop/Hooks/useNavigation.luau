-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local _ = require(AvatarWorkshop.Navigation.NavigationTypes)

return function()
	-- upvalues: ReactModule (copy), RoactNavigationModule (copy)
	return ReactModule.useContext(RoactNavigationModule.Context)
end