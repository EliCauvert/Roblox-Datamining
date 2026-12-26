-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 27.2ms ]]

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReactModule = require(Parent.React)
local RoactModule = require(Parent.Roact)
local ExternalEventConnection = require(Parent.RoactUtils).ExternalEventConnection
local MockableProxyServicesModule = require(Parent.MockableProxyServices)
local VerifiedBadgesModule = require(Parent.VerifiedBadges)
local WithStyleFunction = require(Parent.UIBlox).Style.withStyle
local ResponsiveModule = require(Parent.Responsive)
local FoundationModule = require(Parent.Foundation)
local IconSize = FoundationModule.Enums.IconSize
local Loading = FoundationModule.Loading
local FoundationProvider = FoundationModule.FoundationProvider
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local AutoTranslateBadgeModule = require(ProgressLoading.Components.AutoTranslateBadge)
local LoadingScreenTelemetryModule = require(ProgressLoading.LoadingScreenTelemetry)
local PolicyContainerModule = require(ProgressLoading.Components.PolicyContainer)
local ServerStatusModule = require(ProgressLoading.Components.ServerStatus)
local ServerStatusWithCountdownModule = require(ProgressLoading.Components.ServerStatusWithCountdown)
local RatingBadgeSlotModule = require(ProgressLoading.RatingDisplay.RatingBadgeSlot)
local ConstantsModule = require(ProgressLoading.Constants)
local NewLocalization = Localization.new(game:GetService("LocalizationService").RobloxLocaleId)
local QueueExperimentation = require(Parent.SocialExperiments).QueueExperimentation
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagLoadingScreenControlMilestones = SharedFlagsModule.FFlagLoadingScreenControlMilestones
local FFlagLoadingScreenRatingBadge = SharedFlagsModule.FFlagLoadingScreenRatingBadge
local ConstantsModule1 = require(ProgressLoading.LoadingScreenMilestones.Constants)
local LoadingScreenDisplayOrder = ConstantsModule.LOADING_SCREEN_DISPLAY_ORDER
local _Vector2 = Vector2.new(768, 432)
local _Color3 = Color3.fromRGB(101, 102, 104)
local Config = {
	MOBILE_PORTRAIT = { TOP = 44, BOTTOM = 44, LEFT = 24, RIGHT = 24 },
	MOBILE_LANDSCAPE = { TOP = 24, BOTTOM = 24, LEFT = 44, RIGHT = 44 },
	DESKTOP = { TOP = 24, BOTTOM = 24, LEFT = 24, RIGHT = 24 },
	CONSOLE = { TOP = 64, BOTTOM = 64, LEFT = 64, RIGHT = 64 }
}
local IsTenFootInterface = require(Parent.AppCommonLib).isTenFootInterface()
local Platform = UserInputService:GetPlatform()
local IsPlatformMatch: boolean = Platform == Enum.Platform.IOS or Platform == Enum.Platform.Android
local List = { 150, 256 }
local InputBeganConnection = nil
local A = 0
local CurrentTime = math.huge

