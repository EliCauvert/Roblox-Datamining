local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local EnumsModule = require(ProfilePlatform.Common.Enums)
local _ = require(script.Parent.Types)
local FFlagProfileExistingCarouselsToTDUI = require(Parent.SharedFlags).FFlagProfileExistingCarouselsToTDUI
local ProfileTemplateSectionsModule = {
	[EnumsModule.Components.Collections] = require(script.Parent.Sections.Collections),
	[EnumsModule.Components.Communities] = require(script.Parent.Sections.Communities),
	[EnumsModule.Components.FavoriteExperiences] = require(script.Parent.Sections.Favorites),
	[EnumsModule.Components.PlayerBadges] = require(script.Parent.Sections.Badges)
}

if FFlagProfileExistingCarouselsToTDUI then
	ProfileTemplateSectionsModule[EnumsModule.Components.Store] = require(script.Parent.Sections.Store)
	ProfileTemplateSectionsModule[EnumsModule.Components.Experiences] = require(script.Parent.Sections.Experiences)
	ProfileTemplateSectionsModule[EnumsModule.Components.CurrentlyWearing] = require(script.Parent.Sections.CurrentlyWearing)
end
return ProfileTemplateSectionsModule