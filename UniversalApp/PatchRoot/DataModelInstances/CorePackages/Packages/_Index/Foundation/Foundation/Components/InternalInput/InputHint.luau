local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local InputLabelSizeModule = require(Foundation.Enums.InputLabelSize)
local Medium = InputLabelSizeModule.Medium

local function InputHint(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), Medium (copy), ReactModule (copy), InputLabelSizeModule (copy), TextModule (copy)
	local Size = nil
	local CResult = ReactCompilerRuntimeModule.c(6)
	Size = Frame.size or Medium
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Frame (copy), Size (ref), InputLabelSizeModule (upval)
		return {
			["size-0 auto-xy text-wrap text-align-x-left text-align-y-top"] = true,
			["content-muted"] = Frame.isDisabled,
			["content-default"] = not Frame.isDisabled,
			["text-caption-small"] = Size == InputLabelSizeModule.Small or Size == InputLabelSizeModule.XSmall,
			["text-caption-medium"] = Size == InputLabelSizeModule.Medium or Size == InputLabelSizeModule.Large
		}
	end, { Frame.isDisabled, Size })
	local Text = Frame.text
	local TestId = Frame.testId
	local LayoutOrder = Frame.LayoutOrder
	local Padding = Frame.padding
	local CResultEntry = CResult[6]
	
	if CResult[1] ~= Frame.LayoutOrder or CResult[2] ~= Frame.padding or CResult[3] ~= Frame.testId or CResult[4] ~= Frame.text or CResult[5] ~= UseMemoResult then
		CResultEntry = ReactCompilerRuntimeModule.jsx(TextModule, {
			Text = Text,
			tag = UseMemoResult,
			testId = TestId,
			LayoutOrder = LayoutOrder,
			padding = Padding
		})
		local Padding1 = Frame.padding
		local TestId1 = Frame.testId
		local Text1 = Frame.text
		CResult[1] = Frame.LayoutOrder
		CResult[2] = Padding1
		CResult[3] = TestId1
		CResult[4] = Text1
		CResult[5] = UseMemoResult
		CResult[6] = CResultEntry
	end
	return CResultEntry
end

ReactCompilerRuntimeModule.am(InputHint, {
	"LayoutOrder", "isDisabled", "padding", "size", "testId", "text"
})

return ReactModule.memo(InputHint)