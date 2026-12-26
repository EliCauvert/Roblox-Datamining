-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local ConstantsModule = require(ProfilePlatform.Common.Constants)
local EventNamesModule = require(ProfilePlatform.Analytics.EventNames)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local UseDynamicSizeMarginModule = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local UseProfileAnalyticsContextModule = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local Button = FoundationModule.Button
local View = FoundationModule.View
local UseTokensFunction = FoundationModule.Hooks.useTokens

return function(p1)
	-- upvalues: UseProfileAnalyticsContextModule (copy), UseDynamicSizeMarginModule (copy), UseTokensFunction (copy), ReactModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), EventNamesModule (copy), View (copy), Button (copy), ConstantsModule (copy)
	local UseProfileAnalyticsContextModuleResult = UseProfileAnalyticsContextModule()
	local UseDynamicSizeMarginModuleResult, UseDynamicSizeMarginModuleResult2 = UseDynamicSizeMarginModule()
	local UseTokensResult = UseTokensFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseLocalizationResult = UseLocalizationFunction({ viewMoreLabel = TextKeysModule.ViewMore })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseProfileAnalyticsContextModuleResult (copy), EventNamesModule (upval), UseStateResult2 (copy)
		UseProfileAnalyticsContextModuleResult.fireAnalyticsEvent(EventNamesModule.ViewMoreButton)
		UseStateResult2(true)
	end, { UseProfileAnalyticsContextModuleResult })
	local UseResult1 = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2_1 (copy)
		if Frame.AbsoluteSize.Y > 0 then
			UseStateResult2_1(true)
		end
	end, {})
	
	return ReactModule.createElement(View, {
		tag = "size-full-0 auto-y col",
		LayoutOrder = p1.layoutOrder
	}, {
		ViewMoreFrame = if UseStateResult1 then nil else ReactModule.createElement(View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
			padding = {
				top = UDim.new(0, UseTokensResult.Padding.Medium),
				left = UDim.new(0, UseDynamicSizeMarginModuleResult),
				right = UDim.new(0, UseDynamicSizeMarginModuleResult)
			},
			onAbsoluteSizeChanged = UseDynamicSizeMarginModuleResult2
		}, {
			ViewMore = ReactModule.createElement(Button, {
				text = UseLocalizationResult.viewMoreLabel,
				onActivated = UseResult,
				isDisabled = UseStateResult,
				width = UDim.new(1, 0)
			})
		}),
		Sections = if UseStateResult then ReactModule.createElement(View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 2,
			layout = {
				FillDirection = Enum.FillDirection.Vertical,
				Padding = UDim.new(0, ConstantsModule.PAGE_PADDING),
				SortOrder = Enum.SortOrder.LayoutOrder
			},
			Visible = UseStateResult1,
			onAbsoluteSizeChanged = UseResult1
		}, p1.children) else nil
	})
end