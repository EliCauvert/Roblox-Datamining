-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local FFlagEnableMeTabProfile = require(script:FindFirstAncestor("AvatarExperienceFlags").Parent.SharedFlags).FFlagEnableMeTabProfile

return game:DefineFastFlag("AXEnableFoundationSegmentedMenu", false) or FFlagEnableMeTabProfile