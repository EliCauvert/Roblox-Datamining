local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local UseForwardRefFunction = require(Parent.ReactUtils).useForwardRef
local StyleRuleModule = require(Foundation.StyleSheet.StyleRule)
local UseStyleSheetFunction = require(Foundation.Providers.Style.StyleSheetContext).useStyleSheet
local _ = require(Foundation.Enums.Breakpoint)
local _ = require(Foundation.Enums.BreakpointShortName)
local UseResponsiveModule = require(Foundation.Providers.Responsive.useResponsive)

return ReactModule.memo(ReactModule.forwardRef(function(p1, p2)
	-- upvalues: ReactCompilerRuntimeModule (copy), UseResponsiveModule (copy), UseStyleSheetFunction (copy), ReactModule (copy), UseForwardRefFunction (copy), StyleRuleModule (copy)
	local UseStyleSheetResult1 = nil
	local StyleSheet = nil
	local Breakpoint = nil
	local Grid = nil
	local Breakpoint1 = nil
	local CResult = ReactCompilerRuntimeModule.c(12)
	local UseResponsiveModuleResult = UseResponsiveModule()
	local UseStyleSheetResult = UseStyleSheetFunction()
	UseStyleSheetResult1 = UseStyleSheetResult
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	StyleSheet = UseStateResult
	local UseForwardRefResult = UseForwardRefFunction(p2, UseStateResult2)
	Breakpoint = UseResponsiveModuleResult.config.breakpoint
	Grid = UseResponsiveModuleResult.config.grid
	local OrderEntry = Breakpoint.order[#Breakpoint.order]
	Breakpoint1 = p1.breakpoint or OrderEntry
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Breakpoint (ref), Breakpoint1 (ref), Grid (ref), ReactModule (upval), StyleRuleModule (upval)
		local ShortName = Breakpoint.shortNames[Breakpoint1]
		local Column: number = Grid.columns[Breakpoint1]
		local Elements = {}
		
		for i = 0, Column do
			Elements[`DebugColColor${i}`] = ReactModule.createElement(StyleRuleModule, {
				Selector = if ShortName then `.{ShortName}-col-{i}` else `.col-{i}`,
				properties = {
					BackgroundColor3 = Color3.fromRGB(math.floor(i / math.max(1, Column) * 255), math.floor((1 - i / math.max(1, Column)) * 255), (math.floor(i % 3 / 2 * 255)))
				}
			})
		end
		return Elements
	end, { Breakpoint1, Breakpoint, Grid })
	local CResultEntry: () -> () = CResult[3]
	local CResultEntry1 = CResult[4]
	
	if CResult[1] ~= UseStyleSheetResult or CResult[2] ~= UseStateResult then
		CResultEntry = function()
			-- upvalues: StyleSheet (ref), UseStyleSheetResult1 (ref)
			if StyleSheet then
				StyleSheet:SetDerives({ UseStyleSheetResult1 })
			end
		end
		
		CResultEntry1 = { StyleSheet, UseStyleSheetResult1 }
		CResult[1] = UseStyleSheetResult
		CResult[2] = UseStateResult
		CResult[3] = CResultEntry
		CResult[4] = CResultEntry1
	end
	ReactModule.useLayoutEffect(CResultEntry, CResultEntry1)
	local CResultEntry2 = CResult[7]
	
	if CResult[5] ~= UseForwardRefResult or CResult[6] ~= UseMemoResult then
		CResultEntry2 = ReactCompilerRuntimeModule.jsx("StyleSheet", { ref = UseForwardRefResult }, UseMemoResult)
		CResult[5] = UseForwardRefResult
		CResult[6] = UseMemoResult
		CResult[7] = CResultEntry2
	end
	local CResultEntry21 = CResult[9]
	
	if CResult[8] ~= UseStateResult then
		CResultEntry21 = ReactCompilerRuntimeModule.el("StyleLink", { StyleSheet = StyleSheet }, nil, ReactCompilerRuntimeModule.PK)
		CResult[8] = UseStateResult
		CResult[9] = CResultEntry21
	end
	local CResultEntry3 = CResult[12]
	
	if CResult[10] ~= CResultEntry2 or CResult[11] ~= CResultEntry21 then
		CResultEntry3 = ReactModule.createElement(ReactModule.Fragment, nil, {
			GridDebugStyleSheet = CResultEntry2,
			GridDebugStyleLink = CResultEntry21
		})
		CResult[10] = CResultEntry2
		CResult[11] = CResultEntry21
		CResult[12] = CResultEntry3
	end
	return CResultEntry3
end))