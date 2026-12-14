local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local _ = require(Foundation.Enums.PaginationDirection)
local _ = require(Foundation.Enums.PaginationSize)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local NavControlsModule = require(script.Parent.NavControls)
local _ = require(script.Parent.Parent.usePaginationSelectionChain)

local function NavPaginationLayout(p1, Ref)
	-- upvalues: ReactCompilerRuntimeModule (copy), NavPaginationLayout (copy), WithCommonPropsModule (copy), NavControlsModule (copy), ReactModule (copy), ViewModule (copy)
	local CgResult = ReactCompilerRuntimeModule.cg(20, NavPaginationLayout)
	local CgResultEntry = CgResult[12]
	
	if CgResult[10] ~= p1 or CgResult[11] ~= Ref then
		CgResultEntry = WithCommonPropsModule(p1, { tag = "row align-y-center gap-small auto-xy", ref = Ref })
		CgResult[10] = p1
		CgResult[11] = Ref
		CgResult[12] = CgResultEntry
	end
	local IsNotCgResultEntryMatch = CgResult[1] ~= p1.hasFirstLastButtons
	local IsNotCgResultEntryMatch1 = CgResult[2] ~= p1.isBackDisabled
	local IsNotCgResultEntryMatch2 = CgResult[3] ~= p1.isFirstDisabled
	local IsNotCgResultEntryMatch3 = CgResult[4] ~= p1.isForwardDisabled
	local IsNotCgResultEntryMatch4 = CgResult[5] ~= p1.isLastDisabled
	local IsNotCgResultEntryMatch5 = CgResult[6] ~= p1.onDirectionActivated
	local IsNotCgResultEntryMatch6 = CgResult[7] ~= p1.selection
	local IsNotCgResultEntryMatch7 = CgResult[8] ~= p1.size
	local IsNotCgResultEntryMatch8 = CgResult[9] ~= p1.testId
	local CgResultEntry1 = CgResult[13]
	
	if IsNotCgResultEntryMatch or IsNotCgResultEntryMatch1 or IsNotCgResultEntryMatch2 or IsNotCgResultEntryMatch3 or IsNotCgResultEntryMatch4 or IsNotCgResultEntryMatch5 or IsNotCgResultEntryMatch6 or IsNotCgResultEntryMatch7 or IsNotCgResultEntryMatch8 then
		CgResultEntry1 = ReactCompilerRuntimeModule.jsx(NavControlsModule, {
			side = "start",
			LayoutOrder = 1,
			size = p1.size,
			isFirstDisabled = p1.isFirstDisabled,
			isBackDisabled = p1.isBackDisabled,
			isForwardDisabled = p1.isForwardDisabled,
			isLastDisabled = p1.isLastDisabled,
			onDirectionActivated = p1.onDirectionActivated,
			hasFirstLastButtons = p1.hasFirstLastButtons,
			testId = p1.testId,
			selection = p1.selection
		})
		CgResult[13] = CgResultEntry1
	end
	local LayoutOrder: number = if p1.pageContent then 3 else 2
	local CgResultEntry2 = CgResult[15]
	
	if IsNotCgResultEntryMatch or IsNotCgResultEntryMatch1 or IsNotCgResultEntryMatch2 or IsNotCgResultEntryMatch3 or IsNotCgResultEntryMatch4 or IsNotCgResultEntryMatch5 or IsNotCgResultEntryMatch6 or IsNotCgResultEntryMatch7 or IsNotCgResultEntryMatch8 or CgResult[14] ~= LayoutOrder then
		CgResultEntry2 = ReactCompilerRuntimeModule.jsx(NavControlsModule, {
			side = "end",
			size = p1.size,
			LayoutOrder = LayoutOrder,
			isFirstDisabled = p1.isFirstDisabled,
			isBackDisabled = p1.isBackDisabled,
			isForwardDisabled = p1.isForwardDisabled,
			isLastDisabled = p1.isLastDisabled,
			onDirectionActivated = p1.onDirectionActivated,
			hasFirstLastButtons = p1.hasFirstLastButtons,
			testId = p1.testId,
			selection = p1.selection
		})
		CgResult[14] = LayoutOrder
		CgResult[15] = CgResultEntry2
	end
	if IsNotCgResultEntryMatch then
		CgResult[1] = p1.hasFirstLastButtons
	end
	if IsNotCgResultEntryMatch1 then
		CgResult[2] = p1.isBackDisabled
	end
	if IsNotCgResultEntryMatch2 then
		CgResult[3] = p1.isFirstDisabled
	end
	if IsNotCgResultEntryMatch3 then
		CgResult[4] = p1.isForwardDisabled
	end
	if IsNotCgResultEntryMatch4 then
		CgResult[5] = p1.isLastDisabled
	end
	if IsNotCgResultEntryMatch5 then
		CgResult[6] = p1.onDirectionActivated
	end
	if IsNotCgResultEntryMatch6 then
		CgResult[7] = p1.selection
	end
	if IsNotCgResultEntryMatch7 then
		CgResult[8] = p1.size
	end
	if IsNotCgResultEntryMatch8 then
		CgResult[9] = p1.testId
	end
	local CgResultEntry3 = CgResult[20]
	
	if CgResult[16] ~= p1.pageContent or CgResult[17] ~= CgResultEntry or CgResult[18] ~= CgResultEntry1 or CgResult[19] ~= CgResultEntry2 then
		CgResultEntry3 = ReactModule.createElement(ViewModule, CgResultEntry, {
			LeftNav = CgResultEntry1,
			PageContent = p1.pageContent,
			RightNav = CgResultEntry2
		})
		CgResult[16] = p1.pageContent
		CgResult[17] = CgResultEntry
		CgResult[18] = CgResultEntry1
		CgResult[19] = CgResultEntry2
		CgResult[20] = CgResultEntry3
	end
	return CgResultEntry3
end

ReactCompilerRuntimeModule.am(NavPaginationLayout, true)

return ReactModule.memo(ReactModule.forwardRef(NavPaginationLayout))