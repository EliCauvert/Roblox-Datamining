-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local ReactModule = require(BuildExperience.Parent.React)
local PrivateInvitesPickerContainerModule = require(BuildExperience.Components.PrivateInvitesPicker.PrivateInvitesPickerContainer)

return function(p1)
	-- upvalues: ReactModule (copy), PrivateInvitesPickerContainerModule (copy)
	return ReactModule.createElement(PrivateInvitesPickerContainerModule, {
		universeId = p1.universeId,
		onClose = p1.onClose,
		onInvitesSent = p1.onInvitesSent,
		testId = p1.testId
	})
end