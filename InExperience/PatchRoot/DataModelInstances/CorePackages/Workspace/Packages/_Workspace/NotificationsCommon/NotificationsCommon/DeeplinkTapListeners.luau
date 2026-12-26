-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local LoggerModule = require(script:FindFirstAncestor("NotificationsCommon").Logger)
local List = {}

local function logListenerError(Err)
	-- upvalues: LoggerModule (copy)
	LoggerModule:error("DeeplinkTapListeners: a listener failed: {}", (tostring(Err)))
end

return {
	connect = function(Listener)
		-- upvalues: List (copy)
		local Data = { connected = true, listener = Listener }
		table.insert(List, Data)
		
		return function()
			-- upvalues: Data (copy), List (upval)
			if not Data.connected then return end
			Data.connected = false
			local FoundIndex: number? = table.find(List, Data)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
	end,
	notify = function(p1)
		-- upvalues: List (copy), logListenerError (copy)
		for _, Value in table.clone(List) do
			if Value.connected then
				xpcall(Value.listener, logListenerError, p1)
			end
		end
	end
}