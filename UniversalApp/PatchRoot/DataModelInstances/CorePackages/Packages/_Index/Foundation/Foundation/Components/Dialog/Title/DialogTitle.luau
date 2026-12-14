local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local ConstantsModule = require(Foundation.Constants)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local UseDialogModule = require(script.Parent.Parent.useDialog)
local UseDialogVariantsFunction = require(script.Parent.Parent.useDialogVariants).useDialogVariants

local function DialogTitle(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), DialogTitle (copy), UseTokensModule (copy), UseDialogModule (copy), UseDialogVariantsFunction (copy), ConstantsModule (copy), TextModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(10, DialogTitle)
	local UseTokensModuleResult = UseTokensModule()
	local UseDialogModuleResult = UseDialogModule()
	local UseDialogVariantsResult = UseDialogVariantsFunction()
	local Tag = UseDialogVariantsResult.title.tag
	local NewMINLAYOUTORDER = ConstantsModule.MIN_LAYOUT_ORDER + 1
	local _UDim = if UseDialogModuleResult.hasHeroMedia then nil else UDim.new(0, UseDialogVariantsResult.closeAffordance.offset + UseTokensModuleResult.Size.Size_1000)
	local _UDim1 = if UseDialogModuleResult.hasHeroMedia then nil else UDim.new(0, UseTokensModuleResult.Size.Size_500)
	local CgResultEntry = CgResult[3]
	
	if CgResult[1] ~= _UDim or CgResult[2] ~= _UDim1 then
		CgResultEntry = { right = _UDim, top = _UDim1 }
		CgResult[1] = _UDim
		CgResult[2] = _UDim1
		CgResult[3] = CgResultEntry
	end
	local Text = ("" .. tostring(UseDialogModuleResult.testId)) .. "--title"
	local Tag1 = UseDialogVariantsResult.titleText.tag
	local _ = CgResult[9]
	local CgResultEntry1 = CgResult[10]
	
	if CgResult[4] ~= p1.text or CgResult[5] ~= Tag or CgResult[6] ~= Tag1 or CgResult[7] ~= CgResultEntry or CgResult[8] ~= Text then
		local JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, { tag = Tag1, Text = p1.text })
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(ViewModule, {
			tag = Tag,
			LayoutOrder = NewMINLAYOUTORDER,
			padding = CgResultEntry,
			testId = Text
		}, { Title = JsxResult })
		CgResult[4] = p1.text
		CgResult[5] = Tag
		CgResult[6] = Tag1
		CgResult[7] = CgResultEntry
		CgResult[8] = Text
		CgResult[9] = JsxResult
		CgResult[10] = CgResultEntry1
	end
	return CgResultEntry1
end

return DialogTitle