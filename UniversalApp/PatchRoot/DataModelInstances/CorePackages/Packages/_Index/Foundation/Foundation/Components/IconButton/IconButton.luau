-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.9ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local Uiblox = BuilderIconsModule.Migration.uiblox
local InputSizeModule = require(Foundation.Enums.InputSize)
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local _ = require(Foundation.Enums.IconSize)
local ButtonVariantModule = require(Foundation.Enums.ButtonVariant)
local ControlStateModule = require(Foundation.Enums.ControlState)
local _ = require(Foundation.Enums.Radius)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UsePresentationContextFunction = require(Foundation.Providers.Style.PresentationContext).usePresentationContext
local GetIconScaleModule = require(Foundation.Utility.getIconScale)
local IconMigrationUtilsModule = require(Foundation.Utility.iconMigrationUtils)
local IsBuilderIconModule = require(Foundation.Utility.isBuilderIcon)
local UseIconButtonVariantsModule = require(script.Parent.useIconButtonVariants)
local UseIconSizeModule = require(Foundation.Utility.useIconSize)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local IsMigratedFunction = IconMigrationUtilsModule.isMigrated
local IsBuilderOrMigratedIconFunction = IconMigrationUtilsModule.isBuilderOrMigratedIcon
local DevAssertModule = require(Foundation.Utility.devAssert)
local ConstantsModule = require(Foundation.Constants)
local IconButtonIndicatorModule = require(script.Parent.IconButtonIndicator)
local ImageModule = require(Foundation.Components.Image)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local Data = {
	isDisabled = false,
	isCircular = false,
	testId = "--foundation-icon-button",
	size = InputSizeModule.Medium,
	width = UDim.new(0, 0),
	variant = ButtonVariantModule.Utility
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), IsBuilderOrMigratedIconFunction (copy), GetIconScaleModule (copy), UseIconButtonVariantsModule (copy), UseIconSizeModule (copy), IsBuilderIconModule (copy), ReactModule (copy), FillBehaviorModule (copy), DevAssertModule (copy), ControlStateModule (copy), ViewModule (copy), WithCommonPropsModule (copy), ConstantsModule (copy), TextModule (copy), IsMigratedFunction (copy), Uiblox (copy), BuilderIconsModule (copy), ImageModule (copy), IconButtonIndicatorModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UsePresentationContextResult = UsePresentationContextFunction()
	local Name = if typeof(WithDefaultsModuleResult.icon) == "table" then WithDefaultsModuleResult.icon.name else WithDefaultsModuleResult.icon
	local Variant = if typeof(WithDefaultsModuleResult.icon) == "table" then WithDefaultsModuleResult.icon.variant else nil
	local Vector = nil
	local Scale = nil
	
	if IsBuilderOrMigratedIconFunction(Name) then
		Vector = nil
		Scale = 1
	else
		Vector, Scale = GetIconScaleModule(Name, WithDefaultsModuleResult.size)
	end
	local UseIconButtonVariantsModuleResult = UseIconButtonVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant, if UsePresentationContextResult then UsePresentationContextResult.colorNamespace else nil)
	local Size = UseIconButtonVariantsModuleResult.container.size
	local _UDim: UDim = if WithDefaultsModuleResult.isCircular then UDim.new(0, UseTokensModuleResult.Radius.Circle) else UDim.new(0, UseIconButtonVariantsModuleResult.container.radius or UseTokensModuleResult.Radius.Large)
	local UseIconSizeModuleResult = UseIconSizeModule(WithDefaultsModuleResult.size, IsBuilderIconModule(Name), true)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: _UDim (copy), UseTokensModuleResult (copy)
		return {
			radius = _UDim,
			offset = UseTokensModuleResult.Size.Size_150,
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, { UseTokensModuleResult, _UDim })
	local IsFillBehaviorMatch = WithDefaultsModuleResult.fillBehavior == FillBehaviorModule.Fill
	local IsNotScaleMatch: boolean = WithDefaultsModuleResult.width.Scale ~= 0 or WithDefaultsModuleResult.width.Offset ~= 0
	local _UDim1 = if IsFillBehaviorMatch then UDim.new(1, 0) elseif IsNotScaleMatch then WithDefaultsModuleResult.width else Size.X
	DevAssertModule(WithDefaultsModuleResult.indicator == nil or not (IsFillBehaviorMatch or IsNotScaleMatch), "IconButton: indicator is only supported on square buttons; remove width and fillBehavior = Fill.")
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(ControlStateModule.Initialize)
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		onActivated = WithDefaultsModuleResult.onActivated,
		onStateChanged = if WithDefaultsModuleResult.indicator then UseBindingResult2 else nil,
		Size = UDim2.new(_UDim1, UDim.new(0, Size.Y.Offset)),
		flexItem = if WithDefaultsModuleResult.fillBehavior then {
			FlexMode = if WithDefaultsModuleResult.fillBehavior == FillBehaviorModule.Fill then Enum.UIFlexMode.Fill else Enum.UIFlexMode.Shrink
		} else nil,
		selection = {
			Selectable = not WithDefaultsModuleResult.isDisabled and WithDefaultsModuleResult.Selectable,
			NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp,
			NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown,
			NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft,
			NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
		},
		isDisabled = WithDefaultsModuleResult.isDisabled,
		stateLayer = UseIconButtonVariantsModuleResult.container.stateLayer,
		padding = UseIconButtonVariantsModuleResult.container.padding,
		cornerRadius = _UDim,
		backgroundStyle = UseIconButtonVariantsModuleResult.container.style,
		stroke = UseIconButtonVariantsModuleResult.container.stroke,
		cursor = UseMemoResult,
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		ref = Ref
	}), {
		Icon = if IsBuilderOrMigratedIconFunction(Name) then ReactModule.createElement(TextModule, {
			tag = "position-center-center anchor-center-center",
			Text = if IsMigratedFunction(Name) then Uiblox[Name].name else Name,
			fontStyle = {
				Font = BuilderIconsModule.Font[if IsMigratedFunction(Name) then Uiblox[Name].variant else Variant or BuilderIconsModule.IconVariant.Regular],
				FontSize = UseIconSizeModuleResult.Y.Offset
			},
			Size = UseIconSizeModuleResult,
			textStyle = UseIconButtonVariantsModuleResult.content.style,
			testId = `{WithDefaultsModuleResult.testId}--icon`
		}) else ReactModule.createElement(ImageModule, {
			tag = "position-center-center anchor-center-center",
			Image = Name,
			Size = if Vector then UDim2.fromOffset(Vector.X, Vector.Y) else UseIconSizeModuleResult,
			imageStyle = UseIconButtonVariantsModuleResult.content.style,
			scale = Scale,
			testId = `{WithDefaultsModuleResult.testId}--image`
		}),
		Indicator = if WithDefaultsModuleResult.indicator and not WithDefaultsModuleResult.isDisabled then ReactModule.createElement(IconButtonIndicatorModule, {
			indicator = WithDefaultsModuleResult.indicator,
			buttonSize = WithDefaultsModuleResult.size,
			buttonVariant = WithDefaultsModuleResult.variant,
			isCircular = WithDefaultsModuleResult.isCircular,
			buttonHalfSize = Size.Y.Offset / 2,
			buttonRadius = _UDim.Offset,
			controlState = UseBindingResult,
			stateLayerMode = UseIconButtonVariantsModuleResult.container.stateLayer.mode,
			testId = WithDefaultsModuleResult.testId
		}) else nil
	})
end))