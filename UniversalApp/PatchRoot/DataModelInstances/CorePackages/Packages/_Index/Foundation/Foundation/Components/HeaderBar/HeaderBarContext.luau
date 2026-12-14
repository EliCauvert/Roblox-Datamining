local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Enums.HeaderBarSlot)
local Context = require(Foundation.Parent.React).createContext({ testId = "" })

local function HeaderBarProvider(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), Context (copy)
	local CResult = ReactCompilerRuntimeModule.c(9)
	local CResultEntry = CResult[6]
	
	if CResult[1] ~= p1.leadingWidth or CResult[2] ~= p1.onSideWidthChanged or CResult[3] ~= p1.slot or CResult[4] ~= p1.testId or CResult[5] ~= p1.trailingWidth then
		CResultEntry = {
			testId = p1.testId,
			slot = p1.slot,
			leadingWidth = p1.leadingWidth,
			trailingWidth = p1.trailingWidth,
			onSideWidthChanged = p1.onSideWidthChanged
		}
		local OnSideWidthChanged = p1.onSideWidthChanged
		local Slot = p1.slot
		local TestId = p1.testId
		local TrailingWidth = p1.trailingWidth
		CResult[1] = p1.leadingWidth
		CResult[2] = OnSideWidthChanged
		CResult[3] = Slot
		CResult[4] = TestId
		CResult[5] = TrailingWidth
		CResult[6] = CResultEntry
	end
	local Children = p1.children
	local CResultEntry1 = CResult[9]
	
	if CResult[7] ~= p1.children or CResult[8] ~= CResultEntry then
		CResultEntry1 = ReactCompilerRuntimeModule.jsx(Context.Provider, { value = CResultEntry }, Children)
		CResult[7] = p1.children
		CResult[8] = CResultEntry
		CResult[9] = CResultEntry1
	end
	return CResultEntry1
end

ReactCompilerRuntimeModule.am(HeaderBarProvider, {
	"children", "leadingWidth", "onSideWidthChanged", "slot", "testId",
	"trailingWidth"
})

return { Context = Context, Provider = HeaderBarProvider }