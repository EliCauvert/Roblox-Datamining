local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(Foundation.Enums.Breakpoint)
local FlagsModule = require(Foundation.Utility.Flags)
local HeaderBarContextModule = require(Foundation.Components.HeaderBar.HeaderBarContext)
local HeaderBarSlotModule = require(Foundation.Enums.HeaderBarSlot)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local ConstantsModule = require(Foundation.Components.HeaderBar.constants)
local UseViewportBreakpointModule = require(Foundation.Providers.Responsive.Hooks.useViewportBreakpoint)
local WithCommonPropsModule = require(Foundation.Utility.withCommonProps)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local config = { hasBackground = true, testId = "--foundation-header-bar" }

return ReactModule.memo(function(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), WithDefaultsModule (copy), config (copy), UseViewportBreakpointModule (copy), FlagsModule (copy), ReactModule (copy), HeaderBarSlotModule (copy), ConstantsModule (copy), WithCommonPropsModule (copy), HeaderBarContextModule (copy), ViewModule (copy)
	local Callback = nil
	local CResult = ReactCompilerRuntimeModule.c(32)
	local CResultEntry = CResult[2]
	
	if CResult[1] ~= p1 then
		CResultEntry = WithDefaultsModule(p1, config)
		CResult[1] = p1
		CResult[2] = CResultEntry
	end
	local UseViewportBreakpointModuleResult = UseViewportBreakpointModule()
	
	if FlagsModule.FoundationHeaderBarSlotSizing then
		local CResultEntry1 = CResult[16]
		
		if CResult[15] ~= true then
			CResultEntry1 = { leading = 0, trailing = 0 }
			CResult[15] = true
			CResult[16] = CResultEntry1
		end
		local UseStateResult, UseStateResult2 = ReactModule.useState(CResultEntry1)
		Callback = UseStateResult2
		local CResultEntry3: (any, any) -> () = CResult[18]
		
		if CResult[17] ~= true then
			CResultEntry3 = function(Leading, p2)
				-- upvalues: Callback (ref), HeaderBarSlotModule (upval)
				Callback(function(p3)
					-- upvalues: Leading (copy), HeaderBarSlotModule (upval), p2 (copy)
					local Leading1 = if Leading == HeaderBarSlotModule.Leading then p2 else p3.leading
					local Trailing = if Leading == HeaderBarSlotModule.Trailing then p2 else p3.trailing
					
					return if Leading1 == p3.leading and Trailing == p3.trailing then p3 else { leading = Leading1, trailing = Trailing }
				end)
			end
			
			CResult[17] = true
			CResult[18] = CResultEntry3
		end
		local CResultEntry4 = CResult[21]
		
		if CResult[19] ~= CResultEntry or CResult[20] ~= UseViewportBreakpointModuleResult then
			local HasBackground = CResultEntry.hasBackground
			local CResultEntry5 = CResult[24]
			
			if CResult[22] ~= HasBackground or CResult[23] ~= UseViewportBreakpointModuleResult then
				CResultEntry5 = {
					["padding-x-medium"] = true,
					["bg-surface-0"] = CResultEntry.hasBackground,
					["size-full-" .. tostring(ConstantsModule.SIZE_BY_BREAKPOINT[UseViewportBreakpointModuleResult])] = true
				}
				CResult[22] = HasBackground
				CResult[23] = UseViewportBreakpointModuleResult
				CResult[24] = CResultEntry5
			end
			CResultEntry4 = WithCommonPropsModule(CResultEntry, { tag = CResultEntry5 })
			CResult[19] = CResultEntry
			CResult[20] = UseViewportBreakpointModuleResult
			CResult[21] = CResultEntry4
		end
		local TestId = CResultEntry.testId
		local Children = CResultEntry.children
		local CResultEntry6 = CResult[29]
		
		if CResult[25] ~= Children or CResult[26] ~= TestId or CResult[27] ~= UseStateResult.leading or CResult[28] ~= UseStateResult.trailing then
			CResultEntry6 = ReactCompilerRuntimeModule.jsx(HeaderBarContextModule.Provider, {
				testId = TestId,
				leadingWidth = UseStateResult.leading,
				trailingWidth = UseStateResult.trailing,
				onSideWidthChanged = CResultEntry3
			}, Children)
			local Trailing = UseStateResult.trailing
			CResult[25] = Children
			CResult[26] = TestId
			CResult[27] = UseStateResult.leading
			CResult[28] = Trailing
			CResult[29] = CResultEntry6
		end
		local CResultEntry7 = CResult[32]
		
		if CResult[30] ~= CResultEntry4 or CResult[31] ~= CResultEntry6 then
			CResultEntry7 = ReactModule.createElement(ViewModule, CResultEntry4, CResultEntry6)
			CResult[30] = CResultEntry4
			CResult[31] = CResultEntry6
			CResult[32] = CResultEntry7
		end
		return CResultEntry7
	else
		local CResultEntry2 = CResult[5]
		
		if CResult[3] ~= CResultEntry or CResult[4] ~= UseViewportBreakpointModuleResult then
			local HasBackground = CResultEntry.hasBackground
			local CResultEntry8 = CResult[8]
			
			if CResult[6] ~= HasBackground or CResult[7] ~= UseViewportBreakpointModuleResult then
				CResultEntry8 = {
					["row flex-between gap-small padding-medium"] = true,
					["bg-surface-0"] = CResultEntry.hasBackground,
					["size-full-" .. tostring(ConstantsModule.SIZE_BY_BREAKPOINT[UseViewportBreakpointModuleResult])] = true
				}
				CResult[6] = HasBackground
				CResult[7] = UseViewportBreakpointModuleResult
				CResult[8] = CResultEntry8
			end
			CResultEntry2 = WithCommonPropsModule(CResultEntry, { tag = CResultEntry8 })
			CResult[3] = CResultEntry
			CResult[4] = UseViewportBreakpointModuleResult
			CResult[5] = CResultEntry2
		end
		local TestId = CResultEntry.testId
		local Children = CResultEntry.children
		local CResultEntry9 = CResult[11]
		
		if CResult[9] ~= Children or CResult[10] ~= TestId then
			CResultEntry9 = ReactCompilerRuntimeModule.jsx(HeaderBarContextModule.Provider, { testId = TestId }, Children)
			CResult[9] = Children
			CResult[10] = TestId
			CResult[11] = CResultEntry9
		end
		local Element = CResult[14]
		
		if CResult[12] ~= CResultEntry2 or CResult[13] ~= CResultEntry9 then
			Element = ReactModule.createElement(ViewModule, CResultEntry2, CResultEntry9)
			CResult[12] = CResultEntry2
			CResult[13] = CResultEntry9
			CResult[14] = Element
		end
		return Element
	end
end)