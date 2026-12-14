local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local _ = require(script.Parent.NavigationBarTab)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local UseAnimatedHighlightModule = require(Foundation.Utility.useAnimatedHighlight)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)
local list = {
	function(XOffset): UDim2
		return UDim2.fromOffset(XOffset, 0)
	end
}

local function NavigationBarActiveIndicator(p1)
	-- upvalues: ReactCompilerRuntimeModule (copy), NavigationBarActiveIndicator (copy), UseTokensModule (copy), UseAnimatedHighlightModule (copy), ReactModule (copy), ViewModule (copy), list (copy)
	local UseTokensModuleResult1 = nil
	local CgResult = ReactCompilerRuntimeModule.cg(31, NavigationBarActiveIndicator)
	local UseTokensModuleResult = UseTokensModule()
	UseTokensModuleResult1 = UseTokensModuleResult
	local UseAnimatedHighlightModuleResult = UseAnimatedHighlightModule(p1.activeItemId, p1.containerRef, p1.tabRefs, p1.items, p1.hasLabels)
	
	if p1.isCapsule then
		local ActiveItemHeight = UseAnimatedHighlightModuleResult.activeItemHeight
		local HighlightWidth = UseAnimatedHighlightModuleResult.highlightWidth
		local CgResultEntry = CgResult[16]
		
		if CgResult[13] ~= UseTokensModuleResult or CgResult[14] ~= ActiveItemHeight or CgResult[15] ~= HighlightWidth then
			local HighlightWidth2 = UseAnimatedHighlightModuleResult.highlightWidth
			local ActiveItemHeight1 = UseAnimatedHighlightModuleResult.activeItemHeight
			local CgResultEntry2 = CgResult[19]
			
			if CgResult[17] ~= ActiveItemHeight1 or CgResult[18] ~= HighlightWidth2 then
				CgResultEntry2 = { HighlightWidth2, ActiveItemHeight1 }
				CgResult[17] = ActiveItemHeight1
				CgResult[18] = HighlightWidth2
				CgResult[19] = CgResultEntry2
			end
			local JoinBindingsResult = ReactModule.joinBindings(CgResultEntry2)
			local MapFunction = JoinBindingsResult.map
			local CgResultEntry4: (any) -> UDim2 = CgResult[21]
			
			if CgResult[20] ~= UseTokensModuleResult then
				CgResultEntry4 = function(Entry): UDim2
					-- upvalues: UseTokensModuleResult1 (ref)
					return UDim2.fromOffset(Entry[1] + 2 * UseTokensModuleResult1.Size.Size_200, Entry[2])
				end
				
				CgResult[20] = UseTokensModuleResult
				CgResult[21] = CgResultEntry4
			end
			CgResultEntry = MapFunction(JoinBindingsResult, CgResultEntry4)
			CgResult[13] = UseTokensModuleResult
			CgResult[14] = ActiveItemHeight
			CgResult[15] = HighlightWidth
			CgResult[16] = CgResultEntry
		end
		local HighlightPosition = UseAnimatedHighlightModuleResult.highlightPosition
		local CgResultEntry3 = CgResult[24]
		
		if CgResult[22] ~= UseTokensModuleResult or CgResult[23] ~= HighlightPosition then
			local MapFunction1 = HighlightPosition.map
			local CgResultEntry5: (any) -> UDim2 = CgResult[26]
			
			if CgResult[25] ~= UseTokensModuleResult then
				CgResultEntry5 = function(p2): UDim2
					-- upvalues: UseTokensModuleResult1 (ref)
					return UDim2.fromOffset(p2 - UseTokensModuleResult1.Size.Size_200, 0)
				end
				
				CgResult[25] = UseTokensModuleResult
				CgResult[26] = CgResultEntry5
			end
			CgResultEntry3 = MapFunction1(HighlightPosition, CgResultEntry5)
			CgResult[22] = UseTokensModuleResult
			CgResult[23] = HighlightPosition
			CgResult[24] = CgResultEntry3
		end
		local CgResultEntry6 = CgResult[31]
		
		if CgResult[27] ~= p1.isVisible or CgResult[28] ~= p1.testId or CgResult[29] ~= CgResultEntry or CgResult[30] ~= CgResultEntry3 then
			CgResultEntry6 = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "radius-circle bg-shift-200",
				Size = CgResultEntry,
				Position = CgResultEntry3,
				Visible = p1.isVisible,
				testId = p1.testId
			})
			local TestId = p1.testId
			CgResult[27] = p1.isVisible
			CgResult[28] = TestId
			CgResult[29] = CgResultEntry
			CgResult[30] = CgResultEntry3
			CgResult[31] = CgResultEntry6
		end
		return CgResultEntry6
	else
		local HighlightWidth1 = UseAnimatedHighlightModuleResult.highlightWidth
		local CgResultEntry1 = CgResult[3]
		
		if CgResult[1] ~= UseTokensModuleResult or CgResult[2] ~= HighlightWidth1 then
			local MapFunction2 = HighlightWidth1.map
			local CgResultEntry: (any) -> UDim2 = CgResult[5]
			
			if CgResult[4] ~= UseTokensModuleResult then
				CgResultEntry = function(XOffset): UDim2
					-- upvalues: UseTokensModuleResult1 (ref)
					return UDim2.fromOffset(XOffset, UseTokensModuleResult1.Size.Size_50)
				end
				
				CgResult[4] = UseTokensModuleResult
				CgResult[5] = CgResultEntry
			end
			CgResultEntry1 = MapFunction2(HighlightWidth1, CgResultEntry)
			CgResult[1] = UseTokensModuleResult
			CgResult[2] = HighlightWidth1
			CgResult[3] = CgResultEntry1
		end
		local HighlightPosition = UseAnimatedHighlightModuleResult.highlightPosition
		local CgResultEntry7 = CgResult[7]
		
		if CgResult[6] ~= HighlightPosition then
			CgResultEntry7 = HighlightPosition.map(HighlightPosition, list[1])
			CgResult[6] = HighlightPosition
			CgResult[7] = CgResultEntry7
		end
		local CgResultEntry = CgResult[12]
		
		if CgResult[8] ~= p1.isVisible or CgResult[9] ~= p1.testId or CgResult[10] ~= CgResultEntry1 or CgResult[11] ~= CgResultEntry7 then
			CgResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
				tag = "radius-circle bg-system-contrast",
				ZIndex = 3,
				Size = CgResultEntry1,
				Position = CgResultEntry7,
				Visible = p1.isVisible,
				testId = p1.testId
			})
			local TestId = p1.testId
			CgResult[8] = p1.isVisible
			CgResult[9] = TestId
			CgResult[10] = CgResultEntry1
			CgResult[11] = CgResultEntry7
			CgResult[12] = CgResultEntry
		end
		return CgResultEntry
	end
end

return NavigationBarActiveIndicator