-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)
local PostStatusRowViewModule = require(script.Parent.PostStatusRowView)
local UsePostStatusRowViewModelModule = require(script.Parent.usePostStatusRowViewModel)

return function(p1)
	-- upvalues: UsePostStatusRowViewModelModule (copy), ReactModule (copy), PostStatusRowViewModule (copy)
	local UsePostStatusRowViewModelModuleResult = UsePostStatusRowViewModelModule(p1)
	
	if UsePostStatusRowViewModelModuleResult == nil then
		return nil
	else
		return ReactModule.createElement(PostStatusRowViewModule, UsePostStatusRowViewModelModuleResult)
	end
end