local function getPadding(IsPortrait) --[[ Line: 101 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: IsPlatformMatch (copy), Config (copy), IsTenFootInterface (copy)
	return if IsPlatformMatch then IsPortrait and Config.MOBILE_PORTRAIT or Config.MOBILE_LANDSCAPE elseif IsTenFootInterface then Config.CONSOLE else Config.DESKTOP
end

local function lerp(Entry, Value: number) --[[ Line: 111 | Recovered 19 calls inlined by the compiler ]]
	if type(Entry) == "table" and #Entry >= 2 then
		local ClampedValue = math.clamp(Value, 0, 1)
		
		return Entry[1] * (1 - ClampedValue) + Entry[2] * ClampedValue
	else
		return 0
	end
end

local Methods = {
	FadeIn = function(A: number, _, Bindings, Callback: () -> ())
		-- upvalues: lerp (copy)
		local List = { 1, 1 }
		local List1 = { 1, 0 }
		local List2 = { 1, 0.2 }
		
		if not (A <= 0.6) then
			Bindings.iconTransparency(if type(List1) == "table" and #List1 >= 2 then List1[1] * 0 + List1[2] * 1 else 0)
			Bindings.iconSize(if type(List) == "table" and #List >= 2 then List[1] * 0 + List[2] * 1 else 0)
			Bindings.infoFrameTransparency(if type(List2) == "table" and #List2 >= 2 then List2[1] * 0 + List2[2] * 1 else 0)
			Bindings.thumbnailTransparency(if type(List1) == "table" and #List1 >= 2 then List1[1] * 0 + List1[2] * 1 else 0)
			Bindings.placeTextTransparency(if type(List1) == "table" and #List1 >= 2 then List1[1] * 0 + List1[2] * 1 else 0)
			Bindings.placeTextSize(if type(List) == "table" and #List >= 2 then List[1] * 0 + List[2] * 1 else 0)
			Bindings.creatorTextTransparency(if type(List1) == "table" and #List1 >= 2 then List1[1] * 0 + List1[2] * 1 else 0)
			Bindings.creatorTextSize(if type(List) == "table" and #List >= 2 then List[1] * 0 + List[2] * 1 else 0)
			Callback()
			
			return
		end
		local B = A / 0.6
		local IconTransparencyFunction: (any) -> () = Bindings.iconTransparency
		local LerpResult: number = lerp(List1, B)
		IconTransparencyFunction(LerpResult)
		local IconSizeFunction: (any) -> () = Bindings.iconSize
		local LerpResult1: number = lerp(List, B)
		IconSizeFunction(LerpResult1)
		local InfoFrameTransparencyFunction: (any) -> () = Bindings.infoFrameTransparency
		local LerpResult2: number = lerp(List2, B)
		InfoFrameTransparencyFunction(LerpResult2)
		local ThumbnailTransparencyFunction: (any) -> () = Bindings.thumbnailTransparency
		local LerpResult3: number = lerp(List1, B)
		ThumbnailTransparencyFunction(LerpResult3)
		local PlaceTextTransparencyFunction: (any) -> () = Bindings.placeTextTransparency
		local LerpResult4: number = lerp(List1, B)
		PlaceTextTransparencyFunction(LerpResult4)
		local PlaceTextSizeFunction: (any) -> () = Bindings.placeTextSize
		local LerpResult5: number = lerp(List, B)
		PlaceTextSizeFunction(LerpResult5)
		local CreatorTextTransparencyFunction: (any) -> () = Bindings.creatorTextTransparency
		local LerpResult6: number = lerp(List1, B)
		CreatorTextTransparencyFunction(LerpResult6)
		local CreatorTextSizeFunction: (any) -> () = Bindings.creatorTextSize
		local LerpResult7: number = lerp(List, B)
		CreatorTextSizeFunction(LerpResult7)
	end,
	FadeOut = function(p1, _, Bindings, Callback: () -> ())
		-- upvalues: ConstantsModule (copy), RunService (copy), lerp (copy)
		local LoadingScreenFadeOutSeconds = ConstantsModule.LOADING_SCREEN_FADE_OUT_SECONDS
		local List = { 1, 0.6 }
		local List1 = { 0, 1 }
		local List2 = { 0.2, 1 }
		
		if not (p1 <= LoadingScreenFadeOutSeconds) then
			RunService:SetRobloxGuiFocused(false)
			Bindings.iconTransparency(if type(List1) == "table" and #List1 >= 2 then List1[1] * 0 + List1[2] * 1 else 0)
			Bindings.iconSize(if type(List) == "table" and #List >= 2 then List[1] * 0 + List[2] * 1 else 0)
			Bindings.infoFrameTransparency(if type(List2) == "table" and #List2 >= 2 then List2[1] * 0 + List2[2] * 1 else 0)
			Bindings.thumbnailTransparency(if type(List1) == "table" and #List1 >= 2 then List1[1] * 0 + List1[2] * 1 else 0)
			Bindings.placeTextTransparency(if type(List1) == "table" and #List1 >= 2 then List1[1] * 0 + List1[2] * 1 else 0)
			Bindings.placeTextSize(if type(List) == "table" and #List >= 2 then List[1] * 0 + List[2] * 1 else 0)
			Bindings.creatorTextTransparency(if type(List1) == "table" and #List1 >= 2 then List1[1] * 0 + List1[2] * 1 else 0)
			Bindings.creatorTextSize(if type(List) == "table" and #List >= 2 then List[1] * 0 + List[2] * 1 else 0)
			Callback()
			
			return
		end
		local A = p1 / LoadingScreenFadeOutSeconds
		local IconTransparencyFunction: (any) -> () = Bindings.iconTransparency
		local LerpResult: number = lerp(List1, A)
		IconTransparencyFunction(LerpResult)
		local IconSizeFunction: (any) -> () = Bindings.iconSize
		local LerpResult1: number = lerp(List, A)
		IconSizeFunction(LerpResult1)
		local InfoFrameTransparencyFunction: (any) -> () = Bindings.infoFrameTransparency
		local LerpResult2: number = lerp(List2, A)
		InfoFrameTransparencyFunction(LerpResult2)
		local ThumbnailTransparencyFunction: (any) -> () = Bindings.thumbnailTransparency
		local LerpResult3: number = lerp(List1, A)
		ThumbnailTransparencyFunction(LerpResult3)
		local PlaceTextTransparencyFunction: (any) -> () = Bindings.placeTextTransparency
		local LerpResult4: number = lerp(List1, A)
		PlaceTextTransparencyFunction(LerpResult4)
		local PlaceTextSizeFunction: (any) -> () = Bindings.placeTextSize
		local LerpResult5: number = lerp(List, A)
		PlaceTextSizeFunction(LerpResult5)
		local CreatorTextTransparencyFunction: (any) -> () = Bindings.creatorTextTransparency
		local LerpResult6: number = lerp(List1, A)
		CreatorTextTransparencyFunction(LerpResult6)
		local CreatorTextSizeFunction: (any) -> () = Bindings.creatorTextSize
		local LerpResult7: number = lerp(List, A)
		CreatorTextSizeFunction(LerpResult7)
	end
}

local function disconnectAndCloseHealthStat() --[[ Line: 182 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: InputBeganConnection (ref), GuiService (copy)
	if InputBeganConnection then
		InputBeganConnection:disconnect()
		InputBeganConnection = nil
		GuiService:CloseStatsBasedOnInputString("ConnectionHealth")
	end
end

local LoadingScreenView = RoactModule.Component:extend("LoadingScreenView")

function LoadingScreenView.playAnimation(p1, AnimationFunction, p2, Callback)
	-- upvalues: MockableProxyServicesModule (copy)
	p1.animationStartTime = tick()
	p1.animationFunction = AnimationFunction
	
	if not p1.renderSteppedConnection then
		p1.renderSteppedConnection = MockableProxyServicesModule.RunService.RenderStepped:Connect(function()
			-- upvalues: p1 (copy), p2 (copy), Callback (copy)
			p1.animationFunction(tick() - p1.animationStartTime, p2, p1.updateBindings, function()
				-- upvalues: p1 (upval), Callback (upval)
				p1:stopAnimation()
				
				if Callback then
					Callback()
				end
			end)
		end)
	end
end

function LoadingScreenView.stopAnimation(p1)
	if p1.renderSteppedConnection then
		p1.renderSteppedConnection:Disconnect()
		p1.renderSteppedConnection = nil
	end
end

function LoadingScreenView.renderBackground(p1, p2)
	-- upvalues: RoactModule (copy), LoadingScreenDisplayOrder (copy), ExternalEventConnection (copy), RunService (copy)
	local ThumbnailScaledWidth = p1.state.thumbnailScaledWidth
	local ThumbnailScaledHeight = p1.state.thumbnailScaledHeight
	local ThumbnailPositionX = p1.state.thumbnailPositionX
	local GameThumbnailName: string = if p1.props.placeId and p1.props.placeId > 0 then ("rbxthumb://type=GameThumbnail&id=%d&w=768&h=432"):format(p1.props.placeId) else ""
	
	return RoactModule.createElement("ScreenGui", {
		IgnoreGuiInset = true,
		DisplayOrder = p1.props.displayOrder or LoadingScreenDisplayOrder,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}, {
		RoactModule.createElement("Frame", {
			Name = "BackgroundFrame",
			[RoactModule.Change.AbsoluteSize] = p1.onAbsoluteSizeChange,
			BackgroundColor3 = p2.Theme.BackgroundUIDefault.Color,
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Active = true
		}, {
			ThumbnailImage = RoactModule.createElement("ImageLabel", {
				BackgroundTransparency = 1,
				Image = GameThumbnailName,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(ThumbnailPositionX, 0.5),
				Size = UDim2.fromOffset(ThumbnailScaledWidth, ThumbnailScaledHeight),
				ImageTransparency = p1.bindings.thumbnailTransparency
			}),
			renderStepped = not p2.Settings.ReducedMotion and RoactModule.createElement(ExternalEventConnection, {
				event = RunService.RenderStepped,
				callback = p1.renderBackgroundSteppedCallback
			})
		})
	})
end

function LoadingScreenView:showConnnectionHealthDebugMenu(_)
	-- upvalues: A (ref), CurrentTime (ref), IsPlatformMatch (copy), GuiService (copy)
	if A == 0 then
		A = 1
		CurrentTime = tick()
		
		return
	end
	if IsPlatformMatch and tick() - CurrentTime <= 0.5 then
		GuiService:ShowStatsBasedOnInputString("ConnectionHealth")
	end
	A = 0
	CurrentTime = math.huge
end

function LoadingScreenView.renderPlaceIcon(p1, p2)
	-- upvalues: RoactModule (copy), _Color3 (copy), ExternalEventConnection (copy), RunService (copy), lerp (copy)
	local ShimPos = p1.state.shimPos
	local Value: number = p1.bindings.iconTransparency:getValue()
	local RbxthumbName: string = if p1.props.universeId and p1.props.universeId > 0 then ("rbxthumb://type=GameIcon&id=%d&w=256&h=256"):format(p1.props.universeId) else ""
	local ReducedMotion = p2.Settings.ReducedMotion
	local CreateElementFunction = RoactModule.createElement
	local Str = "Frame"
	local Properties = {
		Name = "IconFrame",
		BorderSizePixel = 0,
		Active = true,
		BackgroundTransparency = p1.bindings.iconTransparency,
		BackgroundColor3 = _Color3,
		Size = p1.bindings.iconSize,
		Position = UDim2.fromScale(0.5, 0),
		AnchorPoint = Vector2.new(0.5, 0.5)
	}
	local T = {}
	local NoReducedMotion = not ReducedMotion
	
	if NoReducedMotion then
		local CreateElementFunction2 = RoactModule.createElement
		local Str1 = "Frame"
		local Properties1 = {
			BackgroundTransparency = 0,
			ZIndex = 2,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(1, 1, 1)
		}
		local Config = { Corner = RoactModule.createElement("UICorner") }
		local CreateElementFunction1 = RoactModule.createElement
		local Str2 = "UIGradient"
		local Properties2 = {
			Rotation = 25,
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.5, 0.5)),
				ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(1, Color3.new(0.5, 0.5, 0.5))
			})
		}
		local NewFunction = NumberSequence.new
		local T1 = {}
		local NewFunction1 = NumberSequenceKeypoint.new
		local A = 0
		local List = { 0.7, 1 }
		local LerpResult: number = lerp(List, Value)
		local NewResult = NewFunction1(A, LerpResult)
		local NewFunction2 = NumberSequenceKeypoint.new
		local B = 0.5
		local List1 = { 0.3, 1 }
		local LerpResult1: number = lerp(List1, Value)
		local NewResult1 = NewFunction2(B, LerpResult1)
		local NewFunction3 = NumberSequenceKeypoint.new
		local C = 1
		local List2 = { 0.7, 1 }
		local LerpResult2: number = lerp(List2, Value)
		SETLIST_FALLBACK(T1, 1, NewResult, NewResult1, NewFunction3(C, LerpResult2))
		Properties2.Transparency = NewFunction(T1)
		Properties2.Offset = Vector2.new(ShimPos, 0)
		Config.Gradient = CreateElementFunction1(Str2, Properties2)
		Config.renderStepped = RoactModule.createElement(ExternalEventConnection, {
			event = RunService.RenderStepped,
			callback = p1.renderShimmerCallback
		})
		NoReducedMotion = CreateElementFunction2(Str1, Properties1, Config)
	end
	T.LoadingOverlay = NoReducedMotion
	T.GameIconImage = RoactModule.createElement("ImageLabel", {
		BackgroundTransparency = 1,
		Image = RbxthumbName,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromScale(1, 1),
		ImageTransparency = p1.bindings.iconTransparency
	}, { Corner = RoactModule.createElement("UICorner") })
	T.Corner = RoactModule.createElement("UICorner")
	
	return CreateElementFunction(Str, Properties, T)
end

function LoadingScreenView.renderInfoFrame(p1, p2)
	-- upvalues: VerifiedBadgesModule (copy), List (copy), RoactModule (copy), NormalizeFontFaceFunction (copy), IsPlatformMatch (copy)
	local ProductInfo = p1.props.productInfo
	local Name = ProductInfo and ProductInfo.Name or ""
	local Name1 = ProductInfo and ProductInfo.Creator.Name or ""
	
	if ProductInfo and ProductInfo.Creator.HasVerifiedBadge then
		Name1 = VerifiedBadgesModule.appendVerifiedBadge(Name1)
	end
	return RoactModule.createElement("Frame", {
		Name = "InfoFrame",
		BackgroundColor3 = p2.Theme.BackgroundMuted.Color,
		BackgroundTransparency = p1.bindings.infoFrameTransparency,
		BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0.5, 0.5),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromScale(0.5, 0.5),
		Size = p1.isPortrait and UDim2.fromScale(1, 0) or UDim2.fromScale(0.6, 0),
		Active = true,
		[RoactModule.Change.AbsoluteSize] = function(Frame)
			-- upvalues: p1 (copy)
			p1.updateBindings.updateInfoFrameAbsoluteSize(Frame.AbsoluteSize)
		end
	}, {
		PlaceIcon = p1:renderPlaceIcon(p2),
		TextLayoutFrame = RoactModule.createElement("Frame", {
			Name = "TextLayout",
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Active = true,
			BackgroundColor3 = p2.Theme.BackgroundMuted.Color,
			AnchorPoint = Vector2.new(0.5, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Position = UDim2.new(0.5, 0, 0, math.clamp(math.max(p1.state.absoluteSize.X, p1.state.absoluteSize.Y) / 1024 * List[1], List[1], List[2]) / 2),
			Size = UDim2.fromScale(1, 0)
		}, {
			PlaceLabel = RoactModule.createElement("TextLabel", {
				Name = "PlaceLabel",
				BackgroundTransparency = 1,
				TextScaled = false,
				TextWrapped = true,
				TextStrokeTransparency = 1,
				ZIndex = 2,
				LayoutOrder = 1,
				RichText = false,
				TextTransparency = p1.bindings.placeTextTransparency,
				Size = UDim2.fromScale(0.8, 0),
				AnchorPoint = Vector2.new(0.5, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.HeadingLarge.Font),
				TextSize = p1.bindings.placeTextSize,
				TextColor3 = p2.Theme.TextEmphasis.Color,
				Text = Name,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd
			}),
			CreatorLabel = RoactModule.createElement("TextLabel", {
				Name = "CreatorLabel",
				BackgroundTransparency = 1,
				TextWrapped = true,
				TextScaled = false,
				TextStrokeTransparency = 1,
				ZIndex = 2,
				LayoutOrder = 2,
				RichText = false,
				TextTransparency = p1.bindings.creatorTextTransparency,
				Size = UDim2.fromScale(0.6, 0),
				AnchorPoint = Vector2.new(0.5, 1),
				AutomaticSize = Enum.AutomaticSize.Y,
				FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.BodySmall.Font),
				TextSize = p1.bindings.creatorTextSize,
				TextColor3 = p2.Theme.TextDefault.Color,
				Text = Name1,
				TextXAlignment = Enum.TextXAlignment.Center,
				TextYAlignment = Enum.TextYAlignment.Center,
				TextTruncate = Enum.TextTruncate.AtEnd
			}),
			UIListLayout = RoactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, if IsPlatformMatch then 12 else 36)
			}),
			Padding = RoactModule.createElement("UIPadding", {
				PaddingTop = UDim.new(0, if IsPlatformMatch then 12 else 36),
				PaddingBottom = UDim.new(0, if IsPlatformMatch then 12 else 36)
			})
		}),
		Corner = RoactModule.createElement("UICorner")
	})
end

function LoadingScreenView.renderMain(p1, p2)
	-- upvalues: IsPlatformMatch (copy), Config (copy), IsTenFootInterface (copy), RoactModule (copy), LoadingScreenDisplayOrder (copy), Loading (copy), IconSize (copy), FFlagLoadingScreenRatingBadge (copy), getPadding (copy)
	local IsPortrait = p1.isPortrait
	local Padding = getPadding(IsPortrait)
	
	return RoactModule.createElement("ScreenGui", {
		IgnoreGuiInset = true,
		OnTopOfCoreBlur = true,
		DisplayOrder = (p1.props.displayOrder or LoadingScreenDisplayOrder) + 1,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}, {
		DarkGradient = RoactModule.createElement("Frame", {
			BackgroundTransparency = 0,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromScale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5)
		}, {
			Gradient = RoactModule.createElement("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
					ColorSequenceKeypoint.new(0.5, Color3.new(0, 0, 0)),
					ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))
				}),
				Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 1),
					NumberSequenceKeypoint.new(0.5, 1),
					NumberSequenceKeypoint.new(1, 0.5)
				})
			}),
			Spinner = p2.Settings.ReducedMotion and RoactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				ZIndex = 20,
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = Color3.new(1, 1, 1)
			}, {
				RoactModule.createElement(Loading, {
					size = IconSize.Medium,
					Position = UDim2.new(1, 0, 1, 0),
					AnchorPoint = Vector2.new(1, 1)
				})
			}),
			infoFrame = p1:renderInfoFrame(p2),
			AutoTranslate = p1:renderAutoTranslate(),
			serverFrame = if p1.isQueueTreatmentEnabled then nil else p1:renderServerFrame(p2),
			policyContainer = if p1.isQueueTreatmentEnabled then p1:renderPolicyContainer() else nil,
			serverStatusContainer = if p1.isQueueTreatmentEnabled then p1:renderServerStatus() else nil,
			ratingBadge = if FFlagLoadingScreenRatingBadge and p1.isQueueTreatmentEnabled then p1:renderRatingBadge() else nil,
			closeBtn = p1:renderCloseBtn(p2),
			gamepadCancelBtn = p1:renderGamepadCancelBtn(p2),
			Padding = RoactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, Padding.LEFT),
				PaddingRight = UDim.new(0, Padding.RIGHT),
				PaddingTop = UDim.new(0, Padding.TOP),
				PaddingBottom = UDim.new(0, Padding.BOTTOM)
			})
		})
	})
