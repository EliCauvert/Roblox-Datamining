-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local AppChatPerfEventModule = require(AppChat.Telemetry.AppChatPerfEvent)
local ChatPlacementContextModule = require(AppChat.Contexts.ChatPlacementContext)
local Config = {
	ChatLandingTTI = {
		baseName = "AppChat_TTI_ChatLanding",
		page = "ChatLanding"
	},
	ChatConversationTTI = {
		baseName = "AppChat_TTI_ChatConversation",
		page = "ChatConversation"
	},
	MessageSendTTI = {
		baseName = "AppChat_TTI_MessageSend",
		page = "ChatConversation"
	},
	MessageReceiveTTI = {
		baseName = "AppChat_TTI_MessageReceive",
		page = "ChatConversation"
	}
}
local Data = {
	ScrollConversationList = {
		name = "AppChat_Scroll_ConversationList",
		parentTTI = AppChatPerfEventModule.ChatLandingTTI
	},
	PaginationConversationList = {
		name = "AppChat_Pagination_ConversationList",
		parentTTI = AppChatPerfEventModule.ChatLandingTTI
	},
	ScrollMessageList = {
		name = "AppChat_Scroll_MessageList",
		parentTTI = AppChatPerfEventModule.ChatConversationTTI
	},
	PaginationMessageList = {
		name = "AppChat_Pagination_MessageList",
		parentTTI = AppChatPerfEventModule.ChatConversationTTI
	},
	MessageSendToPendingRender = {
		name = "AppChat_Message_SendToPendingRender",
		parentTTI = AppChatPerfEventModule.ChatConversationTTI
	},
	MessageSendResponseToFinalRender = {
		name = "AppChat_Message_SendResponseToFinalRender",
		parentTTI = AppChatPerfEventModule.ChatConversationTTI
	},
	MessageSendToFinalRender = {
		name = "AppChat_Message_SendToFinalRender",
		parentTTI = AppChatPerfEventModule.ChatConversationTTI
	},
	MessageReceiveToRender = {
		name = "AppChat_Message_ReceiveToRender",
		parentTTI = AppChatPerfEventModule.ChatConversationTTI
	},
	TopBarRenderInterval = {
		name = "AppChat_TopBar_RenderInterval",
		parentTTI = AppChatPerfEventModule.ChatLandingTTI
	}
}

return {
	TTI_CATEGORY = "AppChat",
	Events = AppChatPerfEventModule,
	isTTIEvent = function(p1): boolean
		-- upvalues: Config (copy)
		return Config[p1] ~= nil
	end,
	isIntervalEvent = function(p1): boolean
		-- upvalues: Data (copy)
		return Data[p1] ~= nil
	end,
	getTTIBaseName = function(p1)
		-- upvalues: Config (copy)
		return Config[p1].baseName
	end,
	getTTIPage = function(p1)
		-- upvalues: Config (copy)
		return Config[p1].page
	end,
	getTTICategory = function(): string
		return "AppChat"
	end,
	buildTTIEventName = function(p1, p2, p3): string
		-- upvalues: Config (copy), ChatPlacementContextModule (copy)
		return Config[p1].baseName .. (if ChatPlacementContextModule.isPlacementInExperience(p2) then "_InExp" else "_UA") .. (if p3 then "_Cold" else "_Warm")
	end,
	getIntervalName = function(p1)
		-- upvalues: Data (copy)
		return Data[p1].name
	end,
	getParentTTI = function(p1)
		-- upvalues: Data (copy)
		return Data[p1].parentTTI
	end,
	getIntervalsForTTI = function(ParentTTI)
		-- upvalues: Data (copy)
		local List = {}
		
		for i, Entry in Data do
			if Entry.parentTTI == ParentTTI then
				table.insert(List, i)
			end
		end
		return List
	end
}