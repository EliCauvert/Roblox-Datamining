local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)
local ContentOfModule = require(script.Parent.contentOf)
local ConstantSourceResult = require(script.Parent.viewModelParent).constantSource(false)

return function(p1, p2)
	-- upvalues: ConstantSourceResult (copy), ContentOfModule (copy), SignalsModule (copy)
	local ReplacesBodyFunction = p1.replacesBody
	
	if ReplacesBodyFunction == nil then
		return ConstantSourceResult
	elseif p2.content == "list" then
		return ConstantSourceResult
	elseif p2.content == "scroll" then
		return ReplacesBodyFunction
	else
		local ContentOfModuleResult = ContentOfModule(p1, p2)
		
		return SignalsModule.createComputed(function(p3): boolean
			-- upvalues: ReplacesBodyFunction (copy), ContentOfModuleResult (copy)
			return ReplacesBodyFunction(p3) and ContentOfModuleResult(p3) ~= "list"
		end)
	end
end