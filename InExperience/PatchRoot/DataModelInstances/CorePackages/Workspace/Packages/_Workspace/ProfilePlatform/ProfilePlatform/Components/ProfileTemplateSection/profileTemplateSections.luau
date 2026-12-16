local EnumsModule = require(script:FindFirstAncestor("ProfilePlatform").Common.Enums)
local _ = require(script.Parent.Types)

return {
	[EnumsModule.Components.Collections] = require(script.Parent.Sections.Collections),
	[EnumsModule.Components.Communities] = require(script.Parent.Sections.Communities),
	[EnumsModule.Components.FavoriteExperiences] = require(script.Parent.Sections.Favorites),
	[EnumsModule.Components.PlayerBadges] = require(script.Parent.Sections.Badges)
}