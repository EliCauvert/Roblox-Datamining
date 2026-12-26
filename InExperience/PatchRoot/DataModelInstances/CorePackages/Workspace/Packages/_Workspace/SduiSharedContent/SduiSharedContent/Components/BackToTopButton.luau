-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local AppPageShellModule = require(Parent.AppPageShell)
local DiscoveryAnalyticsModule = require(Parent.DiscoveryAnalytics)
local FoundationModule = require(Parent.Foundation)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local ScrollToTopFunction = AppPageShellModule.scrollToTop
local BackToTopClickEventFunction = DiscoveryAnalyticsModule.Events.backToTopClickEvent
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseCursorFunction = FoundationModule.Hooks.useCursor
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local CursorType = FoundationModule.Enums.CursorType
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local FFlagAppPageShellScrollToTopFocus = require(Parent.SharedFlags).FFlagAppPageShellScrollToTopFocus
local SelectionOrder: number = if FFlagAppPageShellScrollToTopFocus then 1000000 else math.huge

local function scrollBackWithFocus(Target)
	-- upvalues: TweenService (copy), GuiService (copy)
	local Tween = TweenService:Create(Target, TweenInfo.new(0.3), { CanvasPosition = Vector2.new(0, 0) })
	Tween:Play()
	Tween.Completed:Connect(function()
		-- upvalues: GuiService (upval), Target (copy)
		GuiService:Select(Target)
	end)
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseCursorFunction (copy), CursorType (copy), FFlagAppPageShellScrollToTopFocus (copy), ResponsiveModule (copy), UseLocalizationFunction (copy), ReactModule (copy), ScrollToTopFunction (copy), UserGameSettings (copy), scrollBackWithFocus (copy), BackToTopClickEventFunction (copy), SelectionOrder (copy), NormalizeFontFaceFunction (copy)
	local UseTokensResult = UseTokensFunction()
	local UseCursorResult = UseCursorFunction(CursorType.RoundedRect)
	local IsUseLastInputResultMatch = if FFlagAppPageShellScrollToTopFocus then nil else ResponsiveModule.useLastInput() == ResponsiveModule.Input.Directional
	local UseLocalizationResult = UseLocalizationFunction({ backToTop = "Feature.GamePage.Action.BackToTop" })
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), FFlagAppPageShellScrollToTopFocus (upval), ScrollToTopFunction (upval), UserGameSettings (upval), IsUseLastInputResultMatch (copy), scrollBackWithFocus (upval), BackToTopClickEventFunction (upval)
		local Current = p1.scrollingFrameRef.current
		
		if not Current then return end
		if FFlagAppPageShellScrollToTopFocus then
			ScrollToTopFunction(Current)
		elseif UserGameSettings.ReducedMotion then
			Current.CanvasPosition = Vector2.new(0, 0)
		elseif IsUseLastInputResultMatch then
			scrollBackWithFocus(Current)
		else
			Current:ScrollToTop()
		end
		BackToTopClickEventFunction(p1.pageContext)
	end, {
		p1.scrollingFrameRef,
		p1.pageContext,
		IsUseLastInputResultMatch
	})
	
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
			SelectionOrder = SelectionOrder,
			Text = UseLocalizationResult.backToTop,
			FontFace = NormalizeFontFaceFunction(UseTokensResult.Typography.BodyLarge.Font),
			TextSize = UseTokensResult.Typography.BodyLarge.FontSize,
			TextColor3 = UseTokensResult.Color.Content.Emphasis.Color3,
			TextTransparency = UseTokensResult.Color.Content.Emphasis.Transparency,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			SelectionImageObject = UseCursorResult,
			[ReactModule.Event.Activated] = UseResult
		})
	})
end