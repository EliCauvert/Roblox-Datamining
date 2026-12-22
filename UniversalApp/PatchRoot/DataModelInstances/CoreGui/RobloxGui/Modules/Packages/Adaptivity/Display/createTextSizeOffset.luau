local Parent = script:FindFirstAncestor("Adaptivity").Parent
local SignalsModule = require(Parent.Signals)
local GetTextSizeOffsetFunction = require(Parent.Foundation).Utility.getTextSizeOffset

return function(Callback)
	-- upvalues: SignalsModule (copy), GetTextSizeOffsetFunction (copy)
	return SignalsModule.createComputed(function(p1)
		-- upvalues: Callback (copy), GetTextSizeOffsetFunction (upval)
		Callback(p1)
		
		return GetTextSizeOffsetFunction() or 0
	end)
end