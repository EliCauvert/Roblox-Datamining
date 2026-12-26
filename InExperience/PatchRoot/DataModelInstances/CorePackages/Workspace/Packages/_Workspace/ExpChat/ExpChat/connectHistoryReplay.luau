-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local TextChatService = game:GetService("TextChatService")
local IsHistoricalMessageModule = require(script:FindFirstAncestor("ExpChat").isHistoricalMessage)

local function connectCoreMessageReceived(p1, Callback): boolean --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return p1.CoreMessageReceived
	end)
	
	if Success and Result then
		Result:Connect(Callback)
		
		return true
	else
		return false
	end
end

return function(Callback, p1)
	-- upvalues: TextChatService (copy), IsHistoricalMessageModule (copy), connectCoreMessageReceived (copy)
	local Service = p1 and p1.service or TextChatService
	local Defer = p1 and p1.defer or function(Callback)
		task.defer(Callback)
	end
	local List = {}
	local Flag = false
	
	local function flush()
		-- upvalues: Flag (ref), List (ref), Callback (copy)
		Flag = false
		local List1 = List
		List = {}
		Callback(List1)
	end
	
	local function Callback1(p2)
		-- upvalues: IsHistoricalMessageModule (upval), List (ref), Flag (ref), Defer (copy), flush (copy)
		if not IsHistoricalMessageModule(p2) or p2.TextSource == nil then return end
		table.insert(List, p2)
		
		if not Flag then
			Flag = true
			Defer(flush)
		end
	end
	
	
	
	local ConnectCoreMessageReceivedResult: boolean = connectCoreMessageReceived(Service, Callback1)
	if ConnectCoreMessageReceivedResult then
		pcall(function()
			-- upvalues: Service (copy)
			Service:ChatIsLoaded()
		end)
	end
end