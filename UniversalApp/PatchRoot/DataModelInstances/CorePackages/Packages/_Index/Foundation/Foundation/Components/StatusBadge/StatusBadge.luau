local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseScaledValueModule = require(Foundation.Utility.useScaledValue)
local UseStatusBadgeVariantsModule = require(script.Parent.useStatusBadgeVariants)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = {
	testId = "--foundation-status-badge",
	variant = require(Foundation.Enums.StatusBadgeVariant).Standard,
	shape = require(Foundation.Enums.StatusBadgeShape).Utility,
	size = require(Foundation.Enums.StatusBadgeSize).Small
}

local function StatusBadge(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), StatusBadge (copy), WithDefaultsModule (copy), config (copy), UseStatusBadgeVariantsModule (copy), UseTokensModule (copy), UseScaledValueModule (copy), WithCommonPropsModule (copy), ViewModule (copy), TextModule (copy), ReactModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(28, StatusBadge)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseStatusBadgeVariantsModuleResult = UseStatusBadgeVariantsModule(UseTokensModule(), WithDefaultsModuleResult.variant, WithDefaultsModuleResult.shape, WithDefaultsModuleResult.size)
	local UseScaledValueModuleResult = UseScaledValueModule(200)
	local Tag = UseStatusBadgeVariantsModuleResult.container.tag
	local CgResultEntry = CgResult[4]
	
	if CgResult[1] ~= Ref or CgResult[2] ~= WithDefaultsModuleResult or CgResult[3] ~= Tag then
		CgResultEntry = WithCommonPropsModule(WithDefaultsModuleResult, {
			tag = UseStatusBadgeVariantsModuleResult.container.tag,
			ref = Ref
		})
		CgResult[1] = Ref
		CgResult[2] = WithDefaultsModuleResult
		CgResult[3] = Tag
		CgResult[4] = CgResultEntry
	end
	local Tag1 = UseStatusBadgeVariantsModuleResult.content.tag
	local Layout = nil
	
	if UseStatusBadgeVariantsModuleResult.content.gap then
		local _UDim = UDim.new(0, UseStatusBadgeVariantsModuleResult.content.gap)
		local CgResultEntry1 = CgResult[6]
		
		if CgResult[5] ~= _UDim then
			CgResultEntry1 = {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = _UDim
			}
			CgResult[5] = _UDim
			CgResult[6] = CgResultEntry1
		end
		Layout = CgResultEntry1
	else
		Layout = nil
	end
	local Text = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--content"
	local Tag11 = UseStatusBadgeVariantsModuleResult.statusLight.tag
	local Text1 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--status-light"
	local Tag2 = UseStatusBadgeVariantsModuleResult.dot.tag
	local Text2 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--dot"
	local _ = CgResult[11]
	local CgResultEntry2 = CgResult[12]
	
	if CgResult[7] ~= Tag2 or CgResult[8] ~= Tag11 or CgResult[9] ~= Text1 or CgResult[10] ~= Text2 then
		local JsxResult = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Tag2, testId = Text2 })
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(ViewModule, { LayoutOrder = 1, tag = Tag11, testId = Text1 }, { Dot = JsxResult })
		CgResult[7] = Tag2
		CgResult[8] = Tag11
		CgResult[9] = Text1
		CgResult[10] = Text2
		CgResult[11] = JsxResult
		CgResult[12] = CgResultEntry2
	end
	local Text3 = WithDefaultsModuleResult.text
	local Tag3 = UseStatusBadgeVariantsModuleResult.text.tag
	local Style = UseStatusBadgeVariantsModuleResult.text.style
	local _Vector2 = Vector2.new(UseScaledValueModuleResult, 1e999)
	local CgResultEntry3 = CgResult[14]
	
	if CgResult[13] ~= _Vector2 then
		CgResultEntry3 = { MaxSize = _Vector2 }
		CgResult[13] = _Vector2
		CgResult[14] = CgResultEntry3
	end
	local Text31 = ("" .. tostring(WithDefaultsModuleResult.testId)) .. "--text"
	local JsxResult = CgResult[20]
	
	if CgResult[15] ~= Text3 or CgResult[16] ~= Style or CgResult[17] ~= Tag3 or CgResult[18] ~= CgResultEntry3 or CgResult[19] ~= Text31 then
		JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, {
			LayoutOrder = 2,
			Text = Text3,
			tag = Tag3,
			textStyle = Style,
			sizeConstraint = CgResultEntry3,
			testId = Text31
		})
		CgResult[15] = Text3
		CgResult[16] = Style
		CgResult[17] = Tag3
		CgResult[18] = CgResultEntry3
		CgResult[19] = Text31
		CgResult[20] = JsxResult
	end
	local _ = CgResult[27]
	local CgResultEntry31 = CgResult[28]
	
	if CgResult[21] ~= Tag1 or CgResult[22] ~= CgResultEntry or CgResult[23] ~= Layout or CgResult[24] ~= Text or CgResult[25] ~= CgResultEntry2 or CgResult[26] ~= JsxResult then
		local JsxResult1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = 1,
			tag = Tag1,
			layout = Layout,
			testId = Text
		}, { StatusLight = CgResultEntry2, Text = JsxResult })
		CgResultEntry31 = ReactModule.createElement(ViewModule, CgResultEntry, { Content = JsxResult1 })
		CgResult[21] = Tag1
		CgResult[22] = CgResultEntry
		CgResult[23] = Layout
		CgResult[24] = Text
		CgResult[25] = CgResultEntry2
		CgResult[26] = JsxResult
		CgResult[27] = JsxResult1
		CgResult[28] = CgResultEntry31
	end
	return CgResultEntry31
end

return ReactModule.memo(ReactModule.forwardRef(StatusBadge))