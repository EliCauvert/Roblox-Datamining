-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GetFFlagEnableInExpPhoneVoiceUpsellEntrypointsFunction = require(game:GetService("CorePackages").Workspace.Packages.SharedFlags).GetFFlagEnableInExpPhoneVoiceUpsellEntrypoints
game:DefineFastFlag("EnableLeaveGameUpsellEntrypoint", false)

return function()
	-- upvalues: GetFFlagEnableInExpPhoneVoiceUpsellEntrypointsFunction (copy)
	return GetFFlagEnableInExpPhoneVoiceUpsellEntrypointsFunction() and game:GetFastFlag("EnableLeaveGameUpsellEntrypoint")
end