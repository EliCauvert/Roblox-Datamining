-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local PostStatusBadgeViewModule = require(script.Parent.PostStatusBadgeView)
local UsePostStatusBadgeViewModelModule = require(script.Parent.usePostStatusBadgeViewModel)

return function(p1)
	-- upvalues: UsePostStatusBadgeViewModelModule (copy), ReactModule (copy), PostStatusBadgeViewModule (copy)
	local UsePostStatusBadgeViewModelModuleResult = UsePostStatusBadgeViewModelModule(p1)
	
	if UsePostStatusBadgeViewModelModuleResult == nil then
		return nil
	else
		return ReactModule.createElement(PostStatusBadgeViewModule, UsePostStatusBadgeViewModelModuleResult)
	end
end