end

function LoadingScreenView.renderCloseBtn(p1, _)
	-- upvalues: ResponsiveModule (copy), RoactModule (copy)
	if p1.props.preferredInputRef.current ~= ResponsiveModule.Input.Directional and not p1.state.showCloseBtn and tick() - p1.startTime > 5 then
		p1:setState({ showCloseBtn = true })
	end
	return p1.state.showCloseBtn and RoactModule.createElement("ImageButton", {
		Name = "CloseButton",
		Image = "rbxasset://textures/loading/cancelButton.png",
		ImageTransparency = 0,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromOffset(if p1.isQueueTreatmentEnabled then 32 else 32, if p1.isQueueTreatmentEnabled then 32 else 32),
		Active = false,
		ZIndex = 10,
		[RoactModule.Event.MouseButton1Click] = function()
			-- upvalues: p1 (copy)
			if p1.props.onCloseButtonActivated then
				p1.props.onCloseButtonActivated()
			end
		end
	})
end

function LoadingScreenView.renderServerFrame(p1, p2)
	-- upvalues: IsTenFootInterface (copy), RoactModule (copy), FFlagLoadingScreenRatingBadge (copy), NormalizeFontFaceFunction (copy), NewLocalization (copy), CoreGui (copy)
	local TextSize: number = if IsTenFootInterface then 16 else 12
	local TextSize1: number = if IsTenFootInterface then 16 else 12
	
	return RoactModule.createElement("Frame", {
		Name = "ServerFrame",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = true,
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.5, 1),
		Size = UDim2.new(1, -48, 0.2, 0)
	}, {
		Layout = if FFlagLoadingScreenRatingBadge then RoactModule.createElement("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8)
		}) else nil,
		ratingBadge = if FFlagLoadingScreenRatingBadge then p1:renderRatingBadge() else nil,
		PolicyLabel = p1.props.isSubjectToChinaPolicies and RoactModule.createElement("TextLabel", {
			Name = "PolicyLabel",
			BackgroundTransparency = 1,
			TextWrapped = true,
			TextScaled = false,
			TextStrokeTransparency = 1,
			ZIndex = 2,
			Size = if FFlagLoadingScreenRatingBadge then UDim2.fromScale(1, 0) else UDim2.new(1, 0, 0, 2 * TextSize1),
			AutomaticSize = if FFlagLoadingScreenRatingBadge then Enum.AutomaticSize.Y else nil,
			LayoutOrder = if FFlagLoadingScreenRatingBadge then 1 else nil,
			Position = UDim2.new(0, 0, 1, -4 * TextSize - 2 * TextSize1),
			FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.CaptionSmall.Font),
			TextSize = TextSize1,
			TextColor3 = p2.Theme.TextDefault.Color,
			Text = NewLocalization:Format("Authentication.Login.WeChat.AntiAddictionText"),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center
		}),
		JoinServerLabel = RoactModule.createElement("TextLabel", {
			Name = "JoinText",
			BackgroundTransparency = 1,
			Size = if FFlagLoadingScreenRatingBadge then UDim2.fromScale(1, 0) else UDim2.new(1, 0, 0, 4 * TextSize),
			AutomaticSize = if FFlagLoadingScreenRatingBadge then Enum.AutomaticSize.Y else nil,
			LayoutOrder = if FFlagLoadingScreenRatingBadge then 3 else nil,
			Position = UDim2.new(0, 0, 1, -2 * TextSize),
			FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.CaptionSmall.Font),
			TextSize = TextSize,
			TextWrapped = true,
			TextScaled = false,
			TextColor3 = p2.Theme.TextDefault.Color,
			TextStrokeTransparency = 1,
			Text = p1.state.serverStatusText,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = 2,
			RootLocalizationTable = CoreGui:FindFirstChild("CoreScriptLocalization"),
			[RoactModule.Event.InputBegan] = if p1.props.isSubjectToChinaPolicies then nil else p1.showConnnectionHealthDebugMenu or nil
		})
	})
