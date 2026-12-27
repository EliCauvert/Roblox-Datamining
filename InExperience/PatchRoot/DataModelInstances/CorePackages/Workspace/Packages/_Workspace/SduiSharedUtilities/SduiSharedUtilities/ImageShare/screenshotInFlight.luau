local InFlight = false

return {
	isInFlight = function()
		-- upvalues: InFlight (ref)
		return InFlight
	end,
	setInFlight = function(Value)
		-- upvalues: InFlight (ref)
		InFlight = Value
	end
}