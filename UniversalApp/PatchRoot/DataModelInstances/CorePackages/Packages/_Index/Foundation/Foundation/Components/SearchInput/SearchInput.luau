-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local ReactModule = require(Parent.React)
local Components = Foundation.Components
local IconModule = require(Components.Icon)
local InternalTextInputModule = require(Components.InternalTextInput)
local _ = require(Components.Types)
local ViewModule = require(Components.View)
local ConstantsModule = require(Foundation.Constants)
local TranslatorModule = require(Foundation.Utility.Localization.Translator)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseTextInputVariantsModule = require(Foundation.Components.TextInput.useTextInputVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local InputSizeModule = require(Foundation.Enums.InputSize)
local InputVariantModule = require(Foundation.Enums.InputVariant)
local RadiusModule = require(Foundation.Enums.Radius)
local SearchInputShapeModule = require(Foundation.Enums.SearchInputShape)
local Map = {
	[SearchInputShapeModule.Pill] = RadiusModule.Circle,
	[SearchInputShapeModule.Box] = RadiusModule.None
}
local Data = {
	hasClearButton = true,
	testId = "--foundation-search-input",
	size = InputSizeModule.Medium,
	variant = InputVariantModule.Standard,
	shape = SearchInputShapeModule.Pill
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: WithDefaultsModule (copy), Data (copy), UseTokensModule (copy), UseTextInputVariantsModule (copy), UseScaledValueModule (copy), ConstantsModule (copy), ReactModule (copy), ViewModule (copy), WithCommonPropsModule (copy), InternalTextInputModule (copy), Map (copy), TranslatorModule (copy), IconModule (copy), BuilderIconsModule (copy)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, Data)
	local UseTokensModuleResult = UseTokensModule()
	local UseTextInputVariantsModuleResult = UseTextInputVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant)
	local UseScaledValueModuleResult = UseScaledValueModule(ConstantsModule.DEFAULT_INPUT_FIELD_WIDTH_PIXELS)
	local UseMemoResult = ReactModule.useMemo(function(): UDim2
		-- upvalues: UseTextInputVariantsModuleResult (copy), UseTokensModuleResult (copy)
		return UDim2.fromOffset(0, (UseTextInputVariantsModuleResult.container.minHeight - UseTokensModuleResult.Stroke.Standard) / 2)
	end, {
		UseTextInputVariantsModuleResult.container.minHeight,
		UseTokensModuleResult.Stroke.Standard
	})
	
	return ReactModule.createElement(ViewModule, WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = "auto-y",
		Size = if WithDefaultsModuleResult.width then UDim2.new(WithDefaultsModuleResult.width, UDim.new(0, 0)) else UDim2.new(UDim.new(0, UseScaledValueModuleResult), UDim.new(0, 0))
	}), {
		Input = ReactModule.createElement(InternalTextInputModule, {
			ref = Ref,
			hasError = WithDefaultsModuleResult.hasError,
			isDisabled = WithDefaultsModuleResult.isDisabled,
			hasClearButton = WithDefaultsModuleResult.hasClearButton,
			text = WithDefaultsModuleResult.text,
			size = WithDefaultsModuleResult.size,
			radius = Map[WithDefaultsModuleResult.shape],
			variant = WithDefaultsModuleResult.variant,
			horizontalPadding = {
				left = UseTextInputVariantsModuleResult.container.horizontalPadding,
				right = UseTextInputVariantsModuleResult.container.horizontalPadding
			},
			onChanged = WithDefaultsModuleResult.onChanged,
			onFocus = WithDefaultsModuleResult.onFocusGained,
			onFocusLost = WithDefaultsModuleResult.onFocusLost,
			placeholder = if WithDefaultsModuleResult.placeholder then WithDefaultsModuleResult.placeholder else TranslatorModule:FormatByKey("CommonUI.Controls.Action.Search"),
			leadingElement = ReactModule.createElement(ViewModule, {
				tag = "anchor-center-left auto-xy",
				Position = UseMemoResult
			}, {
				Icon = ReactModule.createElement(IconModule, {
					name = BuilderIconsModule.Icon.MagnifyingGlass,
					size = WithDefaultsModuleResult.size,
					testId = `{WithDefaultsModuleResult.testId}--search-icon`
				})
			}),
			testId = `{WithDefaultsModuleResult.testId}--input`
		})
	})
end))