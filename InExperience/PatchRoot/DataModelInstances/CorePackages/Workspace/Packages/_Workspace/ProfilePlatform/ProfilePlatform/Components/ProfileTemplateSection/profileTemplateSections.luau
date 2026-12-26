-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local EnumsModule = require(script:FindFirstAncestor("ProfilePlatform").Common.Enums)
local _ = require(script.Parent.Types)

return {
	[EnumsModule.Components.FavoriteExperiences] = require(script.Parent.Sections.Favorites),
	[EnumsModule.Components.PlayerBadges] = require(script.Parent.Sections.Badges)
}