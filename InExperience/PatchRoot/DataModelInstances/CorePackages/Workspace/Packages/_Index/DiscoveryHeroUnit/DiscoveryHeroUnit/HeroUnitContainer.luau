local DiscoveryHeroUnit = script:FindFirstAncestor("DiscoveryHeroUnit")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = DiscoveryHeroUnit.Parent
local ArgCheckModule = require(Parent.ArgCheck)
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Image = FoundationModule.Image
local ReactModule = require(Parent.React)
local ResponsiveModule = require(Parent.Responsive)
local HeroImagesModule = require(DiscoveryHeroUnit.HeroImages)
local HeroNarrowLayout = require(DiscoveryHeroUnit.HeroUnitTypes).HeroNarrowLayout
local CollectionViewsModule = require(Parent.CollectionViews)
local CollectionHeader = CollectionViewsModule.CollectionHeader
local MaybeForceDarkThemeFunction = CollectionViewsModule.maybeForceDarkTheme
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLuaAppEnableHeroUnitV2 = SharedFlagsModule.FFlagLuaAppEnableHeroUnitV2
local FFlagLuaAppHomePageFirstImageLoadObserver = SharedFlagsModule.FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagLuaAppHeroUnitAdsRefresh = SharedFlagsModule.FFlagLuaAppHeroUnitAdsRefresh
local FFlagLuaAppHeroUnitStyleRefresh = SharedFlagsModule.FFlagLuaAppHeroUnitStyleRefresh
local config = { Compact = 0.5625, Square = 1, Tall = 1.25 }
local config1 = { Transparency = 0, Color3 = Color3.new(1, 1, 1) }

local function _(p1, p2)
	return p1 * p2.Stroke.Standard
end

local function useHeroConfiguration(p1, Tokens)
	-- upvalues: ResponsiveModule (copy), HeroNarrowLayout (copy), config (copy), FFlagLuaAppHeroUnitStyleRefresh (copy), FFlagLuaAppEnableHeroUnitV2 (copy), CryoModule (copy), UserGameSettings (copy)
	local UseResponsiveResult = ResponsiveModule.useResponsive({
		{ Key = "Small", maxWidth = 413 },
		{ Key = "Medium", maxWidth = 600 }
	})
	local AspectRatio = nil
	local ScaledStandard = nil
	local Large = nil
	local HeadingSmall = nil
	local BodyMedium = nil
	local NoSubtitle = nil
	local Large1 = nil
	local TitleImageHeightPercentage = nil
	
	if UseResponsiveResult == "Small" or UseResponsiveResult == "Medium" then
		local NarrowLayout = p1.narrowLayout or HeroNarrowLayout.Compact
		AspectRatio = config[NarrowLayout] or config[HeroNarrowLayout.Compact]
		HeadingSmall = if FFlagLuaAppHeroUnitStyleRefresh then Tokens.Typography.HeadingSmall elseif UseResponsiveResult == "Small" then Tokens.Typography.HeadingMedium else Tokens.Typography.HeadingLarge
		BodyMedium = Tokens.Typography.BodyMedium
		NoSubtitle = if FFlagLuaAppHeroUnitStyleRefresh then p1.subtitle == nil else p1.titleImage == nil and NarrowLayout == HeroNarrowLayout.Compact or p1.subtitle == nil
		Large = Tokens.Padding.Large
		Large1 = Tokens.Gap.Large
		TitleImageHeightPercentage = if FFlagLuaAppEnableHeroUnitV2 then if p1.titleImageAspectRatio == 1 then 0.26 else 0.16 else 0.25
	else
		ScaledStandard = 336 * Tokens.Stroke.Standard
		HeadingSmall = if FFlagLuaAppHeroUnitStyleRefresh then Tokens.Typography.HeadingLarge else Tokens.Typography.DisplaySmall
		BodyMedium = if FFlagLuaAppHeroUnitStyleRefresh then Tokens.Typography.BodyMedium else Tokens.Typography.BodyLarge
		NoSubtitle = p1.subtitle == nil
		Large = Tokens.Padding.XLarge
		Large1 = Tokens.Gap.XXLarge
		TitleImageHeightPercentage = if FFlagLuaAppEnableHeroUnitV2 then if p1.titleImageAspectRatio == 1 then 0.3 else 0.2 else 0.3
	end
	local GradientHeightPercent = nil
	local GradientWidthPercent = nil
	if p1.gradient == nil then
		GradientHeightPercent = 0.5
		GradientWidthPercent = 1
	elseif p1.gradient.degree == 270 then
		GradientHeightPercent = 0.5
		GradientWidthPercent = 1
	elseif p1.gradient.degree == 0 then
		GradientHeightPercent = 1
		GradientWidthPercent = 0.5
	else
		GradientHeightPercent = 0.5
		GradientWidthPercent = 1
	end
	return CryoModule.Dictionary.join({
		foregroundAspectRatio = 1,
		sideMargin = 0,
		titleImageAspectRatio = 3,
		cornerRadius = Tokens.Radius.Medium,
		titleTypography = HeadingSmall,
		subtitleTypography = BodyMedium,
		aspectRatio = AspectRatio,
		backgroundImageFrameHeight = ScaledStandard,
		hideSubtitle = NoSubtitle,
		foregroundOverflow = Large1,
		backgroundOverflow = 50 * Tokens.Stroke.Standard,
		gradientWidthPercent = GradientWidthPercent,
		gradientHeightPercent = GradientHeightPercent,
		contentPadding = Large,
		enableBackgroundAnimation = not UserGameSettings.ReducedMotion,
		enableForegroundAnimation = not UserGameSettings.ReducedMotion,
		titleImageHeightPercentage = TitleImageHeightPercentage,
		minCardHeight = 262 * Tokens.Stroke.Standard
	}, p1)
