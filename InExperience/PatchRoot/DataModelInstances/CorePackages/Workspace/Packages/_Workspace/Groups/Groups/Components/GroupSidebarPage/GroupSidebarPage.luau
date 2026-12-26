-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("Groups").Parent.React)
local GroupSidebarPageViewModule = require(script.Parent.GroupSidebarPageView)
local UseGroupSidebarPageViewModelModule = require(script.Parent.useGroupSidebarPageViewModel)

return function()
	-- upvalues: UseGroupSidebarPageViewModelModule (copy), ReactModule (copy), GroupSidebarPageViewModule (copy)
	return ReactModule.createElement(GroupSidebarPageViewModule, (UseGroupSidebarPageViewModelModule()))
end