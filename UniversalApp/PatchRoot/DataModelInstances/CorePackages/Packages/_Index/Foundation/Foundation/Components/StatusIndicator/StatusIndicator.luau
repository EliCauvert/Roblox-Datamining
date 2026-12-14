local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local ReactIsModule = require(Parent.ReactIs)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local DevAssertModule = require(Foundation.Utility.devAssert)
local UseStatusIndicatorVariantsModule = require(script.Parent.useStatusIndicatorVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local StatusIndicatorSizeModule = require(Foundation.Enums.StatusIndicatorSize)
local StatusIndicatorVariantModule = require(Foundation.Enums.StatusIndicatorVariant)
local StatusIndicatorShapeModule = require(Foundation.Enums.StatusIndicatorShape)
local ValidNumericVariantsModule = require(script.Parent.ValidNumericVariants)
local config = {
	max = 1e999,
	testId = "--foundation-status-indicator",
	variant = StatusIndicatorVariantModule.Standard,
	shape = StatusIndicatorShapeModule.Circle,
	size = StatusIndicatorSizeModule.Small
}
local list = {
	function(p1, _): boolean
		-- upvalues: ValidNumericVariantsModule (copy)
		return ValidNumericVariantsModule[p1] == true
	end
}

return ReactModule.memo(ReactModule.forwardRef(function(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), StatusIndicatorShapeModule (copy), DevAssertModule (copy), ValidNumericVariantsModule (copy), DashModule (copy), list (copy), UseTokensModule (copy), UseStatusIndicatorVariantsModule (copy), ReactModule (copy), WithCommonPropsModule (copy), ReactIsModule (copy), TextModule (copy), ViewModule (copy)
	local WithDefaultsModuleResult1 = nil
	local CResult = ReactCompilerRuntimeModule.c(21)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	WithDefaultsModuleResult1 = WithDefaultsModuleResult
	local Circle = if WithDefaultsModuleResult1.value then StatusIndicatorShapeModule.Circle else WithDefaultsModuleResult1.shape
	
	if WithDefaultsModuleResult1.value ~= nil then
		DevAssertModule(ValidNumericVariantsModule[WithDefaultsModuleResult1.variant], (("" .. tostring(WithDefaultsModuleResult1.variant)) .. " is not a supported numeric variant. The following are valid numeric variants: ") .. tostring((table.concat(DashModule.filter(DashModule.keys(ValidNumericVariantsModule), list[1]), ","))))
	end
	local HasValue = WithDefaultsModuleResult1.value ~= nil
	local UseStatusIndicatorVariantsModuleResult = UseStatusIndicatorVariantsModule(UseTokensModule(), WithDefaultsModuleResult1.variant, HasValue, Circle, WithDefaultsModuleResult1.size, WithDefaultsModuleResult1.mask)
	local UseResult = ReactModule.useCallback(function(p2): string
		-- upvalues: WithDefaultsModuleResult1 (ref)
		return if WithDefaultsModuleResult1.max and WithDefaultsModuleResult1.max < p2 then `{WithDefaultsModuleResult1.max}+` else tostring(p2)
	end, { WithDefaultsModuleResult1.max })
	local WithCommonPropsModuleResult = WithCommonPropsModule(WithDefaultsModuleResult1, {
		tag = UseStatusIndicatorVariantsModuleResult.container.tag,
		backgroundStyle = if UseStatusIndicatorVariantsModuleResult.container.backgroundStyle then UseStatusIndicatorVariantsModuleResult.container.backgroundStyle else nil,
		stroke = if WithDefaultsModuleResult1.mask then UseStatusIndicatorVariantsModuleResult.stroke else nil,
		ref = Ref,
		Size = UseStatusIndicatorVariantsModuleResult.container.size
	})
	local Text = nil
	
	if HasValue and UseStatusIndicatorVariantsModuleResult.content.style then
		local UseResultResult = nil
		if ReactIsModule.isBinding(WithDefaultsModuleResult1.value) then
			local Value = WithDefaultsModuleResult1.value
			local Value1 = WithDefaultsModuleResult.value
			local CResultEntry = CResult[3]
			
			if CResult[1] ~= Value1 or CResult[2] ~= UseResult then
				CResultEntry = Value.map(Value, UseResult)
				CResult[1] = Value1
				CResult[2] = UseResult
				CResult[3] = CResultEntry
			end
			UseResultResult = CResultEntry
		else
			UseResultResult = UseResult(WithDefaultsModuleResult1.value)
		end
		local Style = UseStatusIndicatorVariantsModuleResult.content.style
		local ContentFont = UseStatusIndicatorVariantsModuleResult.content.font
		local FontSize = UseStatusIndicatorVariantsModuleResult.content.typography.FontSize
		local LineHeight = UseStatusIndicatorVariantsModuleResult.content.typography.LineHeight
		local CResultEntry = CResult[7]
		
		if CResult[4] ~= ContentFont or CResult[5] ~= FontSize or CResult[6] ~= LineHeight then
			CResultEntry = {
				Font = ContentFont,
				FontSize = FontSize,
				LineHeight = LineHeight
			}
			CResult[4] = ContentFont
			CResult[5] = FontSize
			CResult[6] = LineHeight
			CResult[7] = CResultEntry
		end
		local Tag = UseStatusIndicatorVariantsModuleResult.content.tag
		local Text1 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--text"
		local CResultEntry1 = CResult[13]
		
		if CResult[8] ~= Style or CResult[9] ~= Tag or CResult[10] ~= UseResultResult or CResult[11] ~= CResultEntry or CResult[12] ~= Text1 then
			CResultEntry1 = ReactCompilerRuntimeModule.jsx(TextModule, {
				Text = UseResultResult,
				textStyle = Style,
				fontStyle = CResultEntry,
				tag = Tag,
				testId = Text1
			})
			CResult[8] = Style
			CResult[9] = Tag
			CResult[10] = UseResultResult
			CResult[11] = CResultEntry
			CResult[12] = Text1
			CResult[13] = CResultEntry1
		end
		Text = CResultEntry1
	else
		Text = nil
	end
	local InnerRing = nil
	if Circle == StatusIndicatorShapeModule.Ring and UseStatusIndicatorVariantsModuleResult.ring then
		local Tag = UseStatusIndicatorVariantsModuleResult.ring.tag
		local Size = UseStatusIndicatorVariantsModuleResult.ring.size
		local Text2 = ("" .. tostring(WithDefaultsModuleResult1.testId)) .. "--ring"
		local JsxResult = CResult[17]
		
		if CResult[14] ~= Size or CResult[15] ~= Tag or CResult[16] ~= Text2 then
			JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { tag = Tag, Size = Size, testId = Text2 })
			CResult[14] = Size
			CResult[15] = Tag
			CResult[16] = Text2
			CResult[17] = JsxResult
		end
		InnerRing = JsxResult
	else
		InnerRing = nil
	end
	local Element = CResult[21]
	
	if CResult[18] ~= WithCommonPropsModuleResult or (CResult[19] ~= Text or CResult[20] ~= InnerRing) then
		Element = ReactModule.createElement(ViewModule, WithCommonPropsModuleResult, { Text = Text, InnerRing = InnerRing })
		CResult[18] = WithCommonPropsModuleResult
		CResult[19] = Text
		CResult[20] = InnerRing
		CResult[21] = Element
	end
	return Element
end))