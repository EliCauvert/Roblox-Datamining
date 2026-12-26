-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local GetConversationListStoreModule = require(Parent.AppChat.GetConversationListStore)
local SignalsModule = require(Parent.Signals)
local FetchConversationListPageToSignalsModule = require(Parent.AppChat.fetchConversationListPageToSignals)
local ListRecipientsStatusModule = require(ShareSheet.Recipients.ListRecipientsStatus)
local RecipientModule = require(ShareSheet.Recipients.Recipient)
local _ = require(ShareSheet.Types)

return function()
	-- upvalues: GetConversationListStoreModule (copy), SignalsModule (copy), RecipientModule (copy), ListRecipientsStatusModule (copy), FetchConversationListPageToSignalsModule (copy)
	local ConversationListStoreModule = GetConversationListStoreModule(false)
	local T = {}
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: ConversationListStoreModule (copy), T (ref), RecipientModule (upval)
		local Conversations = ConversationListStoreModule.getConversations(p1)
		local Buffer = table.create(#Conversations)
		local T1 = {}
		
		for i, Conversation in Conversations do
			local Entry = T[Conversation] or RecipientModule.fromConversation(Conversation)
			T1[Conversation] = Entry
			Buffer[i] = Entry
		end
		T = T1
		
		return Buffer
	end)
	local Computed1 = SignalsModule.createComputed(function(p2)
		-- upvalues: Computed (copy), ConversationListStoreModule (copy), ListRecipientsStatusModule (upval)
		local ComputedResult = Computed(p2)
		local ListStatus = ConversationListStoreModule.getListStatus(p2)
		local IsIsFetchingConversations = ListStatus.isFetchingConversations == true
		
		return {
			recipients = ComputedResult,
			status = if ListStatus.error == nil then if #ComputedResult == 0 and (IsIsFetchingConversations or ListStatus.hasFetchedInitialPage ~= true) then ListRecipientsStatusModule.Loading else ListRecipientsStatusModule.Ready else ListRecipientsStatusModule.Failed,
			nextPageToken = if ListStatus.oldestConversationIsFetched == true then nil else ListStatus.nextCursor,
			isFetchingNextPage = IsIsFetchingConversations
		}
	end)
	
	return {
		getResult = Computed1,
		refresh = function()
			-- upvalues: FetchConversationListPageToSignalsModule (upval)
			FetchConversationListPageToSignalsModule()
		end,
		loadMore = function(Cursor)
			-- upvalues: Computed1 (copy), FetchConversationListPageToSignalsModule (upval)
			if Computed1(false).nextPageToken == Cursor then
				FetchConversationListPageToSignalsModule({ cursor = Cursor })
			end
		end
	}
end