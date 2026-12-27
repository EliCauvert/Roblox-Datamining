local Parent = script:FindFirstAncestor("Groups").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)

return function(Enabled)
	-- upvalues: ReactModule (copy), SignalsModule (copy)
	local UseStateResult = ReactModule.useState(function()
		-- upvalues: SignalsModule (upval), Enabled (copy)
		local Signal, Signal2 = SignalsModule.createSignal(Enabled ~= false)
		
		return { get = Signal, set = Signal2 }
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), Enabled (copy)
		UseStateResult.set(Enabled ~= false)
	end, { Enabled, UseStateResult })
	
	return UseStateResult.get
end