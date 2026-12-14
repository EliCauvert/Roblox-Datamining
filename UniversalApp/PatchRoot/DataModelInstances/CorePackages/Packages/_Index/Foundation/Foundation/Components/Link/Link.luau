local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local ControlStateModule = require(Foundation.Enums.ControlState)
local InputSizeModule = require(Foundation.Enums.InputSize)
local LinkVariantModule = require(Foundation.Enums.LinkVariant)
local StateLayerAffordanceModule = require(Foundation.Enums.StateLayerAffordance)
local TextOverflowModule = require(Foundation.Enums.TextOverflow)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local EscapeRichTextModule = require(Foundation.Utility.escapeRichText)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local UseLinkVariantsModule = require(script.Parent.useLinkVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local config = {
	[ControlStateModule.Hover] = true,
	[ControlStateModule.Pressed] = true,
	[ControlStateModule.Selected] = true,
	[ControlStateModule.SelectedPressed] = true
}
local config1 = {
	hasUnderline = false,
	testId = "--foundation-link",
	variant = LinkVariantModule.Standard,
	size = InputSizeModule.Medium,
	textOverflow = TextOverflowModule.None
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config1 (copy), UseTokensModule (copy), UseLinkVariantsModule (copy), ReactModule (copy), config (copy), WithCommonPropsModule (copy), StateLayerAffordanceModule (copy), EscapeRichTextModule (copy), TextModule (copy), ViewModule (copy)
	local UseTokensModuleResult = nil
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(11)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config1)
	UseTokensModuleResult = UseTokensModule()
	local UseLinkVariantsModuleResult = UseLinkVariantsModule(UseTokensModuleResult, WithDefaultsModuleResult.size, WithDefaultsModuleResult.variant, WithDefaultsModuleResult.textOverflow)
	local Style = UseLinkVariantsModuleResult.content.style
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	Callback = UseStateResult2
	local HasUnderline = WithDefaultsModuleResult.hasUnderline or UseStateResult
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult, {
		tag = UseLinkVariantsModuleResult.container.tag,
		cursor = ReactModule.useMemo(function()
			-- upvalues: UseTokensModuleResult (ref)
			return {
				radius = UDim.new(0, UseTokensModuleResult.Radius.XSmall),
				offset = UseTokensModuleResult.Size.Size_50,
				borderWidth = UseTokensModuleResult.Stroke.Standard
			}
		end, { UseTokensModuleResult }),
		stateLayer = { affordance = StateLayerAffordanceModule.None },
		onActivated = WithDefaultsModuleResult.onActivated,
		onStateChanged = ReactModule.useCallback(function(p2)
			-- upvalues: Callback (ref), config (upval)
			Callback(config[p2] == true)
		end, {}),
		selection = {
			Selectable = WithDefaultsModuleResult.Selectable,
			NextSelectionUp = WithDefaultsModuleResult.NextSelectionUp,
			NextSelectionDown = WithDefaultsModuleResult.NextSelectionDown,
			NextSelectionLeft = WithDefaultsModuleResult.NextSelectionLeft,
			NextSelectionRight = WithDefaultsModuleResult.NextSelectionRight
		},
		ref = Ref
	})
	local Text = if HasUnderline then ("<u>" .. tostring((EscapeRichTextModule(WithDefaultsModuleResult.text)))) .. "</u>" else WithDefaultsModuleResult.text
	local Tag = UseLinkVariantsModuleResult.text.tag
	local StyleColor3 = Style.Color3
	local Transparency = Style.Transparency
	local CResultEntry = CResult[3]
	
	if CResult[1] ~= StyleColor3 or CResult[2] ~= Transparency then
		CResultEntry = { Color3 = StyleColor3, Transparency = Transparency }
		CResult[1] = StyleColor3
		CResult[2] = Transparency
		CResult[3] = CResultEntry
	end
	local Text1 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--text"
	local _ = CResult[10]
	local CResultEntry1 = CResult[11]
	
	if CResult[4] ~= Tag or CResult[5] ~= HasUnderline or CResult[6] ~= WithCommonPropsModuleResult or CResult[7] ~= Text or CResult[8] ~= CResultEntry or CResult[9] ~= Text1 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 1,
			Text = Text,
			RichText = HasUnderline,
			tag = Tag,
			textStyle = CResultEntry,
			testId = Text1
		})
		CResultEntry1 = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Text = JsxResult })
		CResult[4] = Tag
		CResult[5] = HasUnderline
		CResult[6] = WithCommonPropsModuleResult
		CResult[7] = Text
		CResult[8] = CResultEntry
		CResult[9] = Text1
		CResult[10] = JsxResult
		CResult[11] = CResultEntry1
	end
	return CResultEntry1
end))