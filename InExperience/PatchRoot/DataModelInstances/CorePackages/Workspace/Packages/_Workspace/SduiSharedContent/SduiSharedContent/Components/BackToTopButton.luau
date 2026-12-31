local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ScrollToTopFunction = require(Parent.AppPageShell).scrollToTop
local BackToTopClickEventFunction = DiscoveryAnalyticsModule.Events.backToTopClickEvent
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseCursorFunction = FoundationModule.Hooks.useCursor
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local CursorType = FoundationModule.Enums.CursorType
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseCursorFunction (copy), CursorType (copy), UseLocalizationFunction (copy), ReactModule (copy), ScrollToTopFunction (copy), BackToTopClickEventFunction (copy), NormalizeFontFaceFunction (copy)
	local UseTokensResult = UseTokensFunction()
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 70),
		LayoutOrder = p1.layoutOrder
	}, {
		BackToTopButton = ReactModule.createElement("TextButton", {
			Size = UDim2.new(0.5, 0, 0, 30),
			Position = UDim2.new(0.25, 0, 0, 20),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutoButtonColor = false,
			SelectionOrder = 1000000,
			Text = UseLocalizationFunction({ backToTop = "Feature.GamePage.Action.BackToTop" }).backToTop,
			FontFace = NormalizeFontFaceFunction(UseTokensResult.Typography.BodyLarge.Font),
			TextSize = UseTokensResult.Typography.BodyLarge.FontSize,
			TextColor3 = UseTokensResult.Color.Content.Emphasis.Color3,
			TextTransparency = UseTokensResult.Color.Content.Emphasis.Transparency,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			SelectionImageObject = UseCursorFunction(CursorType.RoundedRect),
			[ReactModule.Event.Activated] = ReactModule.useCallback(function()
				-- upvalues: p1 (copy), ScrollToTopFunction (upval), BackToTopClickEventFunction (upval)
				local Current = p1.scrollingFrameRef.current
				
				if Current then
					ScrollToTopFunction(Current)
					BackToTopClickEventFunction(p1.pageContext)
					
					return
				end
			end, { p1.scrollingFrameRef, p1.pageContext })
		})
	})
end