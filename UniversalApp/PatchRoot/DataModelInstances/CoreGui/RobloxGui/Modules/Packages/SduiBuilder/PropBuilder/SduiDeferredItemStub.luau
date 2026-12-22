local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local _ = SduiBuilder.Parent
local SduiParseHelpersModule = require(SduiBuilder.SduiParseHelpers)
local CompileComponentListModule = require(SduiBuilder.PropBuilder.compileComponentList)
local BuildConfigForComponent = require(SduiBuilder.SduiClientBindingBuilder).buildConfigForComponent
local Frozen = table.freeze({
	isBlank = true,
	isPlaceholder = true,
	realIndex = true,
	spanOverride = true
})

return {
	makeStub = function(p1, p2, p3, p4, p5, p6, p7, p8)
		-- upvalues: Frozen (copy), BuildConfigForComponent (copy), CompileComponentListModule (copy), SduiParseHelpersModule (copy)
		return (setmetatable({ isBlank = false }, {
			__index = function(p9, p10)
				-- upvalues: Frozen (upval), BuildConfigForComponent (upval), p1 (copy), p2 (copy), p3 (copy), p4 (copy), p5 (copy), p7 (copy), p8 (copy), CompileComponentListModule (upval), p6 (copy), SduiParseHelpersModule (upval)
				if Frozen[p10] then
					return nil
				end
				setmetatable(p9, nil)
				local Success, Result = pcall(BuildConfigForComponent, p1, p2, p3, p4, nil, p5, p9, p7, p8)
				
				if Success then
					return p9[p10]
				else
					CompileComponentListModule.report(p6, p3, `Failed to materialize deferred list item: {SduiParseHelpersModule.stringifyValue(Result)}`, p9.errorContext)
					
					return nil
				end
			end
		}))
	end,
	LIST_FIELDS = Frozen
}