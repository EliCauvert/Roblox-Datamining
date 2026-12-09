local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Players = game:GetService("Players")
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local Icon = FoundationModule.Icon
local Text = FoundationModule.Text
local View = FoundationModule.View
local IconName = FoundationModule.Enums.IconName
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(Frame)
	-- upvalues: Players (copy), UseLocalizationFunction (copy), LocalizationStringsModule (copy), UseTokensFunction (copy), ReactModule (copy), View (copy), Icon (copy), IconName (copy), Text (copy)
	local LocalPlayer = Players.LocalPlayer
	local DisplayName = if LocalPlayer then LocalPlayer.DisplayName else ""
	local UseLocalizationResult = UseLocalizationFunction({
		newUserSubline = LocalizationStringsModule.BUILD_NEW_USER_SUBLINE,
		newUserTitle = LocalizationStringsModule.BUILD_NEW_USER_TITLE,
		subline = LocalizationStringsModule.BUILD_SUBLINE,
		title = if DisplayName == "" then LocalizationStringsModule.BUILD_GREETING else {
			LocalizationStringsModule.BUILD_GREETING_WITH_NAME,
			DISPLAY_NAME = DisplayName
		}
	})
	local UseTokensResult = UseTokensFunction()
	local Size1400 = UseTokensResult.Size.Size_1400
	local NewUserSubline = nil
	local Message = nil
	
	if Frame.isNewBuildUser == true then
		NewUserSubline = UseLocalizationResult.newUserSubline
		Message = Frame.message or UseLocalizationResult.newUserTitle
	else
		NewUserSubline = UseLocalizationResult.subline
		Message = Frame.message or UseLocalizationResult.title
	end
	return ReactModule.createElement(View, {
		tag = "col align-x-center gap-small auto-xy",
		LayoutOrder = Frame.LayoutOrder,
		testId = Frame.testId or "BuildEmptyState"
	}, {
		Nebula = ReactModule.createElement(Icon, {
			LayoutOrder = 1,
			name = IconName.Nebula,
			size = Size1400,
			style = UseTokensResult.Color.Content.Emphasis
		}),
		Headings = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "col align-x-center gap-xxsmall auto-xy"
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "auto-xy text-heading-small content-emphasis",
				Text = Message
			}),
			Subline = if Frame.message == nil then ReactModule.createElement(Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-body-medium content-default",
				Text = NewUserSubline
			}) else nil
		})
	})
end