end

local function withForegroundStyleScope(HeroForeground)
	-- upvalues: FFlagLuaAppHeroUnitAdsRefresh (copy), ReactModule (copy)
	return if FFlagLuaAppHeroUnitAdsRefresh then ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 2,
		Size = UDim2.fromScale(1, 1)
	}, { HeroForeground = HeroForeground }) else HeroForeground
end

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), FFlagLuaAppHeroUnitAdsRefresh (copy), UseTokensFunction (copy), useHeroConfiguration (copy), FFlagLuaAppEnableHeroUnitV2 (copy), ArgCheckModule (copy), Image (copy), FFlagLuaAppHomePageFirstImageLoadObserver (copy), CollectionHeader (copy), FFlagLuaAppHeroUnitStyleRefresh (copy), config1 (copy), HeroImagesModule (copy), UserGameSettings (copy), withForegroundStyleScope (copy), MaybeForceDarkThemeFunction (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseRefResult = if FFlagLuaAppHeroUnitAdsRefresh then ReactModule.useRef(nil) else nil
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (ref), UseBindingResult2 (copy)
		if UseRefResult then
			UseRefResult.current = Current
		end
		if Current then
			UseBindingResult2(Current.AbsoluteSize.X)
		end
	end, {})
	local UseTokensResult = UseTokensFunction()
	local IsSelected = nil
	local UseStateResult2 = nil
	local UseResult1 = nil
	local UseResult2 = nil
	local UseResult3 = nil
	local UseResult4 = nil
	local UseResult5 = nil
	
	if FFlagLuaAppHeroUnitAdsRefresh then
		IsSelected, UseStateResult2 = ReactModule.useState(false)
		UseResult1 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (ref)
			UseStateResult2(true)
		end, {})
		UseResult2 = ReactModule.useCallback(function()
			-- upvalues: UseStateResult2 (ref)
			UseStateResult2(false)
		end, {})
		local UseRefResult1 = ReactModule.useRef(false)
		UseResult4 = ReactModule.useCallback(function()
			-- upvalues: UseRefResult1 (copy)
			UseRefResult1.current = false
		end, {})
		local OnTouchLongPressFunction = p1.onTouchLongPress
		UseResult3 = ReactModule.useCallback(function()
			-- upvalues: OnTouchLongPressFunction (copy), UseRefResult1 (copy)
			if OnTouchLongPressFunction then
				UseRefResult1.current = true
				
				if UseRefResult1.current == false then
					OnTouchLongPressFunction()
				end
			end
		end, { OnTouchLongPressFunction })
		local OnActivatedFunction = p1.onActivated
		UseResult5 = ReactModule.useCallback(function(...)
			-- upvalues: UseRefResult1 (copy), OnActivatedFunction (copy)
			if UseRefResult1.current then
				UseRefResult1.current = false
				
				return
			end
			if OnActivatedFunction then
				OnActivatedFunction(...)
			end
		end, { OnActivatedFunction })
	end
	local UseHeroConfigurationResult = useHeroConfiguration(p1, UseTokensResult)
	local NewBackgroundImageFrameHeight = nil
	NewBackgroundImageFrameHeight = if UseHeroConfigurationResult.backgroundImageFrameHeight and UseHeroConfigurationResult.foregroundOverflow then UseHeroConfigurationResult.backgroundImageFrameHeight + UseHeroConfigurationResult.foregroundOverflow else UseHeroConfigurationResult.backgroundImageFrameHeight
	
	if FFlagLuaAppEnableHeroUnitV2 then
		assert(UseHeroConfigurationResult.minCardHeight ~= nil, "minCardHeight is required")
		assert(UseHeroConfigurationResult.titleImageAspectRatio ~= nil, "titleImageAspectRatio is required")
	end
	local UseResult6 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), ArgCheckModule (upval), ReactModule (upval), Image (upval), UseBindingResult (copy), NewBackgroundImageFrameHeight (ref), UseHeroConfigurationResult (copy), FFlagLuaAppHomePageFirstImageLoadObserver (upval)
		if p1.titleImage then
			return ReactModule.createElement(Image, {
				ZIndex = 0,
				Image = p1.titleImage,
				Size = UseBindingResult:map(function(XOffset): UDim2
					-- upvalues: NewBackgroundImageFrameHeight (upval), UseHeroConfigurationResult (upval)
					return UDim2.new(0, XOffset, 0, (if UseHeroConfigurationResult.aspectRatio then math.max(UseHeroConfigurationResult.minCardHeight, XOffset * UseHeroConfigurationResult.aspectRatio + UseHeroConfigurationResult.foregroundOverflow) else NewBackgroundImageFrameHeight) * UseHeroConfigurationResult.titleImageHeightPercentage)
				end),
				aspectRatio = UseHeroConfigurationResult.titleImageAspectRatio,
				Position = UDim2.new(0, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				tag = if FFlagLuaAppHomePageFirstImageLoadObserver then "observed-image" else nil
			})
		else
			ArgCheckModule.assert(false, "The path should never be called")
			
			return ReactModule.createElement(ReactModule.Fragment)
		end
	end, {
		UseBindingResult, NewBackgroundImageFrameHeight, p1.titleImage,
		UseHeroConfigurationResult.titleImageAspectRatio,
		UseHeroConfigurationResult.minCardHeight,
		UseHeroConfigurationResult.aspectRatio,
		UseHeroConfigurationResult.foregroundOverflow,
		UseHeroConfigurationResult.titleImageHeightPercentage
	})
	local HeaderComponent = p1.headerComponent or ReactModule.createElement(CollectionHeader, {
		LayoutOrder = 0,
		hideButton = true,
		forceUpdatedHeader = true,
		AutomaticSize = Enum.AutomaticSize.Y,
		title = if FFlagLuaAppEnableHeroUnitV2 then p1.title elseif p1.titleImage then UseResult6 else p1.title,
		AnchorPoint = if FFlagLuaAppHeroUnitStyleRefresh then nil else Vector2.new(0, 0.5),
		subtitle = if UseHeroConfigurationResult.hideSubtitle then nil else p1.subtitle,
		titleColor = if FFlagLuaAppHeroUnitStyleRefresh then UseTokensResult.DarkMode.Content.Emphasis else config1,
		subtitleColor = if FFlagLuaAppHeroUnitStyleRefresh then UseTokensResult.DarkMode.Content.Emphasis else config1,
		titleTypography = UseHeroConfigurationResult.titleTypography,
		subtitleTypography = UseHeroConfigurationResult.subtitleTypography,
		Position = if FFlagLuaAppHeroUnitStyleRefresh then nil else UDim2.new(0, 0, 0.5, 0)
	})
	
	return ReactModule.createElement("TextButton", {
		ref = UseResult,
		[ReactModule.Change.AbsoluteSize] = UseResult,
		Position = UDim2.new(0, UseHeroConfigurationResult.sideMargin, 0, 0),
		Size = if UseHeroConfigurationResult.aspectRatio then UseBindingResult:map(function(p2): UDim2
			-- upvalues: UseHeroConfigurationResult (copy)
			return UDim2.new(1, -2 * UseHeroConfigurationResult.sideMargin, 0, (math.max(UseHeroConfigurationResult.minCardHeight, p2 * UseHeroConfigurationResult.aspectRatio + UseHeroConfigurationResult.foregroundOverflow)))
		end) else UDim2.new(1, -2 * UseHeroConfigurationResult.sideMargin, 0, NewBackgroundImageFrameHeight),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Text = "",
		[ReactModule.Event.Activated] = if FFlagLuaAppHeroUnitAdsRefresh then UseResult5 else p1.onActivated,
		[ReactModule.Event.TouchLongPress] = UseResult3,
		[ReactModule.Event.SelectionGained] = UseResult1,
		[ReactModule.Event.SelectionLost] = UseResult2,
		[ReactModule.Change.GuiState] = UseResult4,
		SelectionOrder = p1.SelectionOrder,
		[ReactModule.Tag] = if p1.testId then `data-testid={p1.testId}` else nil
	}, {
		HeroBackground = p1.backgroundComponent or ReactModule.createElement(HeroImagesModule, {
			ZIndex = 0,
			Size = UDim2.new(1, 0, 1, 0),
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			verticalScrollingFrameRef = p1.verticalScrollingFrameRef,
			foregroundImage = p1.foregroundImage,
			backgroundImage = p1.backgroundImage,
			foregroundAspectRatio = UseHeroConfigurationResult.foregroundAspectRatio,
			foregroundOverflow = UseHeroConfigurationResult.foregroundOverflow,
			backgroundOverflow = UseHeroConfigurationResult.backgroundOverflow,
			cornerRadius = UseHeroConfigurationResult.cornerRadius,
			enableBackgroundAnimation = UseHeroConfigurationResult.enableBackgroundAnimation and not UserGameSettings.ReducedMotion,
			enableForegroundAnimation = UseHeroConfigurationResult.enableForegroundAnimation and not UserGameSettings.ReducedMotion,
			gradient = UseHeroConfigurationResult.gradient,
			gradientHeightPercent = UseHeroConfigurationResult.gradientHeightPercent,
			gradientWidthPercent = UseHeroConfigurationResult.gradientWidthPercent,
			tokens = UseTokensResult
		}),
		HeroForeground = withForegroundStyleScope(MaybeForceDarkThemeFunction(ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 2,
			Size = UDim2.new(1, 0, 1, -UseHeroConfigurationResult.foregroundOverflow),
			Position = UDim2.new(0, 0, 0, UseHeroConfigurationResult.foregroundOverflow)
		}, {
			UIPadding = ReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, UseHeroConfigurationResult.contentPadding),
				PaddingRight = UDim.new(0, UseHeroConfigurationResult.contentPadding),
				PaddingTop = UDim.new(0, UseHeroConfigurationResult.contentPadding),
				PaddingBottom = UDim.new(0, UseHeroConfigurationResult.contentPadding)
			}),
			HeroLogo = if FFlagLuaAppEnableHeroUnitV2 and p1.titleImage then ReactModule.createElement(Image, {
				Image = p1.titleImage,
				Size = UseBindingResult:map(function(XOffset): UDim2
					-- upvalues: NewBackgroundImageFrameHeight (ref), UseHeroConfigurationResult (copy)
					return UDim2.new(0, XOffset, 0, (if UseHeroConfigurationResult.aspectRatio then math.max(UseHeroConfigurationResult.minCardHeight, XOffset * UseHeroConfigurationResult.aspectRatio + UseHeroConfigurationResult.foregroundOverflow) else NewBackgroundImageFrameHeight or 0) * UseHeroConfigurationResult.titleImageHeightPercentage)
				end),
				aspectRatio = UseHeroConfigurationResult.titleImageAspectRatio,
				Position = UDim2.new(1, 0, 0, 0),
				AnchorPoint = Vector2.new(1, 0)
			}) else nil,
			HeroHeaderFrame = if FFlagLuaAppHeroUnitStyleRefresh then nil else ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Position = UDim2.new(0, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5)
			}, { HeroHeader = HeaderComponent }),
			HeroBottomRowFrame = if FFlagLuaAppHeroUnitStyleRefresh then nil else ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Position = UDim2.new(0, 0, 1, 0),
				AnchorPoint = Vector2.new(0, 1)
			}, { HeroBottomRow = p1.bottomRowComponent }),
			HeroContentFrame = if FFlagLuaAppHeroUnitStyleRefresh then ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 1)
			}, {
				UIListLayout = ReactModule.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Bottom,
					Padding = UDim.new(0, UseTokensResult.Gap.XXLarge)
				}),
				HeroHeaderFrame = ReactModule.createElement("Frame", {
					LayoutOrder = 1,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}, { HeroHeader = HeaderComponent }),
				HeroBottomRowFrame = if p1.bottomRowComponent then ReactModule.createElement("Frame", {
					LayoutOrder = 2,
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y
				}, { HeroBottomRow = p1.bottomRowComponent }) else nil
			}) else nil,
			HeroOverlay = p1.overlayComponent
		}), true)),
		HeroOverflowMenuFrame = if FFlagLuaAppHeroUnitAdsRefresh and p1.renderOverflowMenu then ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 3,
			Size = UDim2.new(1, 0, 1, -UseHeroConfigurationResult.foregroundOverflow),
			Position = UDim2.new(0, 0, 0, UseHeroConfigurationResult.foregroundOverflow)
		}, {
			HeroOverflowMenu = p1.renderOverflowMenu({
				isSelected = IsSelected,
				parentRef = UseRefResult,
				contentPadding = UseHeroConfigurationResult.contentPadding
			})
		}) else nil
	})
end)