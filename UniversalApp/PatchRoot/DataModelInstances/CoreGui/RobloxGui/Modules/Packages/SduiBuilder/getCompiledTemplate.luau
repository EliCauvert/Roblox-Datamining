local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local CompileTemplateFunction = require(SduiBuilder.compileTemplate).compileTemplate
local SduiBuilderCompiledTemplates = require(SduiBuilder.Parent.Host.hostScoped)("SduiBuilder.compiledTemplates", function(_)
	local self = setmetatable({}, { __mode = "k" })
	
	return {
		byTemplate = self,
		dispose = function()
			-- upvalues: self (copy)
			table.clear(self)
		end
	}
end)

return function(Key, p1)
	-- upvalues: SduiBuilderCompiledTemplates (copy), CompileTemplateFunction (copy)
	local ByTemplate = SduiBuilderCompiledTemplates.get().byTemplate
	local ByTemplateEntry = ByTemplate[Key]
	
	if ByTemplateEntry == nil then
		ByTemplateEntry = CompileTemplateFunction(Key, p1)
		ByTemplate[Key] = ByTemplateEntry
	end
	return ByTemplateEntry
end