local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local IconModule = require(Foundation.Components.Icon)
local ReactModule = require(Parent.React)
local InputSizeModule = require(Foundation.Enums.InputSize)
local IconVariant = BuilderIconsModule.IconVariant
local _ = require(Foundation.Enums.IconSize)
local CloseAffordanceVariantModule = require(Foundation.Enums.CloseAffordanceVariant)
local _ = require(Foundation.Enums.Radius)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local ConstantsModule = require(Foundation.Constants)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseCloseAffordanceVariantsModule = require(script.Parent.useCloseAffordanceVariants)
local config = {
	isDisabled = false,
	isCircular = false,
	hasPadding = true,
	testId = "--foundation-close-affordance",
	size = InputSizeModule.Medium,
	variant = CloseAffordanceVariantModule.OverMedia
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), UseCloseAffordanceVariantsModule (copy), ConstantsModule (copy), WithCommonPropsModule (copy), IconModule (copy), BuilderIconsModule (copy), IconVariant (copy), ReactModule (copy), ViewModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(14)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local UseCloseAffordanceVariantsModuleResult = UseCloseAffordanceVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant, UsePresentationContextFunction().colorNamespace, WithDefaultsModuleResult.hasPadding, WithDefaultsModuleResult.isCircular)
	local _UDim = UDim.new(0, UseCloseAffordanceVariantsModuleResult.container.radius)
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= UseTokensModuleResult or CResult[2] ~= _UDim then
		CResultEntry = {
			radius = _UDim,
			offset = UseTokensModuleResult.Size.Size_150,
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
		CResult[1] = UseTokensModuleResult
		CResult[2] = _UDim
		CResult[3] = CResultEntry
	end
	local Size = UseCloseAffordanceVariantsModuleResult.container.size
	local OnActivated = WithDefaultsModuleResult.onActivated
	local Selectable = not WithDefaultsModuleResult.isDisabled and WithDefaultsModuleResult.Selectable
	local NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp
	local NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown
	local NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft
	local NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
	local CResultEntry1 = CResult[9]
	
	if CResult[4] ~= NextSelectionDown or CResult[5] ~= NextSelectionLeft or CResult[6] ~= NextSelectionRight or CResult[7] ~= NextSelectionUp or CResult[8] ~= Selectable then
		CResultEntry1 = {
			Selectable = Selectable,
			NextSelectionUp = NextSelectionUp,
			NextSelectionDown = NextSelectionDown,
			NextSelectionLeft = NextSelectionLeft,
			NextSelectionRight = NextSelectionRight
		}
		CResult[4] = NextSelectionDown
		CResult[5] = NextSelectionLeft
		CResult[6] = NextSelectionRight
		CResult[7] = NextSelectionUp
		CResult[8] = Selectable
		CResult[9] = CResultEntry1
	end
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		Size = Size,
		onActivated = OnActivated,
		selection = CResultEntry1,
		isDisabled = WithDefaultsModuleResult.isDisabled,
		padding = UseCloseAffordanceVariantsModuleResult.container.padding,
		cornerRadius = _UDim,
		stateLayer = UseCloseAffordanceVariantsModuleResult.container.stateLayer,
		cursor = CResultEntry,
		tag = UseCloseAffordanceVariantsModuleResult.container.tag,
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		ref = Ref
	})
	local IconSize = UseCloseAffordanceVariantsModuleResult.content.iconSize
	local Style = UseCloseAffordanceVariantsModuleResult.content.style
	local _ = CResult[13]
	local CResultEntry2 = CResult[14]
	
	if CResult[10] ~= IconSize or CResult[11] ~= Style or CResult[12] ~= WithCommonPropsModuleResult then
		local JsxResult = ReactCompilerRuntimeModule.jsx(IconModule, {
			name = BuilderIconsModule.Icon.X,
			variant = IconVariant.Regular,
			size = IconSize,
			style = Style
		})
		CResultEntry2 = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Icon = JsxResult })
		CResult[10] = IconSize
		CResult[11] = Style
		CResult[12] = WithCommonPropsModuleResult
		CResult[13] = JsxResult
		CResult[14] = CResultEntry2
	end
	return CResultEntry2
end))