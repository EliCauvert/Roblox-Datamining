-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script:FindFirstAncestor("AvatarExperienceCatalog").Parent.AvatarExperienceRodux)

return function(p1)
	return p1 and (p1.AvatarExperience and (p1.AvatarExperience.Common and (p1.AvatarExperience.Common.Widgets and p1.AvatarExperience.Common.Widgets.HydratedWidgetData)))
end