end

function LoadingScreenView.renderGamepadCancelBtn(p1, p2)
	-- upvalues: ResponsiveModule (copy), RoactModule (copy), NormalizeFontFaceFunction (copy), NewLocalization (copy)
	return p1.props.preferredInputRef.current == ResponsiveModule.Input.Directional and (not p1.state.gamepadCancelPressed and RoactModule.createElement("Frame", {
		Name = "GamepadCancelFrame",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Active = true,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.fromOffset(150, 48)
	}, {
		CancelIcon = RoactModule.createElement("ImageLabel", {
			Name = "GamepadCancel",
			Image = "rbxasset://textures/ui/Controls/DesignSystem/ButtonB@2x.png",
			BackgroundTransparency = 1,
			Active = false,
			ZIndex = 10,
			LayoutOrder = 0,
			Size = UDim2.fromOffset(24, 24)
		}),
		CancelLabel = RoactModule.createElement("TextLabel", {
			Name = "CancelText",
			BackgroundTransparency = 1,
			TextSize = 24,
			TextWrapped = true,
			TextStrokeTransparency = 1,
			ZIndex = 2,
			LayoutOrder = 1,
			Size = UDim2.fromScale(1, 1),
			FontFace = NormalizeFontFaceFunction(p2.Tokens.Typography.TitleLarge.Font),
			TextColor3 = p2.Theme.TextEmphasis.Color,
			Text = NewLocalization:Format("CoreScripts.TopBar.Back"),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center
		}),
		UIListLayout = RoactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 5)
		})
	}))
