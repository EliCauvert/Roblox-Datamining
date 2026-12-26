-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local _ = require(Parent.NavigationRodux)
local ResponsiveModule = require(Parent.Responsive)
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local Sources = SocialLuaAnalyticsModule.Analytics.Enums.Sources

local function getEnterFrom(Text: string)
	-- upvalues: Sources (copy)
	if Text then
		if string.find(Text, "^ExperienceDetailsPage") or string.find(Text, "^GameDetails") then
			return "games"
		elseif Text == "ItemDetailsPage" then
			return "catalog"
		end
	end
	return Sources.ProfilePlatform
end

return function(GroupId, OnClose, Text: string)
	-- upvalues: ResponsiveModule (copy), FFlagEnableGroupOverviewPane (copy), AppPage (copy), Sources (copy), FFlagEnableGroupSidebarSdui (copy), UrlBuilder (copy), TextKeysModule (copy)
	local IsPreferredInputTypeMatch = ResponsiveModule.GetInputModeStore(false).getPreferredInputType(false) == ResponsiveModule.Input.Directional
	
	return if FFlagEnableGroupOverviewPane and not IsPreferredInputTypeMatch then {
		name = AppPage.Groups,
		extraProps = {
			groupId = GroupId,
			source = Sources.ProfilePlatform,
			enterFrom = if FFlagEnableGroupSidebarSdui then if Text then if string.find(Text, "^ExperienceDetailsPage") or string.find(Text, "^GameDetails") then "games" elseif Text == "ItemDetailsPage" then "catalog" else Sources.ProfilePlatform else Sources.ProfilePlatform else nil
		}
	} else {
		name = AppPage.GenericWebPage,
		detail = UrlBuilder.user.group({ groupId = GroupId }),
		extraProps = { titleKey = TextKeysModule.Community, onClose = OnClose }
	}
end