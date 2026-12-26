-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local _ = require(Foundation.Enums.Breakpoint)
local _ = require(Foundation.Enums.BreakpointShortName)
local ReactModule = require(Parent.React)
local _ = require(Foundation.Providers.Responsive.ResponsiveContext)
local StyleRuleModule = require(Foundation.StyleSheet.StyleRule)

local function createGridStyleRule(A, ShortName)
	-- upvalues: ReactModule (copy), StyleRuleModule (copy)
	local Text: string = if ShortName then `.{ShortName}-col-{A}` else `.col-{A}`
	
	return ReactModule.createElement(StyleRuleModule, {
		Selector = `{Text} ::UISizeConstraint`,
		properties = { MinSize = `$ColMin{A}`, MaxSize = `$ColMax{A}` }
	})
end

return function(p1)
	-- upvalues: createGridStyleRule (copy), ReactModule (copy), StyleRuleModule (copy)
	local Breakpoint = p1.breakpoint
	local Grid = p1.grid
	local RulesByBreakpoint = {}
	local BaseRules = {}
	
	for i = 0, Grid.columns[Breakpoint.order[#Breakpoint.order]] do
		BaseRules[`Col{i}`] = createGridStyleRule(i)
		
		if i == 0 then
			BaseRules.ColVisible0 = ReactModule.createElement(StyleRuleModule, { Selector = ".col-0", properties = { Visible = false } })
		end
	end
	for _, Value in Breakpoint.order do
		local ShortName = Breakpoint.shortNames[Value]
		local Elements = {}
		
		for i = 0, Grid.columns[Value] do
			Elements[`{Value}Col{i}`] = createGridStyleRule(i, ShortName)
			
			if i == 0 then
				Elements[`{Value}ColVisible0`] = ReactModule.createElement(StyleRuleModule, {
					Selector = `.{ShortName}-col-0`,
					properties = { Visible = false }
				})
			end
		end
		RulesByBreakpoint[Value] = Elements
	end
	return {
		baseRules = BaseRules,
		rulesByBreakpoint = RulesByBreakpoint
	}
end