end

function LoadingScreenView.init(p1)
	-- upvalues: _Vector2 (copy), IsTenFootInterface (copy), QueueExperimentation (copy), RoactModule (copy), List (copy), IsPlatformMatch (copy), GuiService (copy), ContextActionService (copy)
	p1.thumbnailMoveSpd = 0.05
	p1.fadeinComplete = false
	p1.isPortrait = false
	p1.startTime = tick()
	p1.fadeOutTriggered = false
	p1.numberOfTaps = 0
	p1.lastTapTime = math.huge
	p1:setState({
		visible = true,
		thumbnailPositionX = 0.5,
		shimPos = 0,
		serverStatusText = "",
		showCloseBtn = false,
		gamepadCancelPressed = false,
		absoluteSize = Vector2.new(0, 0),
		thumbnailScaledWidth = _Vector2.x,
		thumbnailScaledHeight = _Vector2.y,
		showTenFootCancelBtn = IsTenFootInterface
	})
	p1.isQueueTreatmentEnabled = if QueueExperimentation.getIsJoinNewServerButtonEnabled() then p1.props.placeId > 0 else QueueExperimentation.getIsAutoJoinNewServerEnabled() and p1.props.placeId > 0
	
	function p1.onAbsoluteSizeChange(Frame: Frame)
		-- upvalues: p1 (copy)
		p1:setState({ absoluteSize = Frame.AbsoluteSize })
		p1.isPortrait = Frame.AbsoluteSize.X < Frame.AbsoluteSize.Y
		p1.updateBindings.iconSize(1)
	end
	
	local Binding, Binding2 = RoactModule.createBinding(1)
	local Binding1, Binding2_1 = RoactModule.createBinding(1)
	local Binding3, Binding2_2 = RoactModule.createBinding(0)
	local Binding4, Binding2_3 = RoactModule.createBinding(1)
	local Binding5, Binding2_4 = RoactModule.createBinding(0)
	local Binding6, Binding2_5 = RoactModule.createBinding(1)
	local Binding7, Binding2_6 = RoactModule.createBinding(0)
	local Binding8, Binding2_7 = RoactModule.createBinding(1)
	local Binding9, Binding2_8 = RoactModule.createBinding(Vector2.new(0, 0))
	p1.bindings = {
		thumbnailTransparency = Binding,
		iconTransparency = Binding1,
		iconSize = Binding3:map(function(Scale): UDim2
			-- upvalues: p1 (copy), List (upval)
			local ClampedValue = math.clamp(math.max(p1.state.absoluteSize.X, p1.state.absoluteSize.Y) / 1024 * List[1], List[1], List[2])
			
			return UDim2.fromOffset(ClampedValue * Scale, ClampedValue * Scale)
		end),
		placeTextTransparency = Binding4,
		placeTextSize = Binding5:map(function(Scale)
			-- upvalues: IsPlatformMatch (upval)
			return (if IsPlatformMatch then 20 else 36) * Scale
		end),
		creatorTextTransparency = Binding6,
		creatorTextSize = Binding7:map(function(Scale: number): number
			return 20 * Scale
		end),
		infoFrameTransparency = Binding8,
		infoFrameAbsoluteSize = Binding9
	}
	p1.updateBindings = {
		thumbnailTransparency = Binding2,
		iconTransparency = Binding2_1,
		iconSize = Binding2_2,
		placeTextTransparency = Binding2_3,
		placeTextSize = Binding2_4,
		creatorTextTransparency = Binding2_5,
		creatorTextSize = Binding2_6,
		infoFrameTransparency = Binding2_7,
		updateInfoFrameAbsoluteSize = Binding2_8
	}
	
	function p1.renderBackgroundSteppedCallback(Scale)
		-- upvalues: p1 (copy), _Vector2 (upval)
		local AbsoluteSize = p1.state.absoluteSize
		local ScaledX = AbsoluteSize.x * 1.5
		local ScaledScaledX = ScaledX / _Vector2.x * _Vector2.y
		
		if ScaledScaledX < AbsoluteSize.y then
			ScaledX = AbsoluteSize.y / _Vector2.y * _Vector2.x
			ScaledScaledX = AbsoluteSize.y
		end
		local ScaledXRatio = ScaledX / AbsoluteSize.x / 2
		local Largest = math.max(ScaledXRatio, 1 - ScaledXRatio)
		local Smallest = math.min(ScaledXRatio, 1 - ScaledXRatio)
		local NewThumbnailPositionX = p1.state.thumbnailPositionX + p1.thumbnailMoveSpd * Scale
		
		if Largest <= NewThumbnailPositionX or NewThumbnailPositionX <= Smallest then
			p1.thumbnailMoveSpd = -p1.thumbnailMoveSpd
			NewThumbnailPositionX = math.clamp(NewThumbnailPositionX, Smallest, Largest)
		end
		p1:setState({
			thumbnailPositionX = NewThumbnailPositionX,
			thumbnailScaledHeight = ScaledScaledX,
			thumbnailScaledWidth = ScaledX
		})
	end
	
	function p1.renderShimmerCallback(Scale: number)
		-- upvalues: p1 (copy)
		local NewShimPos = p1.state.shimPos + Scale * 1
		
		if NewShimPos > 1 then
			NewShimPos = -1
		end
		p1:setState({ shimPos = NewShimPos })
	end
	
	if GuiService:GetUiMessage() ~= "" then
		p1:setState({ serverStatusText = GuiService:GetUiMessage() })
	end
	GuiService.UiMessageChanged:Connect(function(MsgType, ServerStatusText)
		-- upvalues: p1 (copy)
		if MsgType == Enum.UiMessageType.UiMessageInfo then
			p1:setState({ serverStatusText = ServerStatusText })
		end
	end)
	local Flag = false
	ContextActionService:BindCoreAction("CancelGameLoad", function(_, UserInputState, _)
		-- upvalues: Flag (ref), p1 (copy), ContextActionService (upval)
		if UserInputState == Enum.UserInputState.Begin then
			Flag = true
			
			return
		end
		if UserInputState == Enum.UserInputState.End and Flag then
			p1:setState({ showTenFootCancelBtn = false })
			p1:setState({ gamepadCancelPressed = true })
			ContextActionService:UnbindCoreAction("CancelGameLoad")
			
			if p1.props.onGamepadCancel then
				p1.props.onGamepadCancel()
			end
		end
	end, false, Enum.KeyCode.ButtonB)
