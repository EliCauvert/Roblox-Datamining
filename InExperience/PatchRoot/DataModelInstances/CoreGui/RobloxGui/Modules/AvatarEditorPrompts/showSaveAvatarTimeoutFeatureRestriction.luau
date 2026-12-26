-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local ShowAvatarChangeFeatureRestrictionFunction = require(game:GetService("CorePackages").Workspace.Packages.AvatarExperienceCommon).Utils.showAvatarChangeFeatureRestriction

return function(p1)
	-- upvalues: AvatarEditorService (copy), ShowAvatarChangeFeatureRestrictionFunction (copy)
	(p1 or AvatarEditorService):SignalSaveAvatarPermissionDenied()
	ShowAvatarChangeFeatureRestrictionFunction()
end