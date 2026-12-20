local RuntimeHostModule = require(script.Parent.RuntimeHost)

return function(Tag)
	-- upvalues: RuntimeHostModule (copy)
	local function write(Level, Message, Context)
		-- upvalues: Tag (copy), RuntimeHostModule (upval)
		local config = {
			level = Level,
			tag = Tag,
			message = Message,
			context = Context
		}
		local PeekRuntimeHostResult = RuntimeHostModule.peekRuntimeHost()
		
		if PeekRuntimeHostResult ~= nil then
			PeekRuntimeHostResult.log(config)
			
			return
		end
		if Level == "Error" or Level == "Warning" then
			warn(`[{Tag}] {Message}`)
		end
	end
	
	return table.freeze({
		error = function(Message, Context)
			-- upvalues: write (copy)
			write("Error", Message, Context)
		end,
		warning = function(Message, Context)
			-- upvalues: write (copy)
			write("Warning", Message, Context)
		end,
		info = function(Message, Context)
			-- upvalues: Tag (copy), RuntimeHostModule (upval)
			local config = {
				level = "Info",
				tag = Tag,
				message = Message,
				context = Context
			}
			local PeekRuntimeHostResult = RuntimeHostModule.peekRuntimeHost()
			
			if PeekRuntimeHostResult ~= nil then
				PeekRuntimeHostResult.log(config)
				
				return
			end
		end,
		debug = function(Message, Context)
			-- upvalues: Tag (copy), RuntimeHostModule (upval)
			local config = {
				level = "Debug",
				tag = Tag,
				message = Message,
				context = Context
			}
			local PeekRuntimeHostResult = RuntimeHostModule.peekRuntimeHost()
			
			if PeekRuntimeHostResult ~= nil then
				PeekRuntimeHostResult.log(config)
				
				return
			end
		end,
		trace = function(Message, Context)
			-- upvalues: Tag (copy), RuntimeHostModule (upval)
			local config = {
				level = "Trace",
				tag = Tag,
				message = Message,
				context = Context
			}
			local PeekRuntimeHostResult = RuntimeHostModule.peekRuntimeHost()
			
			if PeekRuntimeHostResult ~= nil then
				PeekRuntimeHostResult.log(config)
				
				return
			end
		end
	})
end