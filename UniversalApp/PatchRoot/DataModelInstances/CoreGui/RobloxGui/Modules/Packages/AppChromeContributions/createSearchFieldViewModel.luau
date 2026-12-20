local SignalsModule = require(script:FindFirstAncestor("AppChromeContributions").Parent.Signals)

return function(Callback1, Callback)
	-- upvalues: SignalsModule (copy)
	return SignalsModule.createComputed(function(p1)
		-- upvalues: Callback (copy), Callback1 (copy)
		return Callback(Callback1(p1)).search(p1)
	end)
end