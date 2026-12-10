local _ = require(script.Parent.Types)

return {
	[require(script:FindFirstAncestor("ProfilePlatform").Common.Enums).Components.FavoriteExperiences] = require(script.Parent.Sections.Favorites)
}