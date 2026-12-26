-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local PrivateInvitesManagementViewModule = require(script.Parent.PrivateInvitesManagementView)
local UsePrivateInvitesManagementViewModelModule = require(script.Parent.usePrivateInvitesManagementViewModel)

return function(p1)
	-- upvalues: UsePrivateInvitesManagementViewModelModule (copy), ReactModule (copy), PrivateInvitesManagementViewModule (copy)
	return ReactModule.createElement(PrivateInvitesManagementViewModule, (UsePrivateInvitesManagementViewModelModule(p1)))
end