local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local Uiblox = BuilderIconsModule.Migration.uiblox
local FillBehaviorModule = require(Foundation.Enums.FillBehavior)
local _ = require(Foundation.Enums.IconSize)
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
local config = {
	isDisabled = false,
	isCircular = false,
	testId = "--foundation-icon-button",
	size = require(Foundation.Enums.InputSize).Medium,
	width = UDim.new(0, 0),
	variant = require(Foundation.Enums.ButtonVariant).Utility
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UsePresentationContextFunction (copy), IsBuilderOrMigratedIconFunction (copy), GetIconScaleModule (copy), UseIconButtonVariantsModule (copy), UseIconSizeModule (copy), IsBuilderIconModule (copy), ReactModule (copy), FillBehaviorModule (copy), DevAssertModule (copy), ControlStateModule (copy), ConstantsModule (copy), WithCommonPropsModule (copy), IsMigratedFunction (copy), Uiblox (copy), BuilderIconsModule (copy), TextModule (copy), ImageModule (copy), IconButtonIndicatorModule (copy), ViewModule (copy)
	local UseTokensModuleResult = nil
	local CornerRadius = nil
	local CResult = ReactCompilerRuntimeModule.c(22)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	UseTokensModuleResult = UseTokensModule()
	local UsePresentationContextResult = UsePresentationContextFunction()
	local Name = if typeof(WithDefaultsModuleResult.icon) == "table" then WithDefaultsModuleResult.icon.name else WithDefaultsModuleResult.icon
	local Variant = if typeof(WithDefaultsModuleResult.icon) == "table" then WithDefaultsModuleResult.icon.variant else nil
	local Scale = nil
	local Vector = nil
	
	if IsBuilderOrMigratedIconFunction(Name) then
		Vector = nil
		Scale = 1
	else
		Vector, Scale = GetIconScaleModule(Name, WithDefaultsModuleResult.size)
	end
	local UseIconButtonVariantsModuleResult = UseIconButtonVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant, if UsePresentationContextResult then UsePresentationContextResult.colorNamespace else nil)
	local Size = UseIconButtonVariantsModuleResult.container.size
	local _UDim: UDim = if WithDefaultsModuleResult.isCircular then UDim.new(0, UseTokensModuleResult.Radius.Circle) else UDim.new(0, UseIconButtonVariantsModuleResult.container.radius or UseTokensModuleResult.Radius.Large)
	CornerRadius = _UDim
	local UseIconSizeModuleResult = UseIconSizeModule(WithDefaultsModuleResult.size, IsBuilderIconModule(Name), true)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CornerRadius (ref), UseTokensModuleResult (ref)
		return {
			radius = CornerRadius,
			offset = UseTokensModuleResult.Size.Size_150,
			borderWidth = UseTokensModuleResult.Stroke.Thicker
		}
	end, { UseTokensModuleResult, CornerRadius })
	local IsFillBehaviorMatch = WithDefaultsModuleResult.fillBehavior == FillBehaviorModule.Fill
	local IsNotScaleMatch: boolean = WithDefaultsModuleResult.width.Scale ~= 0 or WithDefaultsModuleResult.width.Offset ~= 0
	local _UDim1 = if IsFillBehaviorMatch then UDim.new(1, 0) elseif IsNotScaleMatch then WithDefaultsModuleResult.width else Size.X
	local NoIndicator = WithDefaultsModuleResult.indicator == nil
	DevAssertModule(if NoIndicator then NoIndicator else not (IsFillBehaviorMatch or IsNotScaleMatch), "IconButton: indicator is only supported on square buttons; remove width and fillBehavior = Fill.")
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(ControlStateModule.Initialize)
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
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
		cornerRadius = CornerRadius,
		backgroundStyle = UseIconButtonVariantsModuleResult.container.style,
		stroke = UseIconButtonVariantsModuleResult.container.stroke,
		cursor = UseMemoResult,
		GroupTransparency = if WithDefaultsModuleResult.isDisabled then ConstantsModule.DISABLED_TRANSPARENCY else nil,
		ref = Ref
	})
	local JsxResult = nil
	
	if IsBuilderOrMigratedIconFunction(Name) then
		local Name1 = if IsMigratedFunction(Name) then Uiblox[Name].name else Name
		local BuilderIconsModuleFontEntry = BuilderIconsModule.Font[if IsMigratedFunction(Name) then Uiblox[Name].variant else Variant or BuilderIconsModule.IconVariant.Regular]
		local Offset = UseIconSizeModuleResult.Y.Offset
		local CResultEntry = CResult[3]
		
		if CResult[1] ~= Offset or CResult[2] ~= BuilderIconsModuleFontEntry then
			CResultEntry = { Font = BuilderIconsModuleFontEntry, FontSize = Offset }
			CResult[1] = Offset
			CResult[2] = BuilderIconsModuleFontEntry
			CResult[3] = CResultEntry
		end
		local Style = UseIconButtonVariantsModuleResult.content.style
		local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--icon"
		local CResultEntry1 = CResult[9]
		
		if CResult[4] ~= Style or CResult[5] ~= UseIconSizeModuleResult or CResult[6] ~= Name1 or CResult[7] ~= CResultEntry or CResult[8] ~= Text then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(TextModule, {
				tag = "position-center-center anchor-center-center",
				Text = Name1,
				fontStyle = CResultEntry,
				Size = UseIconSizeModuleResult,
				textStyle = Style,
				testId = Text
			})
			CResult[4] = Style
			CResult[5] = UseIconSizeModuleResult
			CResult[6] = Name1
			CResult[7] = CResultEntry
			CResult[8] = Text
			CResult[9] = CResultEntry1
		end
		JsxResult = CResultEntry1
	else
		JsxResult = ReactCompilerRuntimeModule.jsx(ImageModule, {
			tag = "position-center-center anchor-center-center",
			Image = Name,
			Size = if Vector then UDim2.fromOffset(Vector.X, Vector.Y) else UseIconSizeModuleResult,
			imageStyle = UseIconButtonVariantsModuleResult.content.style,
			scale = Scale,
			testId = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--image"
		})
	end
	local Indicator1 = nil
	if WithDefaultsModuleResult.indicator and not WithDefaultsModuleResult.isDisabled then
		local Indicator = WithDefaultsModuleResult.indicator
		local Size1 = WithDefaultsModuleResult.size
		local Variant1 = WithDefaultsModuleResult.variant
		local IsCircular = WithDefaultsModuleResult.isCircular
		local OffsetRatio = Size.Y.Offset / 2
		local Offset = CornerRadius.Offset
		local Mode = UseIconButtonVariantsModuleResult.container.stateLayer.mode
		local TestId = WithDefaultsModuleResult.testId
		local Offset1 = _UDim.Offset
		local CResultEntry = CResult[18]
		
		if CResult[10] ~= Indicator or CResult[11] ~= IsCircular or CResult[12] ~= Size1 or CResult[13] ~= TestId or CResult[14] ~= Variant1 or CResult[15] ~= Mode or CResult[16] ~= Offset1 or CResult[17] ~= OffsetRatio then
			CResultEntry = ReactCompilerRuntimeModule.jsx(IconButtonIndicatorModule, {
				indicator = Indicator,
				buttonSize = Size1,
				buttonVariant = Variant1,
				isCircular = IsCircular,
				buttonHalfSize = OffsetRatio,
				buttonRadius = Offset,
				controlState = UseBindingResult,
				stateLayerMode = Mode,
				testId = TestId
			})
			CResult[10] = Indicator
			CResult[11] = IsCircular
			CResult[12] = Size1
			CResult[13] = TestId
			CResult[14] = Variant1
			CResult[15] = Mode
			CResult[16] = Offset1
			CResult[17] = OffsetRatio
			CResult[18] = CResultEntry
		end
		Indicator1 = CResultEntry
	else
		Indicator1 = nil
	end
	local Element = CResult[22]
	
	if CResult[19] ~= WithCommonPropsModuleResult or CResult[20] ~= JsxResult or CResult[21] ~= Indicator1 then
		Element = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Icon = JsxResult, Indicator = Indicator1 })
		CResult[19] = WithCommonPropsModuleResult
		CResult[20] = JsxResult
		CResult[21] = Indicator1
		CResult[22] = Element
	end
	return Element
end))