local SignalsReactModule = require(script:FindFirstAncestor("PageRuntime").Parent.SignalsReact)

local function absent()
	return nil
end

return function(p1)
	-- upvalues: SignalsReactModule (copy), absent (copy)
	return SignalsReactModule.useSignalBinding(p1 or absent)
end