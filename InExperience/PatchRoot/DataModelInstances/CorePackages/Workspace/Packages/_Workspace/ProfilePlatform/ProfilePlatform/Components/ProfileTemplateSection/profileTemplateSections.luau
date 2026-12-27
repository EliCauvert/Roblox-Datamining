local EnumsModule = require(script:FindFirstAncestor("ProfilePlatform").Common.Enums)
local _ = require(script.Parent.Types)

return {
	[EnumsModule.Components.FavoriteExperiences] = require(script.Parent.Sections.Favorites),
	[EnumsModule.Components.PlayerBadges] = require(script.Parent.Sections.Badges)
}