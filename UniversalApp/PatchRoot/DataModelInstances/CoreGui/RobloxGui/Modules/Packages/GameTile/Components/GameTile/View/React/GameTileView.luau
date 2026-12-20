local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TileHoverShadowModule = require(script.Parent.TileHoverShadow)
local ZoomAnimatedFrameModule = require(script.Parent.ZoomAnimatedFrame)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactResult = require(Parent.Tile.Components.Tile).react()
local GameTileFooterModule = require(script.Parent.GameTileFooter)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedFoundationHooksReactModule (copy), Parent (copy), TypedReactModule (copy), Components (copy), GameTileFooterModule (copy), FoundationModule (copy), ReactResult (copy), ZoomAnimatedFrameModule (copy), TileHoverShadowModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.content)
	local UseTokensResult = TypedFoundationHooksReactModule.useTokens()
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.isHovered)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.hoverStep)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.isHidden)
	local CtaButtonComponent = p1.ctaButtonComponent
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.playButton)
	
	if CtaButtonComponent == nil and UseViewModelModuleResultResult4 ~= nil then
		CtaButtonComponent = TypedReactModule.createElement(require(Parent.GamePlayButton.Components.PlayButton).react(), { viewModel = UseViewModelModuleResultResult4 })
	end
	local function renderHoverState(Offset: number, BackgroundColor3, Offset1)
		-- upvalues: UseViewModelModuleResultResult (copy), TypedReactModule (upval), ViewModel (copy), UseViewModelModuleResult (copy), CtaButtonComponent (ref)
		return if UseViewModelModuleResultResult.enableLegacyHoverState then TypedReactModule.createElement("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			Position = UDim2.new(0, -Offset, 0, -Offset),
			Size = UDim2.new(1, Offset * 2, 0, 0),
			BackgroundColor3 = BackgroundColor3,
			BorderSizePixel = 0,
			BackgroundTransparency = 0,
			[TypedReactModule.Event.MouseEnter] = ViewModel.onMouseEnter,
			[TypedReactModule.Event.MouseLeave] = ViewModel.onMouseLeave,
			ref = UseViewModelModuleResult(ViewModel.attachHoverCta)
		}, {
			UIListLayout = TypedReactModule.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalFlex = Enum.UIFlexAlignment.Fill
			}),
			UIPadding = TypedReactModule.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, Offset),
				PaddingRight = UDim.new(0, Offset),
				PaddingBottom = UDim.new(0, Offset),
				PaddingTop = UDim.new(0, Offset * 2)
			}),
			UICorner = TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, Offset1) }),
			ctaButtonComponent = CtaButtonComponent
		}) else nil
	end
	
	local FooterComponent = p1.footerComponent
	local ActiveFriendsFooterComponent = nil
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.hasFriendInGame)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.activeFriendsFooter)
	
	if UseViewModelModuleResultResult5 then
		if UseViewModelModuleResult(ViewModel.shouldUseServerActiveFriendsFooter) then
			ActiveFriendsFooterComponent = p1.activeFriendsFooterComponent
		elseif UseViewModelModuleResultResult6 then
			ActiveFriendsFooterComponent = TypedReactModule.createElement(require(Components.GameTileActiveFriendsFooter.View.React.ActiveFriendsFooterRow), {
				footerState = UseViewModelModuleResultResult6,
				onActivated = UseViewModelModuleResultResult6.onActivated
			})
		end
	end
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.footerTexts)
	local FooterComponent1 = if UseViewModelModuleResultResult.disableDefaultFooterLogic then FooterComponent else TypedReactModule.createElement(GameTileFooterModule, {
		shouldShowAgeRating = UseViewModelModuleResult(ViewModel.isAgeRatingFooterShown),
		ageRatingText = UseViewModelModuleResultResult7.ageRatingText,
		footerComponent = FooterComponent,
		useFooterComponentAsDefault = UseViewModelModuleResultResult.useFooterComponentAsDefault,
		ratingText = UseViewModelModuleResultResult7.ratingText,
		playerCountText = UseViewModelModuleResultResult7.playerCountText,
		metadataFontStyle = UseViewModelModuleResultResult.metadataFontStyle,
		hasFriendInGame = UseViewModelModuleResultResult5,
		activeFriendsFooterComponent = ActiveFriendsFooterComponent
	})
	local FooterComponent2 = if p1.footerTrailingComponent == nil then FooterComponent1 else TypedReactModule.createElement(FoundationModule.View, {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0)
	}, {
		UIListLayout = TypedReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.Name,
			HorizontalFlex = Enum.UIFlexAlignment.Fill
		}),
		["1_Footer"] = FooterComponent1,
		["2_FooterTrailing"] = p1.footerTrailingComponent
	})
	local HiddenStateComponent = if UseViewModelModuleResultResult3 then p1.hiddenStateComponent else p1.imageComponent
	local VideoPlayerComponent = p1.videoPlayerComponent
	
	if not UseViewModelModuleResultResult3 and VideoPlayerComponent ~= nil then
		HiddenStateComponent = TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			Size = UDim2.fromScale(1, 1)
		}, {
			Image = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 1,
				Size = UDim2.fromScale(1, 1)
			}, p1.imageComponent),
			VideoPlayer = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 2,
				Size = UDim2.fromScale(1, 1)
			}, VideoPlayerComponent)
		})
	end
	local Element = TypedReactModule.createElement(ReactResult, {
		tile = UseViewModelModuleResult(ViewModel.tile),
		backgroundImageComponent = if UseViewModelModuleResultResult3 then nil else p1.backgroundImageComponent,
		bottomButtonComponent = if UseViewModelModuleResultResult3 then nil else p1.bottomButtonComponent,
		thumbnailOverlayComponent = if UseViewModelModuleResultResult3 then nil else p1.thumbnailOverlayComponent,
		titleComponent = if UseViewModelModuleResultResult3 then nil else p1.titleComponent,
		ctaButtonComponent = if UseViewModelModuleResultResult3 then nil else CtaButtonComponent,
		footerComponent = if UseViewModelModuleResultResult3 then nil else FooterComponent2,
		imageComponent = HiddenStateComponent,
		focusNavigationActionsComponent = p1.focusNavigationActionsComponent,
		thumbnailOverflowMenuComponent = if UseViewModelModuleResultResult3 then nil else p1.overflowMenuComponent,
		renderHoverState = if UseViewModelModuleResultResult3 then nil else renderHoverState
	})
	
	if UseViewModelModuleResult(ViewModel.shouldEnableZoomAnimation) then
		local XSmall: number = UseTokensResult.Gap.XSmall
		local NoUseViewModelModuleResultResult3: boolean = UseViewModelModuleResultResult1 and not UseViewModelModuleResultResult3
		
		return TypedReactModule.createElement(ZoomAnimatedFrameModule, {
			isZoomEnabled = NoUseViewModelModuleResultResult3,
			expansionOffsetX = XSmall * 2,
			expansionOffsetTop = XSmall,
			expansionOffsetBottom = XSmall,
			isReducedMotion = UseViewModelModuleResult(ViewModel.isReducedMotion)
		}, {
			HoverShadow = if NoUseViewModelModuleResultResult3 and UseViewModelModuleResultResult2 ~= nil then TypedReactModule.createElement(TileHoverShadowModule, {
				step = UseViewModelModuleResultResult2,
				hoverPadding = UseViewModelModuleResultResult.containmentPadding,
				containmentPadding = UseViewModelModuleResultResult.containmentPadding
			}) else nil,
			Tile = Element
		})
	else
		return Element
	end
end