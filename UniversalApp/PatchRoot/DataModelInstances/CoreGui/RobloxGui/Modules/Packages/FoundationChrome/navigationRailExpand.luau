local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local BreakpointModule = require(Parent.AppComposition.Breakpoint)
local TextWidthModule = require(Parent.LayoutCore.textWidth)
local FoundationBreakpointModule = require(script.Parent.foundationBreakpoint)

return table.freeze({
	expandsAt = function(p1): boolean
		-- upvalues: FoundationBreakpointModule (copy), BreakpointModule (copy)
		local FoundationBreakpointModuleResult = FoundationBreakpointModule(p1)
		
		return FoundationBreakpointModuleResult ~= BreakpointModule.XSmall and (FoundationBreakpointModuleResult ~= BreakpointModule.Small and FoundationBreakpointModuleResult ~= BreakpointModule.Medium)
	end,
	captionsFit = function(List, p1): boolean
		-- upvalues: TextWidthModule (copy)
		local CaptionSmall = p1.Typography.CaptionSmall
		local Size1400 = p1.Size.Size_1400
		
		for _, value in List do
			local TextWidthModuleResult = TextWidthModule(value, CaptionSmall, 1e999)
			
			if TextWidthModuleResult == nil or Size1400 < TextWidthModuleResult then
				return false
			end
		end
		return true
	end
})