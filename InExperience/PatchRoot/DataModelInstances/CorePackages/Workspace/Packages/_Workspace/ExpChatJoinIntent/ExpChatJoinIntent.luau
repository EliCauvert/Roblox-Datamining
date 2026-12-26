-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local JoinIntentStoreModule = require(script.JoinIntentStore)
local FStringOpenChatOnJoinNotificationTypesModule = require(script.Flags.FStringOpenChatOnJoinNotificationTypes)
local v1 = nil

local function getDefaultStore() --[[ Line: 11 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), JoinIntentStoreModule (copy), FStringOpenChatOnJoinNotificationTypesModule (copy)
	local v2 = v1
	
	if v2 then
		return v2
	else
		local NewJoinIntentStore = JoinIntentStoreModule.new({
			notificationTypes = FStringOpenChatOnJoinNotificationTypesModule
		})
		v1 = NewJoinIntentStore
		
		return NewJoinIntentStore
	end
end

return {
	["jest.config"] = script["jest.config"],
	FStringOpenChatOnJoinNotificationTypes = FStringOpenChatOnJoinNotificationTypesModule,
	JoinIntentStore = JoinIntentStoreModule,
	handleDeeplinkTap = function(p1)
		-- upvalues: v1 (ref), JoinIntentStoreModule (copy), FStringOpenChatOnJoinNotificationTypesModule (copy), getDefaultStore (copy)
		local DefaultStore = getDefaultStore()
		DefaultStore:handleDeeplinkTap(p1)
	end,
	read = function(p1)
		-- upvalues: v1 (ref), JoinIntentStoreModule (copy), FStringOpenChatOnJoinNotificationTypesModule (copy), getDefaultStore (copy)
		local DefaultStore = getDefaultStore()
		return DefaultStore:read(p1)
	end,
	getIntent = function()
		-- upvalues: v1 (ref), JoinIntentStoreModule (copy), FStringOpenChatOnJoinNotificationTypesModule (copy), getDefaultStore (copy)
		local DefaultStore = getDefaultStore()
		return DefaultStore:getIntent()
	end
}