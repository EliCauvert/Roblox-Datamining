-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local TextChatService = game:GetService("TextChatService")

return function(Callback, p1)
	-- upvalues: TextChatService (copy)
	local Service = p1 and p1.service or TextChatService
	local Defer = p1 and p1.defer or function(Callback)
		task.defer(Callback)
	end
	local Success, Result = pcall(function()
		-- upvalues: Service (copy)
		return Service.CoreMessageReceived
	end)
	
	if Success and Result then
		local TextChatMessages = {}
		local Flag = false
		
		local function flush()
			-- upvalues: Flag (ref), TextChatMessages (ref), Callback (copy)
			Flag = false
			local TextChatMessages1 = TextChatMessages
			TextChatMessages = {}
			Callback(TextChatMessages1)
		end
		
		Result:Connect(function(TextChatMessage)
			-- upvalues: TextChatMessages (ref), Flag (ref), Defer (copy), flush (copy)
			if TextChatMessage.IsHistorical ~= true or TextChatMessage.TextSource == nil then return end
			table.insert(TextChatMessages, TextChatMessage)
			
			if not Flag then
				Flag = true
				Defer(flush)
			end
		end)
		pcall(function()
			-- upvalues: Service (copy)
			Service:ChatIsLoaded()
		end)
	end
end