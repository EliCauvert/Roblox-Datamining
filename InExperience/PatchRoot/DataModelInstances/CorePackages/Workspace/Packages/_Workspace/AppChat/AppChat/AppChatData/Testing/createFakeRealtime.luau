-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local RobloxEventReceiver = require(AppChat.Parent.RealtimeDelivery).RobloxEventReceiver
local CreateRealtimePortModule = require(AppChat.AppChatData.Ports.createRealtimePort)

local function createEngineSignal()
	local List = {}
	
	return {
		Connect = function(_, Value)
			-- upvalues: List (copy)
			table.insert(List, Value)
			
			return {
				Disconnect = function()
					-- upvalues: List (upval), Value (copy)
					local FoundIndex: number? = table.find(List, Value)
					
					if FoundIndex ~= nil then
						table.remove(List, FoundIndex)
					end
				end
			}
		end,
		Fire = function(_, ...)
			-- upvalues: List (copy)
			for _, Value in table.clone(List) do
				Value(...)
			end
		end
	}
end

return function()
	-- upvalues: createEngineSignal (copy), CreateRealtimePortModule (copy), RobloxEventReceiver (copy), HttpService (copy)
	local Data = {
		RobloxEventReceived = createEngineSignal(),
		RobloxConnectionChanged = createEngineSignal()
	}
	
	return {
		port = CreateRealtimePortModule(function()
			-- upvalues: RobloxEventReceiver (upval), Data (copy)
			return RobloxEventReceiver.new(Data)
		end),
		push = function(Namespace, Input)
			-- upvalues: Data (copy), HttpService (upval)
			Data.RobloxEventReceived:Fire({
				namespace = Namespace,
				detail = HttpService:JSONEncode(Input)
			})
		end
	}
end