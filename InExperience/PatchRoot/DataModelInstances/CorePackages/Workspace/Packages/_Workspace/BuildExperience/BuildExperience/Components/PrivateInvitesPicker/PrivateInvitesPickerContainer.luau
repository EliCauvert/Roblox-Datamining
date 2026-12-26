-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local PrivateInvitesPickerViewModule = require(script.Parent.PrivateInvitesPickerView)
local UsePrivateInvitesPickerViewModelModule = require(script.Parent.usePrivateInvitesPickerViewModel)

return function(p1)
	-- upvalues: UsePrivateInvitesPickerViewModelModule (copy), ReactModule (copy), PrivateInvitesPickerViewModule (copy)
	return ReactModule.createElement(PrivateInvitesPickerViewModule, (UsePrivateInvitesPickerViewModelModule(p1)))
end