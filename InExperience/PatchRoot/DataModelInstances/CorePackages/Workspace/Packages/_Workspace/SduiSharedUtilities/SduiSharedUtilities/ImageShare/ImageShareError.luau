-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Frozen = table.freeze({
	Cancelled = "Cancelled",
	AlreadyInProgress = "AlreadyInProgress",
	NoHost = "NoHost",
	RenderTimeout = "RenderTimeout",
	CaptureError = "CaptureError"
})
local Metatable = {
	__tostring = function(p1)
		return p1.message
	end
}

return {
	Reason = Frozen,
	new = function(Reason, Message)
		-- upvalues: Metatable (copy)
		return (setmetatable({ reason = Reason, message = Message }, Metatable))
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