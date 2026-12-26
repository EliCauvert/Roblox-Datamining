-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)
local GetConversationMessageStoreModule = require(Parent.AppChat.GetConversationMessageStore)
local ClassifyMessageModule = require(script.Parent.classifyMessage)
local BuildRowDisplayModule = require(script.Parent.buildRowDisplay)
local CreateFrozenSortTimesModule = require(script.Parent.createFrozenSortTimes)
local CreateGetIsGroupModule = require(script.Parent.createGetIsGroup)
local ResolveNameInfosModule = require(script.Parent.resolveNameInfos)
local GetLocalUserIdModule = require(script.Parent.Parent.Parent.Utils.getLocalUserId)
local T = {}

return function(Callback, p1)
	-- upvalues: CreateFrozenSortTimesModule (copy), CreateGetIsGroupModule (copy), ResolveNameInfosModule (copy), GetLocalUserIdModule (copy), SignalsModule (copy), GetConversationMessageStoreModule (copy), T (copy), ClassifyMessageModule (copy), CryoModule (copy), BuildRowDisplayModule (copy)
	local T1 = {}
	local FrozenSortTimesModule = CreateFrozenSortTimesModule()
	local GetIsGroupModule = CreateGetIsGroupModule(p1)
	
	local function resolveForRowSpec(p2, p3)
		-- upvalues: ResolveNameInfosModule (upval), GetLocalUserIdModule (upval), GetIsGroupModule (copy)
		return if p2.kind == "userText" or p2.kind == "hiddenUser" then {
			namesByUserId = ResolveNameInfosModule({ p2.senderUserId }, p3)
		} elseif p2.kind == "replyHeader" then {
			namesByUserId = ResolveNameInfosModule({ p2.senderUserId, p2.repliedToUserId }, p3),
			localUserId = GetLocalUserIdModule(),
			isGroup = GetIsGroupModule(p3)
		} else {}
	end
	
	local function getMessageRowSpecs(MessageId) --[[ Line: 78 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: T1 (copy), SignalsModule (upval), GetConversationMessageStoreModule (upval), T (upval), ClassifyMessageModule (upval)
		local Entry = T1[MessageId]
		
		if Entry == nil then
			Entry = SignalsModule.createComputed(function(p2)
				-- upvalues: GetConversationMessageStoreModule (upval), MessageId (copy), T (upval), ClassifyMessageModule (upval)
				local Message = GetConversationMessageStoreModule(p2).getMessage(MessageId, p2)
				
				if Message == nil then
					return T
				else
					return ClassifyMessageModule(Message)
				end
			end)
			T1[MessageId] = Entry
		end
		return Entry
	end
	
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: Callback (copy), T1 (copy), SignalsModule (upval), GetConversationMessageStoreModule (upval), T (upval), ClassifyMessageModule (upval), FrozenSortTimesModule (copy), getMessageRowSpecs (copy)
		local List = {}
		local Total = 0
		
		for _, SourceId in Callback(p2) do
			local Count = #getMessageRowSpecs(SourceId)(p2)
			
			if Count ~= 0 then
				if Total + Count > 50 then break end
				Total += Count
				table.insert(List, {
					sourceId = SourceId,
					count = Count,
					sortTime = FrozenSortTimesModule(SourceId, p2)
				})
			end
		end
		table.sort(List, function(A, B): boolean
			return if A.sortTime == B.sortTime then A.sourceId < B.sourceId else A.sortTime < B.sortTime
		end)
		local IdList = {}
		local IdToHandle = {}
		
		for _, Value in List do
			for i = 1, Value.count do
				local Text: string = `{Value.sourceId}_{i}`
				table.insert(IdList, Text)
				IdToHandle[Text] = { messageId = Value.sourceId, rowIndex = i }
			end
		end
		return { idList = IdList, idToHandle = IdToHandle }
	end)
	
	return {
		getDisplayIds = SignalsModule.createComputed(function(p3)
			-- upvalues: Computed (copy)
			return Computed(p3).idList
		end, CryoModule.List.equals),
		getDisplayFromId = function(p3, p4, p5)
			-- upvalues: Computed (copy), T1 (copy), SignalsModule (upval), GetConversationMessageStoreModule (upval), T (upval), ClassifyMessageModule (upval), BuildRowDisplayModule (upval), resolveForRowSpec (copy), getMessageRowSpecs (copy)
			if p3 == nil then
				return nil
			end
			local IdToHandleEntry = Computed(false).idToHandle[p3]
			
			if IdToHandleEntry == nil then
				return nil
			end
			local MessageId = IdToHandleEntry.messageId
			local v1 = getMessageRowSpecs(MessageId)(p4)[IdToHandleEntry.rowIndex]
			
			if v1 == nil then
				return nil
			else
				return BuildRowDisplayModule(v1, resolveForRowSpec(v1, p4), p5 or {})
			end
		end,
		getMessageIdFromDisplayId = function(p3)
			-- upvalues: Computed (copy)
			if p3 == nil then
				return nil
			else
				local IdToHandleEntry = Computed(false).idToHandle[p3]
				
				return if IdToHandleEntry then IdToHandleEntry.messageId else nil
			end
		end
	}
end