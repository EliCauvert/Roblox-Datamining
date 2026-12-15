local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.CardHeaderSize)
local CardHeightModule = require(Foundation.Enums.CardHeight)
local CardMediaPlacementModule = require(Foundation.Enums.CardMediaPlacement)
local ControlStateModule = require(Foundation.Enums.ControlState)
local CardActionsModule = require(script.Parent.Subcomponents.CardActions)
local CardContentModule = require(script.Parent.Subcomponents.CardContent)
local CardMediaModule = require(script.Parent.Subcomponents.CardMedia)
local _ = require(script.Parent.Types)
local FlagsModule = require(Foundation.Utility.Flags)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local CardMediaLayoutModule = require(script.Parent.cardMediaLayout)
local ConstantsModule = require(script.Parent.constants)
local ResolveBadgeModule = require(script.Parent.resolveBadge)
local UseCardBodyModule = require(script.Parent.useCardBody)
local UseCardVariantsModule = require(script.Parent.useCardVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-card",
	variant = require(Foundation.Enums.CardVariant).Standard,
	density = require(Foundation.Enums.CardDensity).Default,
	height = CardHeightModule.Fit
}

local function getLatchedSideMediaWidth(ResolveResult, Value: number, HeightRatio, UseRefResult)
	-- upvalues: CardMediaLayoutModule (copy)
	if UseRefResult == nil then
		return CardMediaLayoutModule.getSideMediaWidth(ResolveResult, Value, HeightRatio)
	end
	local Rounded = math.round(Value)
	local SideMediaWidth, SideMediaWidth2 = CardMediaLayoutModule.getSideMediaWidth(ResolveResult, Value, HeightRatio, Rounded > 0 and UseRefResult.current == Rounded)
	
	if Rounded > 0 and SideMediaWidth2 then
		UseRefResult.current = Rounded
		
		return SideMediaWidth
	end
	if UseRefResult.current ~= Rounded then
		UseRefResult.current = nil
	end
	return SideMediaWidth
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), ConstantsModule (copy), ResolveBadgeModule (copy), CardMediaLayoutModule (copy), CardMediaPlacementModule (copy), CardHeightModule (copy), UseCardVariantsModule (copy), ReactModule (copy), ControlStateModule (copy), UseCardBodyModule (copy), FlagsModule (copy), CardActionsModule (copy), CardMediaModule (copy), getLatchedSideMediaWidth (copy), ViewModule (copy), WithCommonPropsModule (copy), CardContentModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local HeaderSize = WithDefaultsModuleResult.headerSize or ConstantsModule.DEFAULT_HEADER_SIZES[WithDefaultsModuleResult.density]
	local ResolveBadgeModuleResult = ResolveBadgeModule(WithDefaultsModuleResult.badge)
	local ResolveResult = CardMediaLayoutModule.resolve(WithDefaultsModuleResult.media)
	local IsPlacementMatch: boolean = ResolveResult ~= nil and ResolveResult.placement == CardMediaPlacementModule.End
	local IsPlacementMatch1: boolean = ResolveResult ~= nil and ResolveResult.placement == CardMediaPlacementModule.Background
	local HasOnOverflow: boolean = WithDefaultsModuleResult.onOverflow ~= nil or WithDefaultsModuleResult.onClose ~= nil
	local NoIsPlacementMatch: boolean = (WithDefaultsModuleResult.title ~= nil or WithDefaultsModuleResult.description ~= nil or ResolveBadgeModuleResult ~= nil) and not IsPlacementMatch
	local IsHeightMatch = WithDefaultsModuleResult.height == CardHeightModule.Fill
	local UseCardVariantsModuleResult = UseCardVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.variant, WithDefaultsModuleResult.density, HeaderSize, WithDefaultsModuleResult.height, ResolveResult, NoIsPlacementMatch)
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(ControlStateModule.Initialize)
	local HasOnActivated: boolean = IsPlacementMatch1 and WithDefaultsModuleResult.onActivated ~= nil
	local UseCardBodyModuleResult = UseCardBodyModule(IsPlacementMatch1, CardMediaLayoutModule.needsMeasuredHeight(ResolveResult))
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(Frame.AbsoluteSize.Y)
	end, {})
	local Ref1 = nil
	local UseRefResult = nil
	
	if FlagsModule.FoundationCardBannerRefresh then
		local UseRefResult1 = ReactModule.useRef(nil)
		Ref1 = UseRefResult1
		UseRefResult = ReactModule.useRef(nil)
		ReactModule.useEffect(function()
			-- upvalues: IsHeightMatch (copy), UseRefResult1 (copy), UseStateResult2 (copy)
			if IsHeightMatch and UseRefResult1.current ~= nil then
				local Y: number = UseRefResult1.current.AbsoluteSize.Y
				
				if Y > 0 then
					UseStateResult2(Y)
				end
			end
		end, { IsHeightMatch })
	end
	local Element = if HasOnOverflow then ReactModule.createElement(CardActionsModule, {
		testId = WithDefaultsModuleResult.testId,
		variantProps = UseCardVariantsModuleResult,
		onOverflow = WithDefaultsModuleResult.onOverflow,
		onClose = WithDefaultsModuleResult.onClose,
		overflowRef = WithDefaultsModuleResult.overflowRef,
		isOverMedia = IsPlacementMatch or IsPlacementMatch1,
		isInline = NoIsPlacementMatch
	}) else nil
	local BottomHeight = CardMediaLayoutModule.getBottomHeight(ResolveResult, UseCardBodyModuleResult.width)
	local Y = UseStateResult + BottomHeight
	local Element1 = if ResolveResult then ReactModule.createElement(CardMediaModule, {
		image = ResolveResult.image,
		width = if FlagsModule.FoundationCardBannerRefresh then getLatchedSideMediaWidth(ResolveResult, UseCardBodyModuleResult.width / UseCardBodyModuleResult.scale, UseCardBodyModuleResult.height / UseCardBodyModuleResult.scale, UseRefResult) else CardMediaLayoutModule.getSideMediaWidth(ResolveResult, UseCardBodyModuleResult.width / UseCardBodyModuleResult.scale, UseCardBodyModuleResult.height / UseCardBodyModuleResult.scale),
		placement = ResolveResult.placement,
		bodyAbsoluteSize = UseCardBodyModuleResult.bodyAbsoluteSize,
		scrimType = ResolveResult.scrimType,
		controlState = if HasOnActivated then UseBindingResult else nil,
		isFillHeight = IsHeightMatch,
		bottomHeight = BottomHeight,
		tag = UseCardVariantsModuleResult.media.tag,
		testId = WithDefaultsModuleResult.testId
	}) else nil
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseCardVariantsModuleResult.container.tag,
		sizeConstraint = if IsHeightMatch then { MinSize = Vector2.new(0, Y) } else nil,
		onActivated = WithDefaultsModuleResult.onActivated,
		onStateChanged = if HasOnActivated then UseBindingResult2 else nil,
		ref = Ref
	}), {
		Body = ReactModule.createElement(ViewModule, {
			tag = UseCardVariantsModuleResult.body.tag,
			ref = UseCardBodyModuleResult.sizeProps.ref,
			onAbsoluteSizeChanged = UseCardBodyModuleResult.sizeProps.onAbsoluteSizeChanged
		}, {
			Content = ReactModule.createElement(CardContentModule, {
				LayoutOrder = 1,
				actions = if NoIsPlacementMatch then Element else nil,
				badge = ResolveBadgeModuleResult,
				children = WithDefaultsModuleResult.children,
				childrenTag = UseCardVariantsModuleResult.children.tag,
				description = WithDefaultsModuleResult.description,
				eyebrow = WithDefaultsModuleResult.eyebrow,
				headerSize = HeaderSize,
				icon = WithDefaultsModuleResult.icon,
				lineClamp = WithDefaultsModuleResult.lineClamp,
				onAbsoluteSizeChanged = UseResult,
				ref = Ref1,
				tag = UseCardVariantsModuleResult.content.tag,
				testId = WithDefaultsModuleResult.testId,
				title = WithDefaultsModuleResult.title
			}),
			Media = if IsPlacementMatch1 then nil else Element1
		}),
		ImmersiveBackground = if IsPlacementMatch1 then Element1 else nil,
		Actions = if NoIsPlacementMatch then nil else Element
	})
end))