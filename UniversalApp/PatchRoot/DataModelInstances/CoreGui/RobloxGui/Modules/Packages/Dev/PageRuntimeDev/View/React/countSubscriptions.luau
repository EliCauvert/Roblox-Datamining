local SignalsReactModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.SignalsReact)

return function(p1): number
	-- upvalues: SignalsReactModule (copy)
	local Count = 0
	local t = {}
	
	for i, value in SignalsReactModule do
		t[i] = value
		
		SignalsReactModule[i] = function(...)
			-- upvalues: Count (ref), value (copy)
			Count += 1
			
			return value(...)
		end
	end
	local Success, Result = pcall(p1)
	
	for i1, value1 in t do
		SignalsReactModule[i1] = value1
	end
	if not Success then
		error(Result, 0)
	end
	return Count
end