end

function LoadingScreenView.renderAutoTranslate(p1)
	-- upvalues: LoadingScreenTelemetryModule (copy), RoactModule (copy), AutoTranslateBadgeModule (copy)
	if p1.props.universeId <= 0 then
		LoadingScreenTelemetryModule.countAutoTranslateZeroUniverseId()
		
		return nil
	else
		return RoactModule.createElement(AutoTranslateBadgeModule, {
			universeId = p1.props.universeId,
			positionBinding = p1.bindings.infoFrameAbsoluteSize,
			transparencyBinding = p1.bindings.infoFrameTransparency
		})
	end
end

function LoadingScreenView.renderRatingBadge(p1)
	-- upvalues: ReactModule (copy), RatingBadgeSlotModule (copy)
	if p1.props.ratingDisplay then
		return ReactModule.createElement(RatingBadgeSlotModule, {
			variant = "Card",
			ratingDisplay = p1.props.ratingDisplay,
			AnchorPoint = if p1.isQueueTreatmentEnabled then Vector2.new(0.5, 1) else nil,
			Position = if p1.isQueueTreatmentEnabled then UDim2.fromScale(0.5, 0.8) else nil,
			LayoutOrder = if p1.isQueueTreatmentEnabled then nil else 2
		})
	else
		return nil
	end
