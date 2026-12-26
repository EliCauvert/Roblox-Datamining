-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppChatNetworkingModule = require(Parent.AppChatNetworking)
local _ = require(Parent.Http)
local _ = require(Parent.LuauPolyfill)

return function(Callback)
	-- upvalues: AppChatNetworkingModule (copy)
	local Http = AppChatNetworkingModule.http
	
	local function requestFor(p1)
		-- upvalues: Callback (copy)
		return if Callback == nil then nil else function(p2, p3, p4)
			-- upvalues: Callback (upval), p1 (copy)
			return Callback(p1, p2, p3, p4)
		end
	end
	
	return {
		SendChatTextMessage = function(p1, p2, p3)
			-- upvalues: Http (copy), Callback (copy)
			local SendChatTextMessageFunction = Http.SendChatTextMessage
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "SendChatTextMessage"
				
				v1 = function(p4, p5, p6)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p4, p5, p6)
				end
			end
			return SendChatTextMessageFunction(v1, p1, p2, p3)
		end,
		GetConversationMessages = function(p1, p2)
			-- upvalues: Http (copy), Callback (copy)
			local GetConversationMessagesFunction = Http.GetConversationMessages
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "GetConversationMessages"
				
				v1 = function(p3, p4, p5)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p3, p4, p5)
				end
			end
			return GetConversationMessagesFunction(v1, p1, p2)
		end,
		GetUserConversations = function(p1)
			-- upvalues: Http (copy), Callback (copy)
			local GetUserConversationsFunction = Http.GetUserConversations
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "GetUserConversations"
				
				v1 = function(p2, p3, p4)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p2, p3, p4)
				end
			end
			return GetUserConversationsFunction(v1, p1)
		end,
		GetConversations = function(p1, p2)
			-- upvalues: Http (copy), Callback (copy)
			local GetConversationsFunction = Http.GetConversations
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "GetConversations"
				
				v1 = function(p3, p4, p5)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p3, p4, p5)
				end
			end
			return GetConversationsFunction(v1, p1, p2)
		end,
		SearchConversations = function(p1, p2, p3)
			-- upvalues: Http (copy), Callback (copy)
			local SearchConversationsFunction = Http.SearchConversations
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "SearchConversations"
				
				v1 = function(p4, p5, p6)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p4, p5, p6)
				end
			end
			return SearchConversationsFunction(v1, p1, p2, p3)
		end,
		CreateConversation = function(p1, p2, p3)
			-- upvalues: Http (copy), Callback (copy)
			local CreateConversationFunction = Http.CreateConversation
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "CreateConversation"
				
				v1 = function(p4, p5, p6)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p4, p5, p6)
				end
			end
			return CreateConversationFunction(v1, p1, p2, p3)
		end,
		MarkConversationRead = function(p1)
			-- upvalues: Http (copy), Callback (copy)
			local MarkConversationReadFunction = Http.MarkConversationRead
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "MarkConversationRead"
				
				v1 = function(p2, p3, p4)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p2, p3, p4)
				end
			end
			return MarkConversationReadFunction(v1, p1)
		end,
		ClearGlobalUnreadCount = function()
			-- upvalues: Http (copy), Callback (copy)
			local ClearGlobalUnreadCountFunction = Http.ClearGlobalUnreadCount
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "ClearGlobalUnreadCount"
				
				v1 = function(p1, p2, p3)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p1, p2, p3)
				end
			end
			return ClearGlobalUnreadCountFunction(v1)
		end,
		RecordModalSequenceResponse = function(p1)
			-- upvalues: Http (copy), Callback (copy)
			local RecordModalSequenceResponseFunction = Http.RecordModalSequenceResponse
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "RecordModalSequenceResponse"
				
				v1 = function(p2, p3, p4)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p2, p3, p4)
				end
			end
			return RecordModalSequenceResponseFunction(v1, p1)
		end,
		GetMetadata = function()
			-- upvalues: Http (copy), Callback (copy)
			local GetMetadataFunction = Http.GetMetadata
			local v1 = nil
			
			if Callback == nil then
				v1 = nil
			else
				local Str = "GetMetadata"
				
				v1 = function(p1, p2, p3)
					-- upvalues: Callback (upval), Str (copy)
					return Callback(Str, p1, p2, p3)
				end
			end
			return GetMetadataFunction(v1)
		end
	}
end