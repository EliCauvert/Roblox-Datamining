local SignalsModule = require(script:FindFirstAncestor("SduiPage").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	return function(Key)
		-- upvalues: p1 (copy), SignalsModule (upval)
		local v1 = p1[Key]
		
		if v1 == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			v1 = { get = Signal, set = Signal2 }
			p1[Key] = v1
		end
		return v1
	end, function(_, Key, p2)
		-- upvalues: p1 (copy)
		p1[Key] = p2
	end
end