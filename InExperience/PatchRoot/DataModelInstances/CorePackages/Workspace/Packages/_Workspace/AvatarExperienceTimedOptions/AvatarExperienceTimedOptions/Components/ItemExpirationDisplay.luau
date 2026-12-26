-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceTimedOptions").Parent
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local View = FoundationModule.View
local Text = FoundationModule.Text
local Enums = FoundationModule.Enums
local LocalizationService = game:GetService("LocalizationService")

local function formatExpirationDateTime(p1)
	-- upvalues: LocalizationService (copy)
	local _DateTime = DateTime.fromIsoDate(p1)
	
	if _DateTime then
		return _DateTime:FormatLocalTime("MMM DD, LT", LocalizationService.RobloxLocaleId)
	else
		return p1
	end
end

return function(Frame)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), ReactModule (copy), View (copy), FoundationModule (copy), Enums (copy), Text (copy), LocalizationService (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({ itemExpires = "Feature.Durables.Label.ItemExpires" })
	local CreateElementFunction = ReactModule.createElement
	local Data = {
		tag = "row align-y-center padding-large radius-medium flex-between size-full-0",
		backgroundStyle = UseTokensResult.Color.Surface.Surface_100,
		LayoutOrder = Frame.LayoutOrder,
		AutomaticSize = Enum.AutomaticSize.Y
	}
	local CreateElementFunction1 = ReactModule.createElement
	local CreateElementFunction2 = ReactModule.createElement
	local ExpirationTime = Frame.expirationTime
	local _DateTime = DateTime.fromIsoDate(ExpirationTime)
	
	return CreateElementFunction(View, Data, {
		LeftContent = ReactModule.createElement(View, {
			tag = "row align-y-center gap-small auto-xy",
			LayoutOrder = 1
		}, {
			Icon = ReactModule.createElement(FoundationModule.Icon, {
				LayoutOrder = 1,
				name = Enums.IconName.Clock,
				variant = Enums.IconVariant.Regular,
				size = Enums.IconSize.Small
			}),
			Label = ReactModule.createElement(Text, {
				tag = "auto-xy text-label-medium content-emphasis",
				LayoutOrder = 2,
				Text = UseLocalizationResult.itemExpires
			})
		}),
		RightContent = CreateElementFunction1(View, { tag = "auto-xy", LayoutOrder = 2 }, {
			ExpirationText = CreateElementFunction2(Text, {
				tag = "auto-xy text-body-medium content-emphasis",
				Text = if _DateTime then _DateTime:FormatLocalTime("MMM DD, LT", LocalizationService.RobloxLocaleId) else ExpirationTime
			})
		})
	})
end