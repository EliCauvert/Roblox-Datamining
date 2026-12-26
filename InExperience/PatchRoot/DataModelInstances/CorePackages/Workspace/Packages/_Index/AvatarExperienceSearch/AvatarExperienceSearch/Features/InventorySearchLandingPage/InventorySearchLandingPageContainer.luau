-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceSearch").Parent.React)
local InventorySearchLandingPageViewModule = require(script.Parent.InventorySearchLandingPageView)
local UseInventorySearchLandingPageViewModelModule = require(script.Parent.useInventorySearchLandingPageViewModel)

return function(p1)
	-- upvalues: UseInventorySearchLandingPageViewModelModule (copy), ReactModule (copy), InventorySearchLandingPageViewModule (copy)
	return ReactModule.createElement(InventorySearchLandingPageViewModule, (UseInventorySearchLandingPageViewModelModule(p1)))
end