end

function LoadingScreenView.renderPolicyContainer(p1)
	-- upvalues: ReactModule (copy), PolicyContainerModule (copy)
	if p1.props.isSubjectToChinaPolicies then
		return ReactModule.createElement(PolicyContainerModule, { position = UDim2.new(0, 0, 0, 32) })
	else
		return nil
	end
end

function LoadingScreenView.renderServerStatus(p1)
	-- upvalues: QueueExperimentation (copy), RoactModule (copy), ServerStatusWithCountdownModule (copy), ServerStatusModule (copy)
	if QueueExperimentation.getIsAutoJoinNewServerEnabled() then
		return RoactModule.createElement(ServerStatusWithCountdownModule, {
			anchorPoint = Vector2.new(0.5, 1),
			isSubjectToChinaPolicies = p1.props.isSubjectToChinaPolicies,
			placeId = p1.props.placeId,
			position = UDim2.fromScale(0.5, 1),
			size = UDim2.fromScale(1, 0.2),
			universeId = p1.props.universeId
		})
	elseif QueueExperimentation.getIsJoinNewServerButtonEnabled() then
		return RoactModule.createElement(ServerStatusModule, {
			anchorPoint = Vector2.new(0.5, 1),
			isSubjectToChinaPolicies = p1.props.isSubjectToChinaPolicies,
			placeId = p1.props.placeId,
			position = UDim2.fromScale(0.5, 1),
			size = UDim2.fromScale(1, 0.2),
			universeId = p1.props.universeId
		})
	else
		return nil
	end
