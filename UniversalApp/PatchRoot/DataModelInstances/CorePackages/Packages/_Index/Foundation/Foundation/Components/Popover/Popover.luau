local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local PopoverContextModule = require(script.Parent.PopoverContext)
local _ = require(Foundation.Utility.Plugin.StudioUri)
local _ = require(Foundation.Components.Types)
local config = { testId = "--foundation-popover" }

local function Popover(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), ReactModule (copy), PopoverContextModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(10)
	local WithDefaultsModuleResult = WithDefaultsModule(p1, config)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local IsOpen = WithDefaultsModuleResult.isOpen
	local TestId = WithDefaultsModuleResult.testId
	local CResultEntry = CResult[5]
	
	if CResult[1] ~= IsOpen or CResult[2] ~= TestId or CResult[3] ~= UseStateResult or CResult[4] ~= UseStateResult1 then
		CResultEntry = {
			anchor = UseStateResult,
			setAnchor = UseStateResult2,
			anchorUri = UseStateResult1,
			setAnchorUri = UseStateResult2_1,
			isOpen = WithDefaultsModuleResult.isOpen,
			testId = WithDefaultsModuleResult.testId
		}
		CResult[1] = IsOpen
		CResult[2] = TestId
		CResult[3] = UseStateResult
		CResult[4] = UseStateResult1
		CResult[5] = CResultEntry
	end
	local CResultEntry1 = CResult[7]
	
	if CResult[6] ~= CResultEntry then
		CResultEntry1 = { value = CResultEntry }
		CResult[6] = CResultEntry
		CResult[7] = CResultEntry1
	end
	local Children = WithDefaultsModuleResult.children
	local Children1 = WithDefaultsModuleResult.children
	local CResultEntry2 = CResult[10]
	
	if CResult[8] ~= Children1 or CResult[9] ~= CResultEntry1 then
		CResultEntry2 = ReactModule.createElement(PopoverContextModule.Provider, CResultEntry1, Children)
		CResult[8] = Children1
		CResult[9] = CResultEntry1
		CResult[10] = CResultEntry2
	end
	return CResultEntry2
end

ReactCompilerRuntimeModule.am(Popover, true)

return Popover