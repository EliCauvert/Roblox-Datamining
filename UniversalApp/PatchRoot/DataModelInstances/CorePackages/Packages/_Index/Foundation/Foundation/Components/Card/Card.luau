-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local AccessoryTypeModule = require(Foundation.Enums.AccessoryType)
local CardDensityModule = require(Foundation.Enums.CardDensity)
local _ = require(Foundation.Enums.CardHeaderSize)
local CardHeightModule = require(Foundation.Enums.CardHeight)
local CardMediaPlacementModule = require(Foundation.Enums.CardMediaPlacement)
local CardVariantModule = require(Foundation.Enums.CardVariant)
local ControlStateModule = require(Foundation.Enums.ControlState)
local CardActionsModule = require(script.Parent.Subcomponents.CardActions)
local CardHeaderModule = require(script.Parent.Subcomponents.CardHeader)
local CardMediaModule = require(script.Parent.Subcomponents.CardMedia)
local _ = require(script.Parent.Types)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local CardMediaLayoutModule = require(script.Parent.cardMediaLayout)
local ConstantsModule = require(script.Parent.constants)
local UseCardBodyModule = require(script.Parent.useCardBody)
local UseCardVariantsModule = require(script.Parent.useCardVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	testId = "--foundation-card",
	variant = CardVariantModule.Standard,
	density = CardDensityModule.Default,
	height = CardHeightModule.Fit
}

local function isEmpty(p1): boolean --[[ Line: 85 | Recovered 1 call inlined by the compiler ]]
	return p1 == nil or #p1 == 0
end

local function resolveBadge(Text)
	-- upvalues: AccessoryTypeModule (copy), isEmpty (copy)
	local Data = if typeof(Text) == "string" then { type = AccessoryTypeModule.Badge, text = Text } else Text
	
	if Data ~= nil then
		local Text1 = Data.text
		local Flag = false
		
		if isEmpty(Text1) then
			local Icon = Data.icon
			
			if Icon ~= nil and #Icon ~= 0 then
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			return Data
		end
	end
	return nil
end

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), ConstantsModule (copy), resolveBadge (copy), CardMediaLayoutModule (copy), CardMediaPlacementModule (copy), CardHeightModule (copy), UseCardVariantsModule (copy), ReactModule (copy), ControlStateModule (copy), UseCardBodyModule (copy), CardActionsModule (copy), CardMediaModule (copy), ViewModule (copy), WithCommonPropsModule (copy), CardHeaderModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local HeaderSize = WithDefaultsModuleResult.headerSize or ConstantsModule.DEFAULT_HEADER_SIZES[WithDefaultsModuleResult.density]
	local ResolveBadgeResult = resolveBadge(WithDefaultsModuleResult.badge)
	local HasTitle: boolean = WithDefaultsModuleResult.title ~= nil or WithDefaultsModuleResult.description ~= nil or ResolveBadgeResult ~= nil
	local ResolveResult = CardMediaLayoutModule.resolve(WithDefaultsModuleResult.media)
	local IsPlacementMatch: boolean = ResolveResult ~= nil and ResolveResult.placement == CardMediaPlacementModule.End
	local IsPlacementMatch1: boolean = ResolveResult ~= nil and ResolveResult.placement == CardMediaPlacementModule.Background
	local HasOnOverflow: boolean = WithDefaultsModuleResult.onOverflow ~= nil or WithDefaultsModuleResult.onClose ~= nil
	local NoIsPlacementMatch: boolean = HasTitle and not IsPlacementMatch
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
		width = CardMediaLayoutModule.getSideMediaWidth(ResolveResult, UseCardBodyModuleResult.width / UseCardBodyModuleResult.scale, UseCardBodyModuleResult.height / UseCardBodyModuleResult.scale),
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
			Content = ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				tag = UseCardVariantsModuleResult.content.tag,
				onAbsoluteSizeChanged = UseResult
			}, {
				Header = if HasTitle then ReactModule.createElement(CardHeaderModule, {
					testId = WithDefaultsModuleResult.testId,
					headerSize = HeaderSize,
					badge = ResolveBadgeResult,
					eyebrow = WithDefaultsModuleResult.eyebrow,
					icon = WithDefaultsModuleResult.icon,
					title = WithDefaultsModuleResult.title,
					description = WithDefaultsModuleResult.description,
					descriptionLineClamp = if WithDefaultsModuleResult.lineClamp then WithDefaultsModuleResult.lineClamp.description else nil,
					actions = if NoIsPlacementMatch then Element else nil
				}) else nil,
				Children = if WithDefaultsModuleResult.children then ReactModule.createElement(ViewModule, {
					LayoutOrder = 2,
					tag = UseCardVariantsModuleResult.children.tag,
					testId = `{WithDefaultsModuleResult.testId}--content`
				}, WithDefaultsModuleResult.children) else nil
			}),
			Media = if IsPlacementMatch1 then nil else Element1
		}),
		ImmersiveBackground = if IsPlacementMatch1 then Element1 else nil,
		Actions = if NoIsPlacementMatch then nil else Element
	})
end))