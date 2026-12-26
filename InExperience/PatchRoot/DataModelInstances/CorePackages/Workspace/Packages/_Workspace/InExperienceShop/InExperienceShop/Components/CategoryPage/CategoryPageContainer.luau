-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("InExperienceShop").Parent.React)
local CategoryPageViewModule = require(script.Parent.CategoryPageView)
local UseCategoryPageViewModelModule = require(script.Parent.useCategoryPageViewModel)

return function(p1)
	-- upvalues: UseCategoryPageViewModelModule (copy), ReactModule (copy), CategoryPageViewModule (copy)
	return ReactModule.createElement(CategoryPageViewModule, (UseCategoryPageViewModelModule(p1)))
end