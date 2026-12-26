-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local PromiseModule = require(script:FindFirstAncestor("InExperienceShop").Parent.Promise)

return {
	networkError = function(Message, Cause)
		return { kind = "Network", message = Message, cause = Cause }
	end,
	parseError = function(Message, Cause)
		return { kind = "Parse", message = Message, cause = Cause }
	end,
	schemaError = function(Message, Cause)
		return { kind = "Schema", message = Message, cause = Cause }
	end,
	engineError = function(Message, Cause)
		return { kind = "Engine", message = Message, cause = Cause }
	end,
	badRequestError = function(Message, Cause)
		return { kind = "BadRequest", message = Message, cause = Cause }
	end,
	rejectNetwork = function(Message, Cause)
		-- upvalues: PromiseModule (copy)
		return PromiseModule.reject({ kind = "Network", message = Message, cause = Cause })
	end,
	rejectParse = function(Message, Cause)
		-- upvalues: PromiseModule (copy)
		return PromiseModule.reject({ kind = "Parse", message = Message, cause = Cause })
	end,
	rejectSchema = function(Message, Cause)
		-- upvalues: PromiseModule (copy)
		return PromiseModule.reject({ kind = "Schema", message = Message, cause = Cause })
	end,
	rejectEngine = function(Message, Cause)
		-- upvalues: PromiseModule (copy)
		return PromiseModule.reject({ kind = "Engine", message = Message, cause = Cause })
	end,
	rejectBadRequest = function(Message, Cause)
		-- upvalues: PromiseModule (copy)
		return PromiseModule.reject({ kind = "BadRequest", message = Message, cause = Cause })
	end
}