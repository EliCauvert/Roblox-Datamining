local Frozen = table.freeze({
	Cancelled = "Cancelled",
	AlreadyInProgress = "AlreadyInProgress",
	NoHost = "NoHost",
	RenderTimeout = "RenderTimeout",
	CaptureError = "CaptureError"
})
local config = {
	__tostring = function(p1)
		return p1.message
	end
}

return {
	Reason = Frozen,
	new = function(Reason, Message)
		-- upvalues: config (copy)
		return (setmetatable({ reason = Reason, message = Message }, config))
	end,
	getReason = function(p1)
		-- upvalues: Frozen (copy)
		if typeof(p1) == "table" then
			local Reason = p1.reason
			
			if Reason == "Cancelled" or Reason == "AlreadyInProgress" or Reason == "NoHost" or Reason == "RenderTimeout" or Reason == "CaptureError" then
				return Reason
			end
		end
		return Frozen.CaptureError
	end
}