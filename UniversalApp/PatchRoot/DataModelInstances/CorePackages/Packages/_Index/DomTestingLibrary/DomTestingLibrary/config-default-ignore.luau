local Ignore = {}

return {
	getIgnore = function()
		-- upvalues: Ignore (ref)
		return Ignore
	end,
	setIgnore = function(Value)
		-- upvalues: Ignore (ref)
		Ignore = Value
	end
}