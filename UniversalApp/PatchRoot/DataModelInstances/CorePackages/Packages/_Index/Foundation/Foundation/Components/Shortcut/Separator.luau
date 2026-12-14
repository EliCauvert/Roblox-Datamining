local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local ShortcutSeparatorModule = require(Foundation.Enums.ShortcutSeparator)
local _ = require(script.Parent.useShortcutVariants)
local config = {
	[ShortcutSeparatorModule.Or] = "/",
	[ShortcutSeparatorModule.More] = "…"
}

local function Separator(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), Separator (copy), config (copy), TextModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(5, Separator)
	local Entry = config[Frame.separator]
	local CgResultEntry = CgResult[5]
	
	if CgResult[1] ~= Frame.LayoutOrder or CgResult[2] ~= Frame.testId or CgResult[3] ~= Frame.variantProps.separator.tag or CgResult[4] ~= Entry then
		CgResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
			Text = Entry,
			tag = Frame.variantProps.separator.tag,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		})
		local TestId = Frame.testId
		local Tag = Frame.variantProps.separator.tag
		CgResult[1] = Frame.LayoutOrder
		CgResult[2] = TestId
		CgResult[3] = Tag
		CgResult[4] = Entry
		CgResult[5] = CgResultEntry
	end
	return CgResultEntry
end

ReactCompilerRuntimeModule.am(Separator, { "LayoutOrder", "separator", "testId", "variantProps" })

return Separator