-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("GameInvite").Parent.React)
local AddPrivateServerMemberConfirmationViewModule = require(script.Parent.AddPrivateServerMemberConfirmationView)
local UseAddPrivateServerMemberConfirmationViewModelModule = require(script.Parent.useAddPrivateServerMemberConfirmationViewModel)

return function(p1)
	-- upvalues: UseAddPrivateServerMemberConfirmationViewModelModule (copy), ReactModule (copy), AddPrivateServerMemberConfirmationViewModule (copy)
	local UseAddPrivateServerMemberConfirmationViewModelModuleResult = UseAddPrivateServerMemberConfirmationViewModelModule(p1)
	
	if UseAddPrivateServerMemberConfirmationViewModelModuleResult == nil then
		return nil
	else
		return ReactModule.createElement(AddPrivateServerMemberConfirmationViewModule, UseAddPrivateServerMemberConfirmationViewModelModuleResult)
	end
end