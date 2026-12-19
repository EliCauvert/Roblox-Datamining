local SignalsReactModule = require(script:FindFirstAncestor("PageRuntime").Parent.SignalsReact)

return function(p1, p2)
	-- upvalues: SignalsReactModule (copy)
	assert(p1 ~= nil, `useRequiredViewModel: {p2} needs its ViewModel getter from its owner`)
	
	return SignalsReactModule.useSignalState(p1)
end