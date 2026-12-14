local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local UseDialogVariantsFunction = require(script.Parent.Parent.useDialogVariants).useDialogVariants
local UseDialogModule = require(script.Parent.Parent.useDialog)

local function DialogText(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), DialogText (copy), UseDialogVariantsFunction (copy), UseDialogModule (copy), TextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(5, DialogText)
	local Tag = UseDialogVariantsFunction().contentText.tag
	local Text = ("" .. tostring(UseDialogModule().testId)) .. "--text"
	local CgResultEntry = CgResult[5]
	
	if CgResult[1] ~= Frame.LayoutOrder or CgResult[2] ~= Frame.Text or CgResult[3] ~= Tag or CgResult[4] ~= Text then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
			RichText = true,
			Text = Frame.Text,
			tag = Tag,
			LayoutOrder = Frame.LayoutOrder,
			testId = Text
		})
		local Text1 = Frame.Text
		CgResult[1] = Frame.LayoutOrder
		CgResult[2] = Text1
		CgResult[3] = Tag
		CgResult[4] = Text
		CgResult[5] = CgResultEntry
	end
	return CgResultEntry
end

return DialogText