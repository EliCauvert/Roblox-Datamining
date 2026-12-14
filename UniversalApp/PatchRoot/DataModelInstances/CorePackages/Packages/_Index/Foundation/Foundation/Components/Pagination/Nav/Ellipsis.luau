local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local TextModule = require(Foundation.Components.Text)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.PaginationSize)
local PaginationUtilsModule = require(script.Parent.Parent.paginationUtils)

local function Ellipsis(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), Ellipsis (copy), PaginationUtilsModule (copy), TextModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(6, Ellipsis)
	local CircularSlotTag = PaginationUtilsModule.getCircularSlotTag(Frame.slotSize)
	local PageLabelTag = PaginationUtilsModule.getPageLabelTag(Frame.slotSize)
	local _ = CgResult[5]
	local CgResultEntry = CgResult[6]
	
	if CgResult[1] ~= Frame.LayoutOrder or CgResult[2] ~= Frame.testId or CgResult[3] ~= CircularSlotTag or CgResult[4] ~= PageLabelTag then
		local JsxResult = ReactCompilerRuntimeModule.jsx(TextModule, { Text = "...", LayoutOrder = 1, tag = PageLabelTag })
		CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			LayoutOrder = Frame.LayoutOrder,
			tag = CircularSlotTag,
			testId = Frame.testId
		}, { Text = JsxResult })
		local TestId = Frame.testId
		CgResult[1] = Frame.LayoutOrder
		CgResult[2] = TestId
		CgResult[3] = CircularSlotTag
		CgResult[4] = PageLabelTag
		CgResult[5] = JsxResult
		CgResult[6] = CgResultEntry
	end
	return CgResultEntry
end

return ReactModule.memo(Ellipsis)