local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local ReactModule = require(Foundation.Parent.React)
local Components = Foundation.Components
local InputFieldModule = require(Components.InputField)
local _ = require(Foundation.Components.Types)
local ComposerTextInputModule = require(script.Parent.ComposerTextInput)
local AppBlox = script:FindFirstAncestor("AppBlox")
local FFlagComposerFooter = require(AppBlox.Parent.SharedFlags).FFlagComposerFooter
local FFlagComposerHeader = require(AppBlox.Parent.SharedFlags).FFlagComposerHeader
local UseTextInputVariantsModule = require(Components.TextInput.useTextInputVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	minLines = 1,
	maxLines = 5,
	testId = "--app-blox-composer",
	size = require(Foundation.Enums.InputSize).Large
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), config (copy), UseTokensModule (copy), UseTextInputVariantsModule (copy), FFlagComposerFooter (copy), FFlagComposerHeader (copy), ReactModule (copy), InputFieldModule (copy), WithCommonPropsModule (copy), ComposerTextInputModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseTokensModuleResult = UseTokensModule()
	local UseTextInputVariantsModuleResult = UseTextInputVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant)
	
	return ReactModule.createElement(InputFieldModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		width = if WithDefaultsModuleResult.width then WithDefaultsModuleResult.width else nil,
		label = WithDefaultsModuleResult.label,
		hint = WithDefaultsModuleResult.hint,
		hasError = WithDefaultsModuleResult.hasError,
		isDisabled = if FFlagComposerFooter then WithDefaultsModuleResult.leadingElement == nil and WithDefaultsModuleResult.trailingElement == nil and WithDefaultsModuleResult.footerElement == nil and (not FFlagComposerHeader or WithDefaultsModuleResult.headerElement == nil) and WithDefaultsModuleResult.isDisabled else WithDefaultsModuleResult.leadingElement == nil and WithDefaultsModuleResult.trailingElement == nil and WithDefaultsModuleResult.isDisabled,
		isRequired = WithDefaultsModuleResult.isRequired,
		input = function(Ref)
			-- upvalues: ReactModule (upval), ComposerTextInputModule (upval), WithDefaultsModuleResult (copy), UseTokensModuleResult (copy), UseTextInputVariantsModuleResult (copy), FFlagComposerFooter (upval), FFlagComposerHeader (upval)
			return ReactModule.createElement(ComposerTextInputModule, {
				alwaysMultiLine = true,
				manualFocusRelease = true,
				textPaddingOnParent = true,
				LayoutOrder = 2,
				size = WithDefaultsModuleResult.size,
				variant = WithDefaultsModuleResult.variant,
				minLines = WithDefaultsModuleResult.minLines,
				maxLines = WithDefaultsModuleResult.maxLines,
				trailingAlignBottom = WithDefaultsModuleResult.trailingElement ~= nil,
				composerDebug = WithDefaultsModuleResult.composerDebug,
				focusBehavior = WithDefaultsModuleResult.focusBehavior,
				onFocus = WithDefaultsModuleResult.onFocusGained,
				onFocusLost = WithDefaultsModuleResult.onFocusLost,
				onReturnPressed = WithDefaultsModuleResult.onReturnPressed,
				onChanged = WithDefaultsModuleResult.onChanged,
				text = WithDefaultsModuleResult.text,
				hasError = WithDefaultsModuleResult.hasError,
				isDisabled = WithDefaultsModuleResult.isDisabled,
				hasClearButton = WithDefaultsModuleResult.hasClearButton,
				placeholder = WithDefaultsModuleResult.placeholder,
				horizontalPadding = {
					left = if WithDefaultsModuleResult.leadingElement then UDim.new(0, UseTokensModuleResult.Padding.XSmall) else UDim.new(0, UseTokensModuleResult.Padding.Large),
					right = if WithDefaultsModuleResult.trailingElement then UDim.new(0, UseTokensModuleResult.Padding.XSmall) else UseTextInputVariantsModuleResult.container.horizontalPadding
				},
				leadingElement = WithDefaultsModuleResult.leadingElement,
				trailingElement = WithDefaultsModuleResult.trailingElement,
				footerElement = if FFlagComposerFooter then WithDefaultsModuleResult.footerElement else nil,
				headerElement = if FFlagComposerHeader then WithDefaultsModuleResult.headerElement else nil,
				ref = Ref,
				testId = `{WithDefaultsModuleResult.testId}--input`
			})
		end,
		textBoxRef = WithDefaultsModuleResult.textBoxRef,
		ref = Ref
	}))
end))