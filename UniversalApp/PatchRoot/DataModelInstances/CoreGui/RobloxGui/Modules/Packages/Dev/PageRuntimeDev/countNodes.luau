local SignalsModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local config = { signals = 0, computeds = 0, effects = 0 }
	local config1 = {
		createSignal = SignalsModule.createSignal,
		createComputed = SignalsModule.createComputed,
		createEffect = SignalsModule.createEffect
	}
	
	function SignalsModule.createSignal(...)
		-- upvalues: config (copy), config1 (copy)
		config.signals += 1
		
		return config1.createSignal(...)
	end
	
	function SignalsModule.createComputed(...)
		-- upvalues: config (copy), config1 (copy)
		config.computeds += 1
		
		return config1.createComputed(...)
	end
	
	function SignalsModule.createEffect(...)
		-- upvalues: config (copy), config1 (copy)
		config.effects += 1
		
		return config1.createEffect(...)
	end
	
	local Success, Result = pcall(p1)
	SignalsModule.createSignal = config1.createSignal
	SignalsModule.createComputed = config1.createComputed
	SignalsModule.createEffect = config1.createEffect
	
	if not Success then
		error(Result, 0)
	end
	return config
end