end

function LoadingScreenView.renderMainWithProviders(p1, p2)
	-- upvalues: RoactModule (copy), FoundationProvider (copy), FoundationModule (copy), LocalizationProvider (copy), NewLocalization (copy)
	return RoactModule.createElement(FoundationProvider, { theme = FoundationModule.Enums.Theme.Dark }, {
		RoactModule.createElement(LocalizationProvider, { localization = NewLocalization }, p1:renderMain(p2))
	})
end

function LoadingScreenView.render(p1)
	-- upvalues: WithStyleFunction (copy), RoactModule (copy)
	return WithStyleFunction(function(p2)
		-- upvalues: p1 (copy), RoactModule (upval)
		return p1.state.visible and RoactModule.createElement("Folder", {}, {
			BackgroundScreen = p1:renderBackground(p2),
			MainScreen = p1:renderMainWithProviders(p2)
		})
	end)
end

function LoadingScreenView:willUpdate(_, _) end

function LoadingScreenView.maybeStartFadeOut(p1)
	-- upvalues: IsTenFootInterface (copy), ContextActionService (copy), Methods (copy), FFlagLoadingScreenControlMilestones (copy), ConstantsModule1 (copy)
	if p1.props.shouldStartFadeOut and not p1.fadeOutTriggered then
		p1.fadeOutTriggered = true
		
		if IsTenFootInterface then
			ContextActionService:UnbindCoreAction("CancelGameLoad")
		end
		task.spawn(function()
			-- upvalues: p1 (copy), Methods (upval), FFlagLoadingScreenControlMilestones (upval), ConstantsModule1 (upval)
			while not p1.fadeinComplete do
				wait()
			end
			p1:stopAnimation()
			p1:playAnimation(Methods.FadeOut, {}, function()
				-- upvalues: FFlagLoadingScreenControlMilestones (upval), p1 (upval), ConstantsModule1 (upval)
				if FFlagLoadingScreenControlMilestones and p1.props.milestones then
					p1.props.milestones.record(ConstantsModule1.Milestone.ScreenHidden)
				end
				p1:setState({ visible = false })
			end)
		end)
	end
end

function LoadingScreenView.didUpdate(p2, _, _)
	p2:maybeStartFadeOut()
end

function LoadingScreenView.didMount(p2)
	-- upvalues: FFlagLoadingScreenControlMilestones (copy), ConstantsModule1 (copy), RunService (copy), Methods (copy)
	if FFlagLoadingScreenControlMilestones and p2.props.milestones then
		p2.props.milestones.record(ConstantsModule1.Milestone.ScreenVisible)
	end
	if p2.props.manageRobloxGuiFocus then
		RunService:SetRobloxGuiFocused(true)
	end
	p2:playAnimation(Methods.FadeIn, {}, function()
		-- upvalues: p2 (copy)
		p2.fadeinComplete = true
	end)
	p2:maybeStartFadeOut()
end

function LoadingScreenView.willUnmount(p2)
	-- upvalues: FFlagLoadingScreenControlMilestones (copy), ConstantsModule1 (copy), ContextActionService (copy), RunService (copy), InputBeganConnection (ref), UserInputService (copy), GuiService (copy), disconnectAndCloseHealthStat (copy)
	if FFlagLoadingScreenControlMilestones and p2.props.milestones then
		p2.props.milestones.abort(ConstantsModule1.AbortReason.Unmounted)
	end
	ContextActionService:UnbindCoreAction("CancelGameLoad")
	
	if p2.props.manageRobloxGuiFocus then
		RunService:SetRobloxGuiFocused(false)
	end
	if not InputBeganConnection then
		InputBeganConnection = UserInputService.InputBegan:Connect(function()
			-- upvalues: InputBeganConnection (upval), GuiService (upval), disconnectAndCloseHealthStat (upval)
			disconnectAndCloseHealthStat()
		end)
	end
end

return LoadingScreenView