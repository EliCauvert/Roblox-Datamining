-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatNetworkingModule = require(AppChat.Parent.AppChatNetworking)
local FFlagAppChatUseSignalsForChatSettingsModule = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local ThirdPartyChatSettingsLoadedModule = require(AppChat.Actions.ThirdPartyChatSettingsLoaded)
local GetFriendsChatMetadataStoreModule = require(AppChat.Stores.GetFriendsChatMetadataStore)
local GetFriendsChatSettingsStoreModule = require(AppChat.Stores.GetFriendsChatSettingsStore)
local Methods = {
	[AppChatNetworkingModule.rodux.GetMetadata.Succeeded.name] = function(p1)
		-- upvalues: GetFriendsChatMetadataStoreModule (copy)
		GetFriendsChatMetadataStoreModule(false).updateFriendsChatMetadata(p1.responseBody)
	end,
	[ThirdPartyChatSettingsLoadedModule.name] = function(p1)
		-- upvalues: GetFriendsChatSettingsStoreModule (copy)
		GetFriendsChatSettingsStoreModule(false).setThirdPartyChatRestrictionStatus(p1.status)
	end
}

return function(Callback, _)
	-- upvalues: FFlagAppChatUseSignalsForChatSettingsModule (copy), Methods (copy)
	return function(p1)
		-- upvalues: Callback (copy), FFlagAppChatUseSignalsForChatSettingsModule (upval), Methods (upval)
		local CallbackResult = Callback(p1)
		
		if FFlagAppChatUseSignalsForChatSettingsModule then
			return CallbackResult
		end
		local Method: (any) -> () = Methods[p1.type]
		
		if Method then
			Method(p1)
		end
		return CallbackResult
	end
end