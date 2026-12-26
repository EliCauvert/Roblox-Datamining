-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 52.7ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)
local SharedFlagsModule = require(Parent.SharedFlags)
local IsWhiteSpaceOnlyModule = require(ExpChat.isWhiteSpaceOnly)
local GetChatConfigurationStoreModule = require(ExpChat.Stores.GetChatConfigurationStore)
local ComputeNameColorFunction = require(Parent.ChatUIPrimitives).Utils.computeNameColor
local _ = require(ExpChat.TextChatMessageChatActionType)
local ExpChatSharedModule = require(ExpChat.Parent.ExpChatShared)
local ShouldRenderTextChannelInDefaultWindowFunction = ExpChatSharedModule.shouldRenderTextChannelInDefaultWindow
local GetTextChannelDisplayModeFunction = ExpChatSharedModule.getTextChannelDisplayMode
local GetTextAndTranslationModule = require(ExpChat.getTextAndTranslation)
local GetServerTimeNowMillisModule = require(ExpChat.BubbleChat.Helpers.getServerTimeNowMillis)
local ConfigModule = require(ExpChat.Config)
local SanitizeForRichTextModule = require(ExpChat.sanitizeForRichText)
local GenerateRichSystemMessageTextFormatModule = require(ExpChat.generateRichSystemMessageTextFormat)
local TextChatService = game:GetService("TextChatService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LlamaModule = require(Parent.llama)
local List = LlamaModule.List
local Dictionary = LlamaModule.Dictionary
local Set = LlamaModule.Set
local CreateSignalFunction = SignalsModule.createSignal
local CreateComputedFunction = SignalsModule.createComputed
local CreateProxyFunction = SignalsExperimentalModule.createProxy
local FFlagExpChatUseChatConfigStore = SharedFlagsModule.FFlagExpChatUseChatConfigStore
local FFlagEnableInExpChatRewriteModule = require(ExpChat.Flags.FFlagEnableInExpChatRewrite)
local FFlagEnableInExpChatSummaryOnLuaModule = require(ExpChat.Flags.FFlagEnableInExpChatSummaryOnLua)
local FIntExpChatRandomCharChangeLowerBoundModule = require(ExpChat.Flags.FIntExpChatRandomCharChangeLowerBound)
local FIntExpChatRandomCharChangeUpperBoundModule = require(ExpChat.Flags.FIntExpChatRandomCharChangeUpperBound)
local GetFFlagExpChatTelemetryEventTriggerModule = require(ExpChat.Flags.getFFlagExpChatTelemetryEventTrigger)
local FFlagExpChatClearHiddenMessagesPostAgeCheckModule = require(ExpChat.Flags.FFlagExpChatClearHiddenMessagesPostAgeCheck)
local FFlagExpChatEnableV2ChatWindowModule = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local GetFFlagTextChatEnableUniverseChatTabsFunction = ExpChatSharedModule.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatDisableUniverseBubbleChat = ExpChatSharedModule.Flags.FFlagExpChatDisableUniverseBubbleChat
local IsGlobalBubbleChatEnabledModule = require(ExpChat.isGlobalBubbleChatEnabled)
local FFlagExpChatGlobalTabDefaultModule = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local GetFFlagExpChatSyntheticSystemMessageRichTextFunction = ExpChatSharedModule.Flags.GetFFlagExpChatSyntheticSystemMessageRichText
local FFlagExpChatMessagesStoreKeepInByMessageIdModule = require(ExpChat.Flags.FFlagExpChatMessagesStoreKeepInByMessageId)
local FFlagExpChatPresetChatEnabled = ExpChatSharedModule.Flags.FFlagExpChatPresetChatEnabled
local GetFFlagExpChatProtectedChatInternalAPIsFunction = SharedFlagsModule.getFFlagExpChatProtectedChatInternalAPIs
local FFlagExpChatDictation = SharedFlagsModule.FFlagExpChatDictation
local FFlagExpChatMessagesStoreBatchModule = require(ExpChat.Flags.FFlagExpChatMessagesStoreBatch)
local FFlagExpChatMessagesStoreUseProxyModule = require(ExpChat.Flags.FFlagExpChatMessagesStoreUseProxy)
local FFlagExpChatMessagesStoreMemoryCleanupModule = require(ExpChat.Flags.FFlagExpChatMessagesStoreMemoryCleanup)
local FFlagExpChatEvictFloodcheckedFromWindowOrderModule = require(ExpChat.Flags.FFlagExpChatEvictFloodcheckedFromWindowOrder)
local FFlagExpChatFixLocalUserVerifiedBadgeModule = require(ExpChat.Flags.FFlagExpChatFixLocalUserVerifiedBadge)
local IsBorderlessBubbleChatEnabledModule = require(ExpChat.isBorderlessBubbleChatEnabled)
local ExpChatPresetChatEmojiEffectExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiEffectExperimentation
local LogPresetChatEmojiEffectExposureModule = require(ExpChat.PresetChat.logPresetChatEmojiEffectExposure)
local FFlagExpChatRenderHistoricalMessagesModule = require(ExpChat.Flags.FFlagExpChatRenderHistoricalMessages)
local FFlagExpChatMessageHistoryExperiment = SharedFlagsModule.FFlagExpChatMessageHistoryExperiment
local FFlagChatTranslationReadsUserGameSettings = SharedFlagsModule.FFlagChatTranslationReadsUserGameSettings
local ExpChatMessageHistoryExperimentation = require(Parent.SocialExperiments).ExpChatMessageHistoryExperimentation

function getChatTranslationEnabled()
	-- upvalues: FFlagChatTranslationReadsUserGameSettings (copy), TextChatService (copy)
	return if FFlagChatTranslationReadsUserGameSettings then UserSettings().GameSettings.ChatTranslationEnabled else TextChatService.ChatTranslationEnabled
end

return function(Callback)
	-- upvalues: CreateSignalFunction (copy), FFlagExpChatMessagesStoreUseProxyModule (copy), CreateProxyFunction (copy), CreateComputedFunction (copy), Dictionary (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (copy), FFlagExpChatMessagesStoreBatchModule (copy), SignalsExperimentalModule (copy), FFlagExpChatRenderHistoricalMessagesModule (copy), Players (copy), List (copy), ExpChatMessageHistoryExperimentation (copy), IsBorderlessBubbleChatEnabledModule (copy), GetServerTimeNowMillisModule (copy), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (copy), FFlagExpChatMessagesStoreMemoryCleanupModule (copy), HttpService (copy), FFlagExpChatMessagesStoreKeepInByMessageIdModule (copy), FFlagExpChatMessageHistoryExperiment (copy), FFlagExpChatEnableV2ChatWindowModule (copy), Set (copy), SanitizeForRichTextModule (copy), GetFFlagExpChatSyntheticSystemMessageRichTextFunction (copy), GenerateRichSystemMessageTextFormatModule (copy), FFlagExpChatDictation (copy), ComputeNameColorFunction (copy), FFlagEnableInExpChatRewriteModule (copy), GetTextAndTranslationModule (copy), GetFFlagExpChatProtectedChatInternalAPIsFunction (copy), IsWhiteSpaceOnlyModule (copy), FFlagExpChatFixLocalUserVerifiedBadgeModule (copy), FFlagExpChatPresetChatEnabled (copy), FFlagExpChatUseChatConfigStore (copy), GetChatConfigurationStoreModule (copy), ExpChatSharedModule (copy), FFlagEnableInExpChatSummaryOnLuaModule (copy), FFlagExpChatDisableUniverseBubbleChat (copy), FFlagExpChatGlobalTabDefaultModule (copy), IsGlobalBubbleChatEnabledModule (copy), ShouldRenderTextChannelInDefaultWindowFunction (copy), GetTextChannelDisplayModeFunction (copy), GetFFlagExpChatTelemetryEventTriggerModule (copy), ExpChatPresetChatEmojiEffectExperimentation (copy), LogPresetChatEmojiEffectExposureModule (copy), FIntExpChatRandomCharChangeLowerBoundModule (copy), FIntExpChatRandomCharChangeUpperBoundModule (copy), ConfigModule (copy), FFlagExpChatClearHiddenMessagesPostAgeCheckModule (copy)
	local Config = {
		canLocalUserChat = false,
		isBubbleChatEnabled = false,
		messageLimit = 50,
		nextMessageComponentPointer = 1,
		mutedUserIds = {},
		windowMessagesInOrder = {},
		windowMessagesInOrderByTabId = {},
		byMessageId = {},
		mockUserIdToPartOrModel = {},
		partOrModelToMockUserId = {},
		messagesBySenderId = {},
		messageComponentRingBuffer = {}
	}
	local Signal, Signal2 = CreateSignalFunction(Config.byMessageId)
	local Proxy = if FFlagExpChatMessagesStoreUseProxyModule then CreateProxyFunction({}) else nil
	local Signal1, Signal2_1 = CreateSignalFunction(Config.messagesBySenderId)
	local Proxy1 = if FFlagExpChatMessagesStoreUseProxyModule then CreateProxyFunction({}) else nil
	local Signal3, Signal2_2 = CreateSignalFunction(Config.windowMessagesInOrder)
	local Signal4, Signal2_3 = CreateSignalFunction(Config.windowMessagesInOrderByTabId)
	local Signal5, Signal2_4 = CreateSignalFunction(Config.mutedUserIds)
	local Signal6 = if Callback == nil then Signal5 else CreateComputedFunction(function(p1)
		-- upvalues: Signal5 (copy), Callback (copy)
		local Copy = table.clone((Signal5(p1)))
		
		for i in Callback(p1) do
			Copy[i] = true
		end
		return Copy
	end)
	local Signal7, Signal2_5 = CreateSignalFunction(Config.canLocalUserChat)
	local Signal8, _ = CreateSignalFunction(Config.isBubbleChatEnabled)
	local Signal9, Signal2_6 = CreateSignalFunction(Config.mockUserIdToPartOrModel)
	local Signal10, Signal2_7 = CreateSignalFunction(Config.partOrModelToMockUserId)
	local Signal11, Signal2_8 = CreateSignalFunction(false)
	local Signal12, Signal2_9 = CreateSignalFunction(Config.messageComponentRingBuffer)
	local Signal13, Signal2_10 = CreateSignalFunction(Config.nextMessageComponentPointer)
	local T = {}
	local Total = 0
	local Total1 = 0
	local T1 = {}
	local Signal14, Signal2_11 = CreateSignalFunction(nil)
	local Callback2 = nil
	local Callback1 = nil
	local Flag = false
	local Flag1 = false
	local T2 = {}
	
	local function readByMessageId()
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy)
		if FFlagExpChatMessagesStoreUseProxyModule then
			return Proxy
		else
			return Signal(false)
		end
	end
	
	local function readByMessageIdReactive(p2)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy)
		if FFlagExpChatMessagesStoreUseProxyModule then
			return Proxy(p2)
		else
			return Signal(p2)
		end
	end
	
	local function writeByMessageId(MessageId, JoinResult)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal2 (copy), Dictionary (upval)
		if FFlagExpChatMessagesStoreUseProxyModule then
			Proxy[MessageId] = JoinResult
			
			return
		end
		if JoinResult == nil then
			Signal2(function(p2)
				-- upvalues: Dictionary (upval), MessageId (copy)
				return Dictionary.removeKey(p2, MessageId)
			end)
		else
			Signal2(function(p2)
				-- upvalues: Dictionary (upval), MessageId (copy), JoinResult (copy)
				return Dictionary.join(p2, { [MessageId] = JoinResult })
			end)
		end
	end
	
	local function updateByMessageId(Key, Callback)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal2 (copy), Dictionary (upval)
		if FFlagExpChatMessagesStoreUseProxyModule then
			local ProxyEntry = Proxy[Key]
			
			if ProxyEntry then
				local CallbackResult = Callback(ProxyEntry)
				
				if CallbackResult then
					Proxy[Key] = CallbackResult
				end
			end
		else
			Signal2(function(p2)
				-- upvalues: Key (copy), Callback (copy), Dictionary (upval)
				if not p2 or not p2[Key] then
					return p2 or {}
				end
				local v1 = Callback(p2[Key])
				
				if v1 then
					return Dictionary.join(p2, { [Key] = v1 })
				else
					return p2
				end
			end)
		end
	end
	
	local function forEachByMessageId(Callback)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal2 (copy)
		if not FFlagExpChatMessagesStoreUseProxyModule then
			Signal2(function(List)
				-- upvalues: Callback (copy)
				if not List then
					return {}
				end
				local T = {}
				
				for i, Value in List do
					T[i] = Callback(i, Value) or Value
				end
				return T
			end)
			
			return
		end
		for i in Proxy do
			local ProxyEntry = Proxy[i]
			
			if ProxyEntry then
				local CallbackResult = Callback(i, ProxyEntry)
				
				if CallbackResult then
					Proxy[i] = CallbackResult
				end
			end
		end
	end
	
	local function readMessagesBySenderIdReactive(p2)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (copy), Signal1 (copy)
		if FFlagExpChatMessagesStoreUseProxyModule then
			return Proxy1(p2)
		else
			return Signal1(p2)
		end
	end
	
	local function writeMessagesBySenderId(Key, p2)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (copy), Signal2_1 (copy), Dictionary (upval)
		if FFlagExpChatMessagesStoreUseProxyModule then
			Proxy1[Key] = p2
			
			return
		end
		if p2 == nil then
			Signal2_1(function(p3)
				-- upvalues: Dictionary (upval), Key (copy)
				return Dictionary.removeKey(p3, Key)
			end)
		else
			Signal2_1(function(p3)
				-- upvalues: Dictionary (upval), Key (copy), p2 (copy)
				return Dictionary.join(p3, { [Key] = p2 })
			end)
		end
	end
	
	local function updateMessagesBySenderId(Key, Callback) --[[ Line: 379 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (copy), Signal2_1 (copy), Dictionary (upval)
		if FFlagExpChatMessagesStoreUseProxyModule then
			Proxy1[Key] = Callback(Proxy1[Key])
		else
			Signal2_1(function(p2)
				-- upvalues: Callback (copy), Key (copy), Dictionary (upval)
				local v1 = Callback(p2[Key])
				
				if v1 == nil then
					return Dictionary.removeKey(p2, Key)
				else
					return Dictionary.join(p2, { [Key] = v1 })
				end
			end)
		end
	end
	
	local function resolveChannelNameForMapOrder(p2, ChannelNameOverride)
		-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (copy)
		return if GetFFlagTextChatEnableUniverseChatTabsFunction() then if ChannelNameOverride then ChannelNameOverride elseif p2.textChannel then if p2.textChannel.Name == "RBXSystem" or not Signal11(false) then "RBXGeneral" else p2.textChannel.Name else nil elseif p2.textChannel then if p2.textChannel.Name == "RBXSystem" then "RBXGeneral" else p2.textChannel.Name else nil
	end
	
	local function maybeBatch(Callback: () -> ()) --[[ Line: 414 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval)
		if FFlagExpChatMessagesStoreBatchModule then
			SignalsExperimentalModule.batch(Callback)
		else
			Callback()
		end
	end
	
	local function batchWrites(Callback: () -> ())
		-- upvalues: Flag (ref), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval), Flag1 (ref), Callback1 (ref), maybeBatch (copy)
		if not Flag then
			Flag = true
			Flag1 = false
			maybeBatch(Callback)
			Flag = false
			
			if Flag1 then
				Flag1 = false
				Callback1()
			end
		elseif FFlagExpChatMessagesStoreBatchModule then
			SignalsExperimentalModule.batch(Callback)
		else
			Callback()
		end
	end
	
	local function isHistoricalWindowMessage(MessageId): boolean --[[ Line: 439 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy)
		local Proxy1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
		local ProxyEntry = Proxy1 and Proxy1[MessageId]
		
		return ProxyEntry ~= nil and ProxyEntry.isHistorical == true
	end
	
	local function countHistoricalPrefix(List, Callback): number
		local Count = 0
		
		for _, Value in ipairs(List) do
			local CallbackResult = Callback(Value)
			
			if not CallbackResult or not CallbackResult.isHistorical then break end
			Count += 1
		end
		return Count
	end
	
	local Computed = if FFlagExpChatRenderHistoricalMessagesModule then CreateComputedFunction(function(p2)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), countHistoricalPrefix (copy), Signal3 (copy)
		local ProxyResult = if FFlagExpChatMessagesStoreUseProxyModule then Proxy(p2) else Signal(p2)
		
		return (countHistoricalPrefix(Signal3(p2), function(p3)
			-- upvalues: ProxyResult (copy)
			return ProxyResult[p3]
		end))
	end) else nil
	local Computed1 = if FFlagExpChatRenderHistoricalMessagesModule then CreateComputedFunction(function(p2): number
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), Players (upval), Signal3 (copy)
		local ProxyResult = if FFlagExpChatMessagesStoreUseProxyModule then Proxy(p2) else Signal(p2)
		local Text = if Players.LocalPlayer then tostring(Players.LocalPlayer.UserId) else nil
		local Count = 0
		
		for _, Value in Signal3(p2) do
			local ProxyResultEntry = ProxyResult[Value]
			
			if not ProxyResultEntry or not ProxyResultEntry.isHistorical then break end
			if ProxyResultEntry.userId ~= Text then
				Count += 1
			end
		end
		return Count
	end) else nil
	
	local function insertWindowMessageIdInOrder(p3, MessageId, IsHistorical)
		-- upvalues: FFlagExpChatRenderHistoricalMessagesModule (upval), List (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), countHistoricalPrefix (copy)
		if not FFlagExpChatRenderHistoricalMessagesModule or not IsHistorical then
			return List.append(p3, MessageId)
		end
		local Proxy1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
		local CountHistoricalPrefixResult: number = countHistoricalPrefix(p3, function(p4)
			-- upvalues: Proxy1 (copy)
			return Proxy1[p4]
		end)
		
		if CountHistoricalPrefixResult == #p3 then
			return List.append(p3, MessageId)
		else
			return List.insert(p3, CountHistoricalPrefixResult + 1, MessageId)
		end
	end
	
	local function capHistoricalPrefix(p3, JoinResult)
		-- upvalues: ExpChatMessageHistoryExperimentation (upval), Signal7 (copy), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), countHistoricalPrefix (copy), List (upval)
		if not JoinResult.isHistorical then
			return p3
		end
		local HistoryArm = ExpChatMessageHistoryExperimentation.getHistoryArm(Signal7(false))
		local Proxy1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
		local CountHistoricalPrefixResult = countHistoricalPrefix(p3, function(MessageId)
			-- upvalues: JoinResult (copy), Proxy1 (copy)
			return if MessageId == JoinResult.messageId then JoinResult else Proxy1 and Proxy1[MessageId]
		end)
		local MaxAgeSeconds = if HistoryArm then HistoryArm.maxAgeSeconds else 0
		local Largest = math.max(1, CountHistoricalPrefixResult - (if HistoryArm then HistoryArm.maxCount else 0) + 1)
		
		if MaxAgeSeconds > 0 then
			local Elapsed = workspace:GetServerTimeNow() - MaxAgeSeconds
			
			for i = Largest, CountHistoricalPrefixResult do
				local MessageId = p3[i]
				local JoinResult1 = if MessageId == JoinResult.messageId then JoinResult else Proxy1 and Proxy1[MessageId]
				
				if JoinResult1 and Elapsed <= JoinResult1.timestamp.UnixTimestamp then break end
				Largest = i + 1
			end
		end
		if Largest == 1 then
			return p3
		elseif #p3 < Largest then
			return {}
		else
			return List.slice(p3, Largest)
		end
	end
	
	local function shouldDropHistoricalAtLimit(p4) --[[ Line: 541 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Signal3 (copy), Config (copy), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), isHistoricalWindowMessage (copy)
		local SignalResult = Signal3(false)
		local IsVisibleInChatWindow = false
		
		if p4.isHistorical == true then
			IsVisibleInChatWindow = p4.isVisibleInChatWindow
			
			if IsVisibleInChatWindow then
				IsVisibleInChatWindow = false
				
				if Config.messageLimit <= #SignalResult then
					local SignalResultEntry = SignalResult[1]
					IsVisibleInChatWindow = not isHistoricalWindowMessage(SignalResultEntry)
				end
			end
		end
		return IsVisibleInChatWindow
	end
	
	local function syncPoolForInsert(p4, p5) --[[ Line: 549 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag1 (ref), Callback2 (ref), Flag (ref), Callback1 (ref)
		if not p5 and not Flag1 then
			Callback2(p4)
			
			return
		end
		if Flag then
			Flag1 = true
		else
			Callback1()
		end
	end
	
	local function keepHistoricalFlag(p4)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), Dictionary (upval), isHistoricalWindowMessage (copy)
		local MessageId = p4.messageId
		
		if isHistoricalWindowMessage(MessageId) then
			return Dictionary.join(p4, { isHistorical = true })
		else
			return p4
		end
	end
	
	local function addMessage(p4)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), IsBorderlessBubbleChatEnabledModule (upval), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (copy), List (upval), resolveChannelNameForMapOrder (copy), Signal2_3 (copy), Dictionary (upval), Signal2 (copy), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (copy), Signal2_1 (copy), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (copy), keepHistoricalFlag (copy), Signal3 (copy), Config (copy), Signal10 (copy), HttpService (upval), Signal2_6 (copy), Signal2_7 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (copy), Signal4 (copy), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (copy), T2 (copy), insertWindowMessageIdInOrder (copy), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (copy), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (copy), Flag1 (ref), Callback2 (ref), Flag (ref), Callback1 (ref), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval), updateMessagesBySenderId (copy), syncPoolForInsert (copy), isHistoricalWindowMessage (copy), shouldDropHistoricalAtLimit (copy)
		local function v148()
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval), IsBorderlessBubbleChatEnabledModule (upval), p4 (copy), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (upval), List (upval), resolveChannelNameForMapOrder (upval), Signal2_3 (upval), Dictionary (upval), Signal2 (upval), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (upval), Signal2_1 (upval), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (upval), keepHistoricalFlag (upval), Signal3 (upval), Config (upval), Signal10 (upval), HttpService (upval), Signal2_6 (upval), Signal2_7 (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (upval), Signal4 (upval), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (upval), T2 (upval), insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (upval), Flag1 (upval), Callback2 (upval), Flag (upval), Callback1 (upval), updateMessagesBySenderId (upval), syncPoolForInsert (upval), isHistoricalWindowMessage (upval), shouldDropHistoricalAtLimit (upval)
			local v1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
			
			if IsBorderlessBubbleChatEnabledModule() then
				local v2 = v1 and v1[p4.messageId]
				p4.bubbleChatReceivedAtMillis = v2 and v2.bubbleChatReceivedAtMillis or GetServerTimeNowMillisModule()
			end
			if v1 and v1[p4.messageId] then
				if FFlagExpChatEvictFloodcheckedFromWindowOrderModule and (p4.status == Enum.TextChatMessageStatus.Floodchecked or p4.status == Enum.TextChatMessageStatus.MessageTooLong) then
					Signal2_2(function(p5)
						-- upvalues: List (upval), p4 (upval)
						return List.filter(p5, function(MessageId): boolean
							-- upvalues: p4 (upval)
							return MessageId ~= p4.messageId
						end)
					end)
					local v3 = resolveChannelNameForMapOrder(p4, p4.channelNameOverride)
					
					if v3 then
						Signal2_3(function(p5)
							-- upvalues: v3 (copy), List (upval), p4 (upval), Dictionary (upval)
							local v4 = p5[v3]
							
							if v4 then
								return Dictionary.join(p5, {
									[v3] = List.filter(v4, function(MessageId): boolean
										-- upvalues: p4 (upval)
										return MessageId ~= p4.messageId
									end)
								})
							else
								return p5
							end
						end)
					end
					local MessageId = p4.messageId
					
					if FFlagExpChatMessagesStoreUseProxyModule then
						Proxy[MessageId] = nil
					else
						Signal2(function(p5)
							-- upvalues: Dictionary (upval), MessageId (copy)
							return Dictionary.removeKey(p5, MessageId)
						end)
					end
					if p4.userId then
						local UserId = p4.userId
						
						local function v157(p5)
							-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), p4 (upval)
							if p5 then
								local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p5, function(MessageId): boolean
									-- upvalues: p4 (upval)
									return MessageId ~= p4.messageId
								end) else List.filter(p5, function(p6): boolean
									-- upvalues: p4 (upval)
									return p6.messageId ~= p4.messageId
								end)
								
								return if #FilterResult == 0 then nil else FilterResult
							else
								return nil
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId] = v157(Proxy1[UserId])
							
							return
						end
						Signal2_1(function(p5)
							-- upvalues: v157 (copy), UserId (copy), Dictionary (upval)
							local v4 = v157(p5[UserId])
							
							if v4 == nil then
								return Dictionary.removeKey(p5, UserId)
							else
								return Dictionary.join(p5, { [UserId] = v4 })
							end
						end)
					end
				else
					if FFlagExpChatRenderHistoricalMessagesModule then
						writeByMessageId(p4.messageId, keepHistoricalFlag(p4))
					else
						writeByMessageId(p4.messageId, p4)
					end
					if not FFlagExpChatMessagesStoreMemoryCleanupModule and p4.userId then
						local UserId1 = p4.userId
						
						local function v159(List1)
							-- upvalues: p4 (upval), List (upval)
							if not List1 then
								return nil
							end
							local v4 = nil
							
							for i, Value in ipairs(List1) do
								if Value.messageId == p4.messageId then
									v4 = i
									break
								end
							end
							if v4 then
								return List.set(List1, v4, p4)
							else
								return List1
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId1] = v159(Proxy1[UserId1])
							
							return
						end
						Signal2_1(function(p5)
							-- upvalues: v159 (copy), UserId1 (copy), Dictionary (upval)
							local v5 = v159(p5[UserId1])
							
							if v5 == nil then
								return Dictionary.removeKey(p5, UserId1)
							else
								return Dictionary.join(p5, { [UserId1] = v5 })
							end
						end)
					end
				end
			else
				if FFlagExpChatRenderHistoricalMessagesModule then
					if shouldDropHistoricalAtLimit(p4) then return end
				end
				local UserId2 = p4.userId
				local PartOrModel = p4.partOrModel
				
				if not UserId2 and PartOrModel then
					UserId2 = Signal10(false)[PartOrModel]
					
					if not UserId2 then
						UserId2 = HttpService:GenerateGUID(false)
						Signal2_6(function(p5)
							-- upvalues: Dictionary (upval), UserId2 (ref), PartOrModel (copy)
							return Dictionary.join(p5, { [UserId2] = PartOrModel })
						end)
						Signal2_7(function(p5)
							-- upvalues: Dictionary (upval), PartOrModel (copy), UserId2 (ref)
							return Dictionary.join(p5, { [PartOrModel] = UserId2 })
						end)
					end
				end
				local JoinResult = if UserId2 == p4.userId then p4 else Dictionary.join(p4, { userId = UserId2 })
				local ChannelNameOverride = nil
				
				if GetFFlagTextChatEnableUniverseChatTabsFunction() and JoinResult.channelNameOverride then
					ChannelNameOverride = JoinResult.channelNameOverride
				elseif JoinResult.textChannel then
					ChannelNameOverride = if JoinResult.textChannel.Name == "RBXSystem" or GetFFlagTextChatEnableUniverseChatTabsFunction() and not Signal11(false) then "RBXGeneral" else JoinResult.textChannel.Name
				end
				if JoinResult.isVisibleInChatWindow then
					local v4 = Signal3(false)
					local T = if ChannelNameOverride then Signal4(false)[ChannelNameOverride] or {} else {}
					
					if Config.messageLimit <= #v4 then
						local MessageId1 = v4[1]
						local v5 = v1 and v1[MessageId1]
						
						if v5 then
							if not FFlagExpChatMessagesStoreKeepInByMessageIdModule then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[MessageId1] = nil
								else
									Signal2(function(p5)
										-- upvalues: Dictionary (upval), MessageId1 (copy)
										return Dictionary.removeKey(p5, MessageId1)
									end)
								end
							end
							if v5.userId then
								local UserId3 = v5.userId
								
								local function v169(p5)
									-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), MessageId1 (copy), Signal9 (upval), v5 (copy), Signal2_7 (upval), Dictionary (upval), Signal2_6 (upval)
									if not p5 then
										return nil
									end
									local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p5, function(p6): boolean
										-- upvalues: MessageId1 (upval)
										return p6 ~= MessageId1
									end) else List.filter(p5, function(p6): boolean
										-- upvalues: MessageId1 (upval)
										return p6.messageId ~= MessageId1
									end)
									
									if #FilterResult ~= 0 then
										return FilterResult
									end
									local v6 = Signal9(false)
									
									if v6[v5.userId] then
										local v7 = v6[v5.userId]
										Signal2_7(function(p6)
											-- upvalues: Dictionary (upval), v7 (copy)
											return Dictionary.removeKey(p6, v7)
										end)
										Signal2_6(function(p6)
											-- upvalues: Dictionary (upval), v5 (upval)
											return Dictionary.removeKey(p6, v5.userId)
										end)
									end
									return nil
								end
								
								
								updateMessagesBySenderId(UserId3, v169)
							end
							Signal2_2(function(p5)
								-- upvalues: List (upval)
								return List.removeIndex(p5, 1)
							end)
							
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[MessageId1] = nil
							end
						end
					end
					if ChannelNameOverride and Config.messageLimit <= #T then
						local Entry = T[1]
						
						if Entry then
							Signal2_3(function(p5)
								-- upvalues: ChannelNameOverride (ref), List (upval), Dictionary (upval)
								local RemoveIndexResult = List.removeIndex(p5[ChannelNameOverride] or {}, 1)
								
								return Dictionary.join(p5, { [ChannelNameOverride] = RemoveIndexResult })
							end)
							
							if v1 and v1[Entry] then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[Entry] = nil
								else
									Signal2(function(p5)
										-- upvalues: Dictionary (upval), Entry (copy)
										return Dictionary.removeKey(p5, Entry)
									end)
								end
							end
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[Entry] = nil
							end
						end
					end
				end
				writeByMessageId(JoinResult.messageId, JoinResult)
				
				if JoinResult.userId then
					local UserId = JoinResult.userId
					
					local function v152(p5)
						-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), JoinResult (copy), List (upval)
						local p6 = p5 or {}
						local Flag = false
						repeat
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								for _, Value in ipairs(p6) do
									if Value == JoinResult.messageId then
										Flag = true
										break
									end
								end
								break
							end
							for _, Value1 in ipairs(p6) do
								if Value1.messageId == JoinResult.messageId then
									Flag = true
								end
							end
							break
						until true
						if Flag then
							return p6
						else
							return List.append(p6, if FFlagExpChatMessagesStoreMemoryCleanupModule then JoinResult.messageId else JoinResult)
						end
					end
					
					
					updateMessagesBySenderId(UserId, v152)
				end
				local v6 = false
				
				if JoinResult.isVisibleInChatWindow then
					Signal2_2(function(p5)
						-- upvalues: insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
						local v7 = insertWindowMessageIdInOrder(p5, JoinResult.messageId, JoinResult.isHistorical)
						v6 = v6 or v7[#v7] ~= JoinResult.messageId
						
						if FFlagExpChatMessageHistoryExperiment then
							local v8 = capHistoricalPrefix(v7, JoinResult)
							v6 = v6 or #v8 < #v7
							
							return v8
						else
							return v7
						end
					end)
					
					if ChannelNameOverride then
						Signal2_3(function(p5)
							-- upvalues: ChannelNameOverride (ref), insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), Dictionary (upval)
							local v7 = insertWindowMessageIdInOrder(p5[ChannelNameOverride] or {}, JoinResult.messageId, JoinResult.isHistorical)
							v6 = v6 or v7[#v7] ~= JoinResult.messageId
							
							if FFlagExpChatMessageHistoryExperiment then
								v7 = capHistoricalPrefix(v7, JoinResult)
							end
							return Dictionary.join(p5, { [ChannelNameOverride] = v7 })
						end)
					end
					if FFlagExpChatEnableV2ChatWindowModule then
						local ChannelNameOverride1 = Signal14(false)
						
						if ChannelNameOverride1 == nil or ChannelNameOverride == ChannelNameOverride1 then
							local MessageId2 = JoinResult.messageId
							syncPoolForInsert(MessageId2, v6)
						end
					end
				end
			end
		end
		
		if FFlagExpChatMessagesStoreBatchModule then
			SignalsExperimentalModule.batch(v148)
		else
			v148()
		end
	end
	
	local T3 = {}
	
	local function getUserMessageCache(p5)
		-- upvalues: T3 (copy), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), CreateComputedFunction (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (copy), Signal1 (copy), Proxy (copy), Signal (copy), Signal6 (copy), Set (upval)
		local Text = tostring(p5)
		
		if not T3[Text] then
			T3[Text] = {}
			
			if not FFlagExpChatMessagesStoreMemoryCleanupModule then
				T3[Text].messages = CreateComputedFunction(function(p6)
					-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (upval), Signal1 (upval), Text (copy)
					return (if FFlagExpChatMessagesStoreUseProxyModule then Proxy1(p6) else Signal1(p6))[Text] or {}
				end)
			end
			if FFlagExpChatMessagesStoreMemoryCleanupModule then
				T3[Text].bubbleMessages = CreateComputedFunction(function(p6)
					-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (upval), Signal1 (upval), Text (copy), Proxy (upval), Signal (upval), Signal6 (upval), Set (upval)
					local ProxyResultEntry = (if FFlagExpChatMessagesStoreUseProxyModule then Proxy1(p6) else Signal1(p6))[Text] or {}
					local ProxyResult = if FFlagExpChatMessagesStoreUseProxyModule then Proxy(p6) else Signal(p6)
					local SignalResult = Signal6(p6)
					local List = {}
					
					for _, Value in ipairs(ProxyResultEntry) do
						local ProxyResultEntry1 = ProxyResult[Value]
						
						if ProxyResultEntry1 then
							local HasResult = ProxyResultEntry1.userId and Set.has(SignalResult, ProxyResultEntry1.userId) or false
							
							if ProxyResultEntry1.isVisibleInBubbleChat and not HasResult then
								table.insert(List, ProxyResultEntry1)
							end
						end
					end
					return List
				end)
			else
				T3[Text].bubbleMessages = CreateComputedFunction(function(p7)
					-- upvalues: T3 (upval), Text (copy), Signal6 (upval), Set (upval)
					local MessagesResult = T3[Text].messages(p7)
					local SignalResult = Signal6(p7)
					local List = {}
					
					for _, Value in ipairs(MessagesResult) do
						local HasResult = Value.userId and Set.has(SignalResult, Value.userId) or false
						
						if Value.isVisibleInBubbleChat and not HasResult then
							table.insert(List, Value)
						end
					end
					return List
				end)
			end
			if not FFlagExpChatMessagesStoreMemoryCleanupModule then
				T3[Text].lastMessage = CreateComputedFunction(function(p7)
					-- upvalues: T3 (upval), Text (copy)
					local MessagesResult = T3[Text].messages(p7)
					
					return if #MessagesResult > 0 then MessagesResult[#MessagesResult] else nil
				end)
			end
		end
		return T3[Text]
	end
	
	local function getUserMessages(p6)
		-- upvalues: getUserMessageCache (copy)
		return getUserMessageCache(p6).messages
	end
	
	local function getUserLastMessage(p6)
		-- upvalues: getUserMessageCache (copy)
		return getUserMessageCache(p6).lastMessage
	end
	
	local function createMessagesArraySignal()
		-- upvalues: CreateComputedFunction (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy)
		return CreateComputedFunction(function(p6)
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval)
			local ProxyResult = if FFlagExpChatMessagesStoreUseProxyModule then Proxy(p6) else Signal(p6)
			
			if not ProxyResult then
				return {}
			end
			local List = {}
			
			for _, Value in ProxyResult do
				table.insert(List, Value)
			end
			return List
		end)
	end
	
	local function addSystemMessage(p6, p7, Metadata, p8, p9, TextChannel)
		-- upvalues: SanitizeForRichTextModule (upval), GetFFlagExpChatSyntheticSystemMessageRichTextFunction (upval), GenerateRichSystemMessageTextFormatModule (upval), FFlagExpChatDictation (upval), HttpService (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), IsBorderlessBubbleChatEnabledModule (upval), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (copy), List (upval), resolveChannelNameForMapOrder (copy), Signal2_3 (copy), Dictionary (upval), Signal2 (copy), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (copy), Signal2_1 (copy), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (copy), keepHistoricalFlag (copy), Signal3 (copy), Config (copy), Signal10 (copy), Signal2_6 (copy), Signal2_7 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (copy), Signal4 (copy), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (copy), T2 (copy), insertWindowMessageIdInOrder (copy), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (copy), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (copy), Flag1 (ref), Callback2 (ref), Flag (ref), Callback1 (ref), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval)
		local SanitizeForRichTextModuleResult = SanitizeForRichTextModule(p6)
		local Data = {
			userId = nil,
			prefixText = "",
			translation = nil,
			useTranslation = false,
			isVisibleInChatWindow = true,
			isVisibleInBubbleChat = false,
			shouldOverrideBubbleChatSettings = false,
			bubbleChatMessageProperties = nil,
			chatWindowMessageProperties = nil,
			textChatMessageInstance = nil,
			partOrModel = nil,
			text = if GetFFlagExpChatSyntheticSystemMessageRichTextFunction() then GenerateRichSystemMessageTextFormatModule(SanitizeForRichTextModuleResult, if FFlagExpChatDictation then p9 else nil, p8) else SanitizeForRichTextModuleResult,
			messageId = HttpService:GenerateGUID(false),
			timestamp = DateTime.fromUnixTimestampMillis(workspace:GetServerTimeNow() * 1000),
			status = Enum.TextChatMessageStatus.Success,
			textChannel = TextChannel,
			channelNameOverride = if TextChannel == nil then p7 else nil,
			metadata = Metadata
		}
		
		local function v202()
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval), IsBorderlessBubbleChatEnabledModule (upval), Data (copy), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (upval), List (upval), resolveChannelNameForMapOrder (upval), Signal2_3 (upval), Dictionary (upval), Signal2 (upval), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (upval), Signal2_1 (upval), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (upval), keepHistoricalFlag (upval), Signal3 (upval), Config (upval), Signal10 (upval), HttpService (upval), Signal2_6 (upval), Signal2_7 (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (upval), Signal4 (upval), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (upval), T2 (upval), insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (upval), Flag1 (upval), Callback2 (upval), Flag (upval), Callback1 (upval)
			local v1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
			
			if IsBorderlessBubbleChatEnabledModule() then
				local v2 = v1 and v1[Data.messageId]
				Data.bubbleChatReceivedAtMillis = v2 and v2.bubbleChatReceivedAtMillis or GetServerTimeNowMillisModule()
			end
			if v1 and v1[Data.messageId] then
				if FFlagExpChatEvictFloodcheckedFromWindowOrderModule and (Data.status == Enum.TextChatMessageStatus.Floodchecked or Data.status == Enum.TextChatMessageStatus.MessageTooLong) then
					Signal2_2(function(p10)
						-- upvalues: List (upval), Data (upval)
						return List.filter(p10, function(MessageId): boolean
							-- upvalues: Data (upval)
							return MessageId ~= Data.messageId
						end)
					end)
					local v3 = resolveChannelNameForMapOrder(Data, Data.channelNameOverride)
					
					if v3 then
						Signal2_3(function(p10)
							-- upvalues: v3 (copy), List (upval), Data (upval), Dictionary (upval)
							local v4 = p10[v3]
							
							if v4 then
								return Dictionary.join(p10, {
									[v3] = List.filter(v4, function(MessageId): boolean
										-- upvalues: Data (upval)
										return MessageId ~= Data.messageId
									end)
								})
							else
								return p10
							end
						end)
					end
					local MessageId = Data.messageId
					
					if FFlagExpChatMessagesStoreUseProxyModule then
						Proxy[MessageId] = nil
					else
						Signal2(function(p10)
							-- upvalues: Dictionary (upval), MessageId (copy)
							return Dictionary.removeKey(p10, MessageId)
						end)
					end
					if Data.userId then
						local UserId = Data.userId
						
						local function v157(p10)
							-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), Data (upval)
							if p10 then
								local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p10, function(MessageId): boolean
									-- upvalues: Data (upval)
									return MessageId ~= Data.messageId
								end) else List.filter(p10, function(p11): boolean
									-- upvalues: Data (upval)
									return p11.messageId ~= Data.messageId
								end)
								
								return if #FilterResult == 0 then nil else FilterResult
							else
								return nil
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId] = v157(Proxy1[UserId])
							
							return
						end
						Signal2_1(function(p10)
							-- upvalues: v157 (copy), UserId (copy), Dictionary (upval)
							local v4 = v157(p10[UserId])
							
							if v4 == nil then
								return Dictionary.removeKey(p10, UserId)
							else
								return Dictionary.join(p10, { [UserId] = v4 })
							end
						end)
					end
				else
					if FFlagExpChatRenderHistoricalMessagesModule then
						writeByMessageId(Data.messageId, keepHistoricalFlag(Data))
					else
						writeByMessageId(Data.messageId, Data)
					end
					if not FFlagExpChatMessagesStoreMemoryCleanupModule and Data.userId then
						local UserId1 = Data.userId
						
						local function v159(List1)
							-- upvalues: Data (upval), List (upval)
							if not List1 then
								return nil
							end
							local v4 = nil
							
							for i, Value in ipairs(List1) do
								if Value.messageId == Data.messageId then
									v4 = i
									break
								end
							end
							if v4 then
								return List.set(List1, v4, Data)
							else
								return List1
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId1] = v159(Proxy1[UserId1])
							
							return
						end
						Signal2_1(function(p10)
							-- upvalues: v159 (copy), UserId1 (copy), Dictionary (upval)
							local v5 = v159(p10[UserId1])
							
							if v5 == nil then
								return Dictionary.removeKey(p10, UserId1)
							else
								return Dictionary.join(p10, { [UserId1] = v5 })
							end
						end)
					end
				end
			else
				if FFlagExpChatRenderHistoricalMessagesModule then
					if shouldDropHistoricalAtLimit(Data) then return end
				end
				local UserId2 = Data.userId
				local PartOrModel = Data.partOrModel
				
				if not UserId2 and PartOrModel then
					UserId2 = Signal10(false)[PartOrModel]
					
					if not UserId2 then
						UserId2 = HttpService:GenerateGUID(false)
						Signal2_6(function(p10)
							-- upvalues: Dictionary (upval), UserId2 (ref), PartOrModel (copy)
							return Dictionary.join(p10, { [UserId2] = PartOrModel })
						end)
						Signal2_7(function(p10)
							-- upvalues: Dictionary (upval), PartOrModel (copy), UserId2 (ref)
							return Dictionary.join(p10, { [PartOrModel] = UserId2 })
						end)
					end
				end
				local JoinResult = if UserId2 == Data.userId then Data else Dictionary.join(Data, { userId = UserId2 })
				local ChannelNameOverride = nil
				
				if GetFFlagTextChatEnableUniverseChatTabsFunction() and JoinResult.channelNameOverride then
					ChannelNameOverride = JoinResult.channelNameOverride
				elseif JoinResult.textChannel then
					ChannelNameOverride = if JoinResult.textChannel.Name == "RBXSystem" or GetFFlagTextChatEnableUniverseChatTabsFunction() and not Signal11(false) then "RBXGeneral" else JoinResult.textChannel.Name
				end
				if JoinResult.isVisibleInChatWindow then
					local v4 = Signal3(false)
					local T = if ChannelNameOverride then Signal4(false)[ChannelNameOverride] or {} else {}
					
					if Config.messageLimit <= #v4 then
						local MessageId1 = v4[1]
						local v5 = v1 and v1[MessageId1]
						
						if v5 then
							if not FFlagExpChatMessagesStoreKeepInByMessageIdModule then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[MessageId1] = nil
								else
									Signal2(function(p10)
										-- upvalues: Dictionary (upval), MessageId1 (copy)
										return Dictionary.removeKey(p10, MessageId1)
									end)
								end
							end
							if v5.userId then
								local UserId3 = v5.userId
								
								local function v169(p10)
									-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), MessageId1 (copy), Signal9 (upval), v5 (copy), Signal2_7 (upval), Dictionary (upval), Signal2_6 (upval)
									if not p10 then
										return nil
									end
									local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p10, function(p11): boolean
										-- upvalues: MessageId1 (upval)
										return p11 ~= MessageId1
									end) else List.filter(p10, function(p11): boolean
										-- upvalues: MessageId1 (upval)
										return p11.messageId ~= MessageId1
									end)
									
									if #FilterResult ~= 0 then
										return FilterResult
									end
									local v6 = Signal9(false)
									
									if v6[v5.userId] then
										local v7 = v6[v5.userId]
										Signal2_7(function(p11)
											-- upvalues: Dictionary (upval), v7 (copy)
											return Dictionary.removeKey(p11, v7)
										end)
										Signal2_6(function(p11)
											-- upvalues: Dictionary (upval), v5 (upval)
											return Dictionary.removeKey(p11, v5.userId)
										end)
									end
									return nil
								end
								
								
								updateMessagesBySenderId(UserId3, v169)
							end
							Signal2_2(function(p10)
								-- upvalues: List (upval)
								return List.removeIndex(p10, 1)
							end)
							
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[MessageId1] = nil
							end
						end
					end
					if ChannelNameOverride and Config.messageLimit <= #T then
						local Entry = T[1]
						
						if Entry then
							Signal2_3(function(p10)
								-- upvalues: ChannelNameOverride (ref), List (upval), Dictionary (upval)
								local RemoveIndexResult = List.removeIndex(p10[ChannelNameOverride] or {}, 1)
								
								return Dictionary.join(p10, { [ChannelNameOverride] = RemoveIndexResult })
							end)
							
							if v1 and v1[Entry] then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[Entry] = nil
								else
									Signal2(function(p10)
										-- upvalues: Dictionary (upval), Entry (copy)
										return Dictionary.removeKey(p10, Entry)
									end)
								end
							end
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[Entry] = nil
							end
						end
					end
				end
				writeByMessageId(JoinResult.messageId, JoinResult)
				
				if JoinResult.userId then
					local UserId = JoinResult.userId
					
					local function v152(p10)
						-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), JoinResult (copy), List (upval)
						local p11 = p10 or {}
						local Flag = false
						repeat
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								for _, Value in ipairs(p11) do
									if Value == JoinResult.messageId then
										Flag = true
										break
									end
								end
								break
							end
							for _, Value1 in ipairs(p11) do
								if Value1.messageId == JoinResult.messageId then
									Flag = true
								end
							end
							break
						until true
						if Flag then
							return p11
						else
							return List.append(p11, if FFlagExpChatMessagesStoreMemoryCleanupModule then JoinResult.messageId else JoinResult)
						end
					end
					
					
					updateMessagesBySenderId(UserId, v152)
				end
				local v6 = false
				
				if JoinResult.isVisibleInChatWindow then
					Signal2_2(function(p10)
						-- upvalues: insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
						local v7 = insertWindowMessageIdInOrder(p10, JoinResult.messageId, JoinResult.isHistorical)
						v6 = v6 or v7[#v7] ~= JoinResult.messageId
						
						if FFlagExpChatMessageHistoryExperiment then
							local v8 = capHistoricalPrefix(v7, JoinResult)
							v6 = v6 or #v8 < #v7
							
							return v8
						else
							return v7
						end
					end)
					
					if ChannelNameOverride then
						Signal2_3(function(p10)
							-- upvalues: ChannelNameOverride (ref), insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), Dictionary (upval)
							local v7 = insertWindowMessageIdInOrder(p10[ChannelNameOverride] or {}, JoinResult.messageId, JoinResult.isHistorical)
							v6 = v6 or v7[#v7] ~= JoinResult.messageId
							
							if FFlagExpChatMessageHistoryExperiment then
								v7 = capHistoricalPrefix(v7, JoinResult)
							end
							return Dictionary.join(p10, { [ChannelNameOverride] = v7 })
						end)
					end
					if FFlagExpChatEnableV2ChatWindowModule then
						local ChannelNameOverride1 = Signal14(false)
						
						if ChannelNameOverride1 == nil or ChannelNameOverride == ChannelNameOverride1 then
							local MessageId2 = JoinResult.messageId
							syncPoolForInsert(MessageId2, v6)
						end
					end
				end
			end
		end
		
		if FFlagExpChatMessagesStoreBatchModule then
			SignalsExperimentalModule.batch(v202)
		else
			v202()
		end
	end
	
	local function formatPrefixForUniverseChatTabs(PrefixTextInternal, p10, TextChatMessage)
		-- upvalues: GetFFlagTextChatEnableUniverseChatTabsFunction (upval), ComputeNameColorFunction (upval), Players (upval)
		return if GetFFlagTextChatEnableUniverseChatTabsFunction() and p10 and #PrefixTextInternal ~= 0 then `<font color="#{(if TextChatMessage.TextSource then ComputeNameColorFunction(TextChatMessage.TextSource.Username) else ComputeNameColorFunction(if Players.LocalPlayer then Players.LocalPlayer.Name else "")):ToHex()}">{PrefixTextInternal}</font>` else PrefixTextInternal
	end
	
	local function handleIncomingOrOutgoingMessage(TextChatMessage, p10, p11, Enabled, IsHistorical)
		-- upvalues: FFlagEnableInExpChatRewriteModule (upval), GetTextAndTranslationModule (upval), GetFFlagExpChatProtectedChatInternalAPIsFunction (upval), IsWhiteSpaceOnlyModule (upval), FFlagExpChatFixLocalUserVerifiedBadgeModule (upval), Players (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), Signal7 (copy), FFlagExpChatPresetChatEnabled (upval), Signal6 (copy), Set (upval), FFlagExpChatUseChatConfigStore (upval), GetChatConfigurationStoreModule (upval), ExpChatSharedModule (upval), Signal8 (copy), FFlagEnableInExpChatSummaryOnLuaModule (upval), FFlagExpChatDisableUniverseBubbleChat (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), FFlagExpChatGlobalTabDefaultModule (upval), IsGlobalBubbleChatEnabledModule (upval), ShouldRenderTextChannelInDefaultWindowFunction (upval), GetTextChannelDisplayModeFunction (upval), formatPrefixForUniverseChatTabs (copy), GetFFlagExpChatTelemetryEventTriggerModule (upval), FFlagExpChatMessageHistoryExperiment (upval), ExpChatMessageHistoryExperimentation (upval), IsBorderlessBubbleChatEnabledModule (upval), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (copy), List (upval), resolveChannelNameForMapOrder (copy), Signal2_3 (copy), Dictionary (upval), Signal2 (copy), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (copy), Signal2_1 (copy), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (copy), keepHistoricalFlag (copy), Signal3 (copy), Config (copy), Signal10 (copy), HttpService (upval), Signal2_6 (copy), Signal2_7 (copy), Signal11 (copy), Signal4 (copy), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (copy), T2 (copy), insertWindowMessageIdInOrder (copy), capHistoricalPrefix (copy), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (copy), Flag1 (ref), Callback2 (ref), Flag (ref), Callback1 (ref), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval), ExpChatPresetChatEmojiEffectExperimentation (upval), LogPresetChatEmojiEffectExposureModule (upval), maybeBatch (copy)
		local TextAndTranslationModule = nil
		local TextAndTranslationModule2 = nil
		if FFlagEnableInExpChatRewriteModule then
			TextAndTranslationModule, TextAndTranslationModule2 = GetTextAndTranslationModule(TextChatMessage)
		else
			TextAndTranslationModule = if GetFFlagExpChatProtectedChatInternalAPIsFunction() then TextChatMessage.TextInternal else TextChatMessage.Text
			TextAndTranslationModule2 = if GetFFlagExpChatProtectedChatInternalAPIsFunction() then TextChatMessage.TranslationInternal else TextChatMessage.Translation
		end
		if IsWhiteSpaceOnlyModule(TextAndTranslationModule) and TextChatMessage.Status ~= Enum.TextChatMessageStatus.Floodchecked and TextChatMessage.Status ~= Enum.TextChatMessageStatus.MessageTooLong then return end
		local Text = if TextChatMessage.TextSource then tostring(TextChatMessage.TextSource.UserId) elseif FFlagExpChatFixLocalUserVerifiedBadgeModule and p10 and Players.LocalPlayer then tostring(Players.LocalPlayer.UserId) else nil
		
		if not (if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)) then return end
		local SignalResult = Signal7(false)
		local NoText: boolean = Text == nil or (if SignalResult or FFlagExpChatPresetChatEnabled and (TextChatMessage.PresetId or "") ~= "" then TextChatMessage.Status == Enum.TextChatMessageStatus.Success or TextChatMessage.Status == Enum.TextChatMessageStatus.Sending else false)
		local HasResult = if Text and Signal6(false) then Set.has(Signal6(false), Text) else false
		local NoHasResult: boolean = NoText and not HasResult
		local Flag2 = false
		local IsBubbleChatEnabled = nil
		
		if FFlagExpChatUseChatConfigStore then
			IsBubbleChatEnabled = GetChatConfigurationStoreModule(false).getIsBubbleChatEnabled(false)
		else
			local Store = ExpChatSharedModule.context and ExpChatSharedModule.context.store
			IsBubbleChatEnabled = if Store then Store:getState().Messages.isBubbleChatEnabled else Signal8(false)
		end
		if IsBubbleChatEnabled and NoHasResult and (not FFlagEnableInExpChatSummaryOnLuaModule or Text ~= nil) and (TextChatMessage.Status == Enum.TextChatMessageStatus.Success or TextChatMessage.Status == Enum.TextChatMessageStatus.Sending) then
			Flag2 = true
		end
		if FFlagExpChatDisableUniverseBubbleChat and GetFFlagTextChatEnableUniverseChatTabsFunction() and Enabled == true and (not FFlagExpChatGlobalTabDefaultModule or not IsGlobalBubbleChatEnabledModule()) then
			Flag2 = false
		end
		if TextChatMessage.Status ~= Enum.TextChatMessageStatus.Success and TextChatMessage.Status ~= Enum.TextChatMessageStatus.Sending then
			NoHasResult = false
			Flag2 = false
		end
		if IsHistorical then
			Flag2 = false
		end
		if not Enabled and p11 == nil and not ShouldRenderTextChannelInDefaultWindowFunction(TextChatMessage.TextChannel, GetTextChannelDisplayModeFunction()) then
			NoHasResult = false
		end
		local Data = {
			shouldOverrideBubbleChatSettings = false,
			userId = Text,
			prefixText = formatPrefixForUniverseChatTabs(if GetFFlagExpChatProtectedChatInternalAPIsFunction() then TextChatMessage.PrefixTextInternal else TextChatMessage.PrefixText, p11, TextChatMessage),
			text = TextAndTranslationModule,
			translation = TextAndTranslationModule2,
			useTranslation = getChatTranslationEnabled() and TextAndTranslationModule2 ~= nil,
			messageId = TextChatMessage.MessageId,
			status = TextChatMessage.Status,
			timestamp = TextChatMessage.Timestamp,
			isVisibleInBubbleChat = Flag2,
			isVisibleInChatWindow = NoHasResult,
			textChannel = TextChatMessage.TextChannel,
			bubbleChatMessageProperties = TextChatMessage.BubbleChatMessageProperties,
			chatWindowMessageProperties = TextChatMessage.ChatWindowMessageProperties,
			textChatMessageInstance = if GetFFlagExpChatTelemetryEventTriggerModule() then TextChatMessage else nil,
			partOrModel = TextChatMessage.TextSource and TextChatMessage.TextSource.Parent or nil,
			wasRewritten = if FFlagEnableInExpChatRewriteModule then TextChatMessage.WasRewritten else nil,
			originalText = if FFlagEnableInExpChatRewriteModule then TextChatMessage.OriginalText else nil,
			isHistorical = IsHistorical,
			channelNameOverride = if GetFFlagTextChatEnableUniverseChatTabsFunction() and p11 then p11 else nil,
			chatActionType = if FFlagEnableInExpChatSummaryOnLuaModule then TextChatMessage.ChatActionType else nil,
			isUniverseChat = Enabled,
			presetId = if FFlagExpChatPresetChatEnabled then TextChatMessage.PresetId else nil,
			presetChatVersion = if FFlagExpChatPresetChatEnabled then TextChatMessage.PresetChatVersion else nil
		}
		local Proxy2 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
		local HasProxyEntry: boolean = Proxy2 and Proxy2[Data.messageId] ~= nil
		
		if IsHistorical and HasProxyEntry then return end
		if FFlagExpChatMessageHistoryExperiment and IsHistorical then
			ExpChatMessageHistoryExperimentation.logExposure(Signal7(false))
		end
		if Data.isVisibleInChatWindow or Data.isVisibleInBubbleChat or HasProxyEntry then
			local function v216()
				-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval), IsBorderlessBubbleChatEnabledModule (upval), Data (copy), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (upval), List (upval), resolveChannelNameForMapOrder (upval), Signal2_3 (upval), Dictionary (upval), Signal2 (upval), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (upval), Signal2_1 (upval), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (upval), keepHistoricalFlag (upval), Signal3 (upval), Config (upval), Signal10 (upval), HttpService (upval), Signal2_6 (upval), Signal2_7 (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (upval), Signal4 (upval), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (upval), T2 (upval), insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (upval), Flag1 (upval), Callback2 (upval), Flag (upval), Callback1 (upval)
				local v1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
				
				if IsBorderlessBubbleChatEnabledModule() then
					local v2 = v1 and v1[Data.messageId]
					Data.bubbleChatReceivedAtMillis = v2 and v2.bubbleChatReceivedAtMillis or GetServerTimeNowMillisModule()
				end
				if v1 and v1[Data.messageId] then
					if FFlagExpChatEvictFloodcheckedFromWindowOrderModule and (Data.status == Enum.TextChatMessageStatus.Floodchecked or Data.status == Enum.TextChatMessageStatus.MessageTooLong) then
						Signal2_2(function(p12)
							-- upvalues: List (upval), Data (upval)
							return List.filter(p12, function(MessageId): boolean
								-- upvalues: Data (upval)
								return MessageId ~= Data.messageId
							end)
						end)
						local v3 = resolveChannelNameForMapOrder(Data, Data.channelNameOverride)
						
						if v3 then
							Signal2_3(function(p12)
								-- upvalues: v3 (copy), List (upval), Data (upval), Dictionary (upval)
								local v4 = p12[v3]
								
								if v4 then
									return Dictionary.join(p12, {
										[v3] = List.filter(v4, function(MessageId): boolean
											-- upvalues: Data (upval)
											return MessageId ~= Data.messageId
										end)
									})
								else
									return p12
								end
							end)
						end
						local MessageId = Data.messageId
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy[MessageId] = nil
						else
							Signal2(function(p12)
								-- upvalues: Dictionary (upval), MessageId (copy)
								return Dictionary.removeKey(p12, MessageId)
							end)
						end
						if Data.userId then
							local UserId = Data.userId
							
							local function v157(p12)
								-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), Data (upval)
								if p12 then
									local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p12, function(MessageId): boolean
										-- upvalues: Data (upval)
										return MessageId ~= Data.messageId
									end) else List.filter(p12, function(p13): boolean
										-- upvalues: Data (upval)
										return p13.messageId ~= Data.messageId
									end)
									
									return if #FilterResult == 0 then nil else FilterResult
								else
									return nil
								end
							end
							
							if FFlagExpChatMessagesStoreUseProxyModule then
								Proxy1[UserId] = v157(Proxy1[UserId])
								
								return
							end
							Signal2_1(function(p12)
								-- upvalues: v157 (copy), UserId (copy), Dictionary (upval)
								local v4 = v157(p12[UserId])
								
								if v4 == nil then
									return Dictionary.removeKey(p12, UserId)
								else
									return Dictionary.join(p12, { [UserId] = v4 })
								end
							end)
						end
					else
						if FFlagExpChatRenderHistoricalMessagesModule then
							writeByMessageId(Data.messageId, keepHistoricalFlag(Data))
						else
							writeByMessageId(Data.messageId, Data)
						end
						if not FFlagExpChatMessagesStoreMemoryCleanupModule and Data.userId then
							local UserId1 = Data.userId
							
							local function v159(List1)
								-- upvalues: Data (upval), List (upval)
								if not List1 then
									return nil
								end
								local v4 = nil
								
								for i, Value in ipairs(List1) do
									if Value.messageId == Data.messageId then
										v4 = i
										break
									end
								end
								if v4 then
									return List.set(List1, v4, Data)
								else
									return List1
								end
							end
							
							if FFlagExpChatMessagesStoreUseProxyModule then
								Proxy1[UserId1] = v159(Proxy1[UserId1])
								
								return
							end
							Signal2_1(function(p12)
								-- upvalues: v159 (copy), UserId1 (copy), Dictionary (upval)
								local v5 = v159(p12[UserId1])
								
								if v5 == nil then
									return Dictionary.removeKey(p12, UserId1)
								else
									return Dictionary.join(p12, { [UserId1] = v5 })
								end
							end)
						end
					end
				else
					if FFlagExpChatRenderHistoricalMessagesModule then
						if shouldDropHistoricalAtLimit(Data) then return end
					end
					local UserId2 = Data.userId
					local PartOrModel = Data.partOrModel
					
					if not UserId2 and PartOrModel then
						UserId2 = Signal10(false)[PartOrModel]
						
						if not UserId2 then
							UserId2 = HttpService:GenerateGUID(false)
							Signal2_6(function(p12)
								-- upvalues: Dictionary (upval), UserId2 (ref), PartOrModel (copy)
								return Dictionary.join(p12, { [UserId2] = PartOrModel })
							end)
							Signal2_7(function(p12)
								-- upvalues: Dictionary (upval), PartOrModel (copy), UserId2 (ref)
								return Dictionary.join(p12, { [PartOrModel] = UserId2 })
							end)
						end
					end
					local JoinResult = if UserId2 == Data.userId then Data else Dictionary.join(Data, { userId = UserId2 })
					local ChannelNameOverride = nil
					
					if GetFFlagTextChatEnableUniverseChatTabsFunction() and JoinResult.channelNameOverride then
						ChannelNameOverride = JoinResult.channelNameOverride
					elseif JoinResult.textChannel then
						ChannelNameOverride = if JoinResult.textChannel.Name == "RBXSystem" or GetFFlagTextChatEnableUniverseChatTabsFunction() and not Signal11(false) then "RBXGeneral" else JoinResult.textChannel.Name
					end
					if JoinResult.isVisibleInChatWindow then
						local v4 = Signal3(false)
						local T = if ChannelNameOverride then Signal4(false)[ChannelNameOverride] or {} else {}
						
						if Config.messageLimit <= #v4 then
							local MessageId1 = v4[1]
							local v5 = v1 and v1[MessageId1]
							
							if v5 then
								if not FFlagExpChatMessagesStoreKeepInByMessageIdModule then
									if FFlagExpChatMessagesStoreUseProxyModule then
										Proxy[MessageId1] = nil
									else
										Signal2(function(p12)
											-- upvalues: Dictionary (upval), MessageId1 (copy)
											return Dictionary.removeKey(p12, MessageId1)
										end)
									end
								end
								if v5.userId then
									local UserId3 = v5.userId
									
									local function v169(p12)
										-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), MessageId1 (copy), Signal9 (upval), v5 (copy), Signal2_7 (upval), Dictionary (upval), Signal2_6 (upval)
										if not p12 then
											return nil
										end
										local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p12, function(p13): boolean
											-- upvalues: MessageId1 (upval)
											return p13 ~= MessageId1
										end) else List.filter(p12, function(p13): boolean
											-- upvalues: MessageId1 (upval)
											return p13.messageId ~= MessageId1
										end)
										
										if #FilterResult ~= 0 then
											return FilterResult
										end
										local v6 = Signal9(false)
										
										if v6[v5.userId] then
											local v7 = v6[v5.userId]
											Signal2_7(function(p13)
												-- upvalues: Dictionary (upval), v7 (copy)
												return Dictionary.removeKey(p13, v7)
											end)
											Signal2_6(function(p13)
												-- upvalues: Dictionary (upval), v5 (upval)
												return Dictionary.removeKey(p13, v5.userId)
											end)
										end
										return nil
									end
									
									
									updateMessagesBySenderId(UserId3, v169)
								end
								Signal2_2(function(p12)
									-- upvalues: List (upval)
									return List.removeIndex(p12, 1)
								end)
								
								if FFlagExpChatMessagesStoreMemoryCleanupModule then
									T2[MessageId1] = nil
								end
							end
						end
						if ChannelNameOverride and Config.messageLimit <= #T then
							local Entry = T[1]
							
							if Entry then
								Signal2_3(function(p12)
									-- upvalues: ChannelNameOverride (ref), List (upval), Dictionary (upval)
									local RemoveIndexResult = List.removeIndex(p12[ChannelNameOverride] or {}, 1)
									
									return Dictionary.join(p12, { [ChannelNameOverride] = RemoveIndexResult })
								end)
								
								if v1 and v1[Entry] then
									if FFlagExpChatMessagesStoreUseProxyModule then
										Proxy[Entry] = nil
									else
										Signal2(function(p12)
											-- upvalues: Dictionary (upval), Entry (copy)
											return Dictionary.removeKey(p12, Entry)
										end)
									end
								end
								if FFlagExpChatMessagesStoreMemoryCleanupModule then
									T2[Entry] = nil
								end
							end
						end
					end
					writeByMessageId(JoinResult.messageId, JoinResult)
					
					if JoinResult.userId then
						local UserId = JoinResult.userId
						
						local function v152(p12)
							-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), JoinResult (copy), List (upval)
							local p13 = p12 or {}
							local Flag = false
							repeat
								if FFlagExpChatMessagesStoreMemoryCleanupModule then
									for _, Value in ipairs(p13) do
										if Value == JoinResult.messageId then
											Flag = true
											break
										end
									end
									break
								end
								for _, Value1 in ipairs(p13) do
									if Value1.messageId == JoinResult.messageId then
										Flag = true
									end
								end
								break
							until true
							if Flag then
								return p13
							else
								return List.append(p13, if FFlagExpChatMessagesStoreMemoryCleanupModule then JoinResult.messageId else JoinResult)
							end
						end
						
						
						updateMessagesBySenderId(UserId, v152)
					end
					local v6 = false
					
					if JoinResult.isVisibleInChatWindow then
						Signal2_2(function(p12)
							-- upvalues: insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
							local v7 = insertWindowMessageIdInOrder(p12, JoinResult.messageId, JoinResult.isHistorical)
							v6 = v6 or v7[#v7] ~= JoinResult.messageId
							
							if FFlagExpChatMessageHistoryExperiment then
								local v8 = capHistoricalPrefix(v7, JoinResult)
								v6 = v6 or #v8 < #v7
								
								return v8
							else
								return v7
							end
						end)
						
						if ChannelNameOverride then
							Signal2_3(function(p12)
								-- upvalues: ChannelNameOverride (ref), insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), Dictionary (upval)
								local v7 = insertWindowMessageIdInOrder(p12[ChannelNameOverride] or {}, JoinResult.messageId, JoinResult.isHistorical)
								v6 = v6 or v7[#v7] ~= JoinResult.messageId
								
								if FFlagExpChatMessageHistoryExperiment then
									v7 = capHistoricalPrefix(v7, JoinResult)
								end
								return Dictionary.join(p12, { [ChannelNameOverride] = v7 })
							end)
						end
						if FFlagExpChatEnableV2ChatWindowModule then
							local ChannelNameOverride1 = Signal14(false)
							
							if ChannelNameOverride1 == nil or ChannelNameOverride == ChannelNameOverride1 then
								local MessageId2 = JoinResult.messageId
								syncPoolForInsert(MessageId2, v6)
							end
						end
					end
				end
			end
			
			
			maybeBatch(v216)
		end
		if ExpChatPresetChatEmojiEffectExperimentation.isExperimentEnabled then
			LogPresetChatEmojiEffectExposureModule(Data)
		end
	end
	
	local function handleIncomingBubbleChatMessage(p12)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), IsBorderlessBubbleChatEnabledModule (upval), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (copy), List (upval), resolveChannelNameForMapOrder (copy), Signal2_3 (copy), Dictionary (upval), Signal2 (copy), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (copy), Signal2_1 (copy), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (copy), keepHistoricalFlag (copy), Signal3 (copy), Config (copy), Signal10 (copy), HttpService (upval), Signal2_6 (copy), Signal2_7 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (copy), Signal4 (copy), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (copy), T2 (copy), insertWindowMessageIdInOrder (copy), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (copy), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (copy), Flag1 (ref), Callback2 (ref), Flag (ref), Callback1 (ref), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval), ExpChatPresetChatEmojiEffectExperimentation (upval), LogPresetChatEmojiEffectExposureModule (upval), maybeBatch (copy)
		local Data = {
			prefixText = "",
			textChannel = nil,
			shouldOverrideBubbleChatSettings = true,
			isVisibleInBubbleChat = true,
			isVisibleInChatWindow = false,
			chatWindowMessageProperties = nil,
			userId = p12.bubbleChatMessageUserId,
			text = p12.message,
			translation = p12.translation,
			useTranslation = getChatTranslationEnabled(),
			messageId = p12.bubbleChatMessageId,
			status = Enum.TextChatMessageStatus.Success,
			timestamp = p12.timestamp,
			partOrModel = p12.partOrModel,
			bubbleChatMessageProperties = p12.bubbleChatMessageProperties
		}
		
		local function v218()
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval), IsBorderlessBubbleChatEnabledModule (upval), Data (copy), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (upval), List (upval), resolveChannelNameForMapOrder (upval), Signal2_3 (upval), Dictionary (upval), Signal2 (upval), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (upval), Signal2_1 (upval), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (upval), keepHistoricalFlag (upval), Signal3 (upval), Config (upval), Signal10 (upval), HttpService (upval), Signal2_6 (upval), Signal2_7 (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (upval), Signal4 (upval), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (upval), T2 (upval), insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (upval), Flag1 (upval), Callback2 (upval), Flag (upval), Callback1 (upval)
			local v1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
			
			if IsBorderlessBubbleChatEnabledModule() then
				local v2 = v1 and v1[Data.messageId]
				Data.bubbleChatReceivedAtMillis = v2 and v2.bubbleChatReceivedAtMillis or GetServerTimeNowMillisModule()
			end
			if v1 and v1[Data.messageId] then
				if FFlagExpChatEvictFloodcheckedFromWindowOrderModule and (Data.status == Enum.TextChatMessageStatus.Floodchecked or Data.status == Enum.TextChatMessageStatus.MessageTooLong) then
					Signal2_2(function(p13)
						-- upvalues: List (upval), Data (upval)
						return List.filter(p13, function(MessageId): boolean
							-- upvalues: Data (upval)
							return MessageId ~= Data.messageId
						end)
					end)
					local v3 = resolveChannelNameForMapOrder(Data, Data.channelNameOverride)
					
					if v3 then
						Signal2_3(function(p13)
							-- upvalues: v3 (copy), List (upval), Data (upval), Dictionary (upval)
							local v4 = p13[v3]
							
							if v4 then
								return Dictionary.join(p13, {
									[v3] = List.filter(v4, function(MessageId): boolean
										-- upvalues: Data (upval)
										return MessageId ~= Data.messageId
									end)
								})
							else
								return p13
							end
						end)
					end
					local MessageId = Data.messageId
					
					if FFlagExpChatMessagesStoreUseProxyModule then
						Proxy[MessageId] = nil
					else
						Signal2(function(p13)
							-- upvalues: Dictionary (upval), MessageId (copy)
							return Dictionary.removeKey(p13, MessageId)
						end)
					end
					if Data.userId then
						local UserId = Data.userId
						
						local function v157(p13)
							-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), Data (upval)
							if p13 then
								local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p13, function(MessageId): boolean
									-- upvalues: Data (upval)
									return MessageId ~= Data.messageId
								end) else List.filter(p13, function(p14): boolean
									-- upvalues: Data (upval)
									return p14.messageId ~= Data.messageId
								end)
								
								return if #FilterResult == 0 then nil else FilterResult
							else
								return nil
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId] = v157(Proxy1[UserId])
							
							return
						end
						Signal2_1(function(p13)
							-- upvalues: v157 (copy), UserId (copy), Dictionary (upval)
							local v4 = v157(p13[UserId])
							
							if v4 == nil then
								return Dictionary.removeKey(p13, UserId)
							else
								return Dictionary.join(p13, { [UserId] = v4 })
							end
						end)
					end
				else
					if FFlagExpChatRenderHistoricalMessagesModule then
						writeByMessageId(Data.messageId, keepHistoricalFlag(Data))
					else
						writeByMessageId(Data.messageId, Data)
					end
					if not FFlagExpChatMessagesStoreMemoryCleanupModule and Data.userId then
						local UserId1 = Data.userId
						
						local function v159(List1)
							-- upvalues: Data (upval), List (upval)
							if not List1 then
								return nil
							end
							local v4 = nil
							
							for i, Value in ipairs(List1) do
								if Value.messageId == Data.messageId then
									v4 = i
									break
								end
							end
							if v4 then
								return List.set(List1, v4, Data)
							else
								return List1
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId1] = v159(Proxy1[UserId1])
							
							return
						end
						Signal2_1(function(p13)
							-- upvalues: v159 (copy), UserId1 (copy), Dictionary (upval)
							local v5 = v159(p13[UserId1])
							
							if v5 == nil then
								return Dictionary.removeKey(p13, UserId1)
							else
								return Dictionary.join(p13, { [UserId1] = v5 })
							end
						end)
					end
				end
			else
				if FFlagExpChatRenderHistoricalMessagesModule then
					if shouldDropHistoricalAtLimit(Data) then return end
				end
				local UserId2 = Data.userId
				local PartOrModel = Data.partOrModel
				
				if not UserId2 and PartOrModel then
					UserId2 = Signal10(false)[PartOrModel]
					
					if not UserId2 then
						UserId2 = HttpService:GenerateGUID(false)
						Signal2_6(function(p13)
							-- upvalues: Dictionary (upval), UserId2 (ref), PartOrModel (copy)
							return Dictionary.join(p13, { [UserId2] = PartOrModel })
						end)
						Signal2_7(function(p13)
							-- upvalues: Dictionary (upval), PartOrModel (copy), UserId2 (ref)
							return Dictionary.join(p13, { [PartOrModel] = UserId2 })
						end)
					end
				end
				local JoinResult = if UserId2 == Data.userId then Data else Dictionary.join(Data, { userId = UserId2 })
				local ChannelNameOverride = nil
				
				if GetFFlagTextChatEnableUniverseChatTabsFunction() and JoinResult.channelNameOverride then
					ChannelNameOverride = JoinResult.channelNameOverride
				elseif JoinResult.textChannel then
					ChannelNameOverride = if JoinResult.textChannel.Name == "RBXSystem" or GetFFlagTextChatEnableUniverseChatTabsFunction() and not Signal11(false) then "RBXGeneral" else JoinResult.textChannel.Name
				end
				if JoinResult.isVisibleInChatWindow then
					local v4 = Signal3(false)
					local T = if ChannelNameOverride then Signal4(false)[ChannelNameOverride] or {} else {}
					
					if Config.messageLimit <= #v4 then
						local MessageId1 = v4[1]
						local v5 = v1 and v1[MessageId1]
						
						if v5 then
							if not FFlagExpChatMessagesStoreKeepInByMessageIdModule then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[MessageId1] = nil
								else
									Signal2(function(p13)
										-- upvalues: Dictionary (upval), MessageId1 (copy)
										return Dictionary.removeKey(p13, MessageId1)
									end)
								end
							end
							if v5.userId then
								local UserId3 = v5.userId
								
								local function v169(p13)
									-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), MessageId1 (copy), Signal9 (upval), v5 (copy), Signal2_7 (upval), Dictionary (upval), Signal2_6 (upval)
									if not p13 then
										return nil
									end
									local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p13, function(p14): boolean
										-- upvalues: MessageId1 (upval)
										return p14 ~= MessageId1
									end) else List.filter(p13, function(p14): boolean
										-- upvalues: MessageId1 (upval)
										return p14.messageId ~= MessageId1
									end)
									
									if #FilterResult ~= 0 then
										return FilterResult
									end
									local v6 = Signal9(false)
									
									if v6[v5.userId] then
										local v7 = v6[v5.userId]
										Signal2_7(function(p14)
											-- upvalues: Dictionary (upval), v7 (copy)
											return Dictionary.removeKey(p14, v7)
										end)
										Signal2_6(function(p14)
											-- upvalues: Dictionary (upval), v5 (upval)
											return Dictionary.removeKey(p14, v5.userId)
										end)
									end
									return nil
								end
								
								
								updateMessagesBySenderId(UserId3, v169)
							end
							Signal2_2(function(p13)
								-- upvalues: List (upval)
								return List.removeIndex(p13, 1)
							end)
							
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[MessageId1] = nil
							end
						end
					end
					if ChannelNameOverride and Config.messageLimit <= #T then
						local Entry = T[1]
						
						if Entry then
							Signal2_3(function(p13)
								-- upvalues: ChannelNameOverride (ref), List (upval), Dictionary (upval)
								local RemoveIndexResult = List.removeIndex(p13[ChannelNameOverride] or {}, 1)
								
								return Dictionary.join(p13, { [ChannelNameOverride] = RemoveIndexResult })
							end)
							
							if v1 and v1[Entry] then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[Entry] = nil
								else
									Signal2(function(p13)
										-- upvalues: Dictionary (upval), Entry (copy)
										return Dictionary.removeKey(p13, Entry)
									end)
								end
							end
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[Entry] = nil
							end
						end
					end
				end
				writeByMessageId(JoinResult.messageId, JoinResult)
				
				if JoinResult.userId then
					local UserId = JoinResult.userId
					
					local function v152(p13)
						-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), JoinResult (copy), List (upval)
						local p14 = p13 or {}
						local Flag = false
						repeat
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								for _, Value in ipairs(p14) do
									if Value == JoinResult.messageId then
										Flag = true
										break
									end
								end
								break
							end
							for _, Value1 in ipairs(p14) do
								if Value1.messageId == JoinResult.messageId then
									Flag = true
								end
							end
							break
						until true
						if Flag then
							return p14
						else
							return List.append(p14, if FFlagExpChatMessagesStoreMemoryCleanupModule then JoinResult.messageId else JoinResult)
						end
					end
					
					
					updateMessagesBySenderId(UserId, v152)
				end
				local v6 = false
				
				if JoinResult.isVisibleInChatWindow then
					Signal2_2(function(p13)
						-- upvalues: insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
						local v7 = insertWindowMessageIdInOrder(p13, JoinResult.messageId, JoinResult.isHistorical)
						v6 = v6 or v7[#v7] ~= JoinResult.messageId
						
						if FFlagExpChatMessageHistoryExperiment then
							local v8 = capHistoricalPrefix(v7, JoinResult)
							v6 = v6 or #v8 < #v7
							
							return v8
						else
							return v7
						end
					end)
					
					if ChannelNameOverride then
						Signal2_3(function(p13)
							-- upvalues: ChannelNameOverride (ref), insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), Dictionary (upval)
							local v7 = insertWindowMessageIdInOrder(p13[ChannelNameOverride] or {}, JoinResult.messageId, JoinResult.isHistorical)
							v6 = v6 or v7[#v7] ~= JoinResult.messageId
							
							if FFlagExpChatMessageHistoryExperiment then
								v7 = capHistoricalPrefix(v7, JoinResult)
							end
							return Dictionary.join(p13, { [ChannelNameOverride] = v7 })
						end)
					end
					if FFlagExpChatEnableV2ChatWindowModule then
						local ChannelNameOverride1 = Signal14(false)
						
						if ChannelNameOverride1 == nil or ChannelNameOverride == ChannelNameOverride1 then
							local MessageId2 = JoinResult.messageId
							syncPoolForInsert(MessageId2, v6)
						end
					end
				end
			end
		end
		
		
		maybeBatch(v218)
		if ExpChatPresetChatEmojiEffectExperimentation.isExperimentEnabled then
			LogPresetChatEmojiEffectExposureModule(Data)
		end
	end
	
	local function handleHiddenMessageReceived(TextChatMessage)
		-- upvalues: GetFFlagExpChatProtectedChatInternalAPIsFunction (upval), FIntExpChatRandomCharChangeLowerBoundModule (upval), FIntExpChatRandomCharChangeUpperBoundModule (upval), ConfigModule (upval), GetFFlagExpChatTelemetryEventTriggerModule (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), IsBorderlessBubbleChatEnabledModule (upval), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (copy), List (upval), resolveChannelNameForMapOrder (copy), Signal2_3 (copy), Dictionary (upval), Signal2 (copy), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (copy), Signal2_1 (copy), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (copy), keepHistoricalFlag (copy), Signal3 (copy), Config (copy), Signal10 (copy), HttpService (upval), Signal2_6 (copy), Signal2_7 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (copy), Signal4 (copy), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (copy), T2 (copy), insertWindowMessageIdInOrder (copy), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (copy), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (copy), Flag1 (ref), Callback2 (ref), Flag (ref), Callback1 (ref), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval)
		local Length = string.len(if GetFFlagExpChatProtectedChatInternalAPIsFunction() then TextChatMessage.TextInternal else TextChatMessage.Text)
		local Data = {
			userId = nil,
			isVisibleInBubbleChat = false,
			isVisibleInChatWindow = true,
			isHiddenMessage = true,
			prefixText = ConfigModule.LOCK_EMOJI .. " :",
			text = string.rep(ConfigModule.DOT_TEXT, Length + math.random(math.max(FIntExpChatRandomCharChangeLowerBoundModule, -(Length - 1)), FIntExpChatRandomCharChangeUpperBoundModule)),
			textChannel = TextChatMessage.TextChannel,
			messageId = TextChatMessage.MessageId,
			status = TextChatMessage.Status,
			timestamp = TextChatMessage.Timestamp,
			textChatMessageInstance = if GetFFlagExpChatTelemetryEventTriggerModule() then TextChatMessage else nil
		}
		
		local function v221()
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval), IsBorderlessBubbleChatEnabledModule (upval), Data (copy), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (upval), List (upval), resolveChannelNameForMapOrder (upval), Signal2_3 (upval), Dictionary (upval), Signal2 (upval), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (upval), Signal2_1 (upval), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (upval), keepHistoricalFlag (upval), Signal3 (upval), Config (upval), Signal10 (upval), HttpService (upval), Signal2_6 (upval), Signal2_7 (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (upval), Signal4 (upval), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (upval), T2 (upval), insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (upval), Flag1 (upval), Callback2 (upval), Flag (upval), Callback1 (upval)
			local v1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
			
			if IsBorderlessBubbleChatEnabledModule() then
				local v2 = v1 and v1[Data.messageId]
				Data.bubbleChatReceivedAtMillis = v2 and v2.bubbleChatReceivedAtMillis or GetServerTimeNowMillisModule()
			end
			if v1 and v1[Data.messageId] then
				if FFlagExpChatEvictFloodcheckedFromWindowOrderModule and (Data.status == Enum.TextChatMessageStatus.Floodchecked or Data.status == Enum.TextChatMessageStatus.MessageTooLong) then
					Signal2_2(function(p13)
						-- upvalues: List (upval), Data (upval)
						return List.filter(p13, function(MessageId): boolean
							-- upvalues: Data (upval)
							return MessageId ~= Data.messageId
						end)
					end)
					local v3 = resolveChannelNameForMapOrder(Data, Data.channelNameOverride)
					
					if v3 then
						Signal2_3(function(p13)
							-- upvalues: v3 (copy), List (upval), Data (upval), Dictionary (upval)
							local v4 = p13[v3]
							
							if v4 then
								return Dictionary.join(p13, {
									[v3] = List.filter(v4, function(MessageId): boolean
										-- upvalues: Data (upval)
										return MessageId ~= Data.messageId
									end)
								})
							else
								return p13
							end
						end)
					end
					local MessageId = Data.messageId
					
					if FFlagExpChatMessagesStoreUseProxyModule then
						Proxy[MessageId] = nil
					else
						Signal2(function(p13)
							-- upvalues: Dictionary (upval), MessageId (copy)
							return Dictionary.removeKey(p13, MessageId)
						end)
					end
					if Data.userId then
						local UserId = Data.userId
						
						local function v157(p13)
							-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), Data (upval)
							if p13 then
								local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p13, function(MessageId): boolean
									-- upvalues: Data (upval)
									return MessageId ~= Data.messageId
								end) else List.filter(p13, function(p14): boolean
									-- upvalues: Data (upval)
									return p14.messageId ~= Data.messageId
								end)
								
								return if #FilterResult == 0 then nil else FilterResult
							else
								return nil
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId] = v157(Proxy1[UserId])
							
							return
						end
						Signal2_1(function(p13)
							-- upvalues: v157 (copy), UserId (copy), Dictionary (upval)
							local v4 = v157(p13[UserId])
							
							if v4 == nil then
								return Dictionary.removeKey(p13, UserId)
							else
								return Dictionary.join(p13, { [UserId] = v4 })
							end
						end)
					end
				else
					if FFlagExpChatRenderHistoricalMessagesModule then
						writeByMessageId(Data.messageId, keepHistoricalFlag(Data))
					else
						writeByMessageId(Data.messageId, Data)
					end
					if not FFlagExpChatMessagesStoreMemoryCleanupModule and Data.userId then
						local UserId1 = Data.userId
						
						local function v159(List1)
							-- upvalues: Data (upval), List (upval)
							if not List1 then
								return nil
							end
							local v4 = nil
							
							for i, Value in ipairs(List1) do
								if Value.messageId == Data.messageId then
									v4 = i
									break
								end
							end
							if v4 then
								return List.set(List1, v4, Data)
							else
								return List1
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId1] = v159(Proxy1[UserId1])
							
							return
						end
						Signal2_1(function(p13)
							-- upvalues: v159 (copy), UserId1 (copy), Dictionary (upval)
							local v5 = v159(p13[UserId1])
							
							if v5 == nil then
								return Dictionary.removeKey(p13, UserId1)
							else
								return Dictionary.join(p13, { [UserId1] = v5 })
							end
						end)
					end
				end
			else
				if FFlagExpChatRenderHistoricalMessagesModule then
					if shouldDropHistoricalAtLimit(Data) then return end
				end
				local UserId2 = Data.userId
				local PartOrModel = Data.partOrModel
				
				if not UserId2 and PartOrModel then
					UserId2 = Signal10(false)[PartOrModel]
					
					if not UserId2 then
						UserId2 = HttpService:GenerateGUID(false)
						Signal2_6(function(p13)
							-- upvalues: Dictionary (upval), UserId2 (ref), PartOrModel (copy)
							return Dictionary.join(p13, { [UserId2] = PartOrModel })
						end)
						Signal2_7(function(p13)
							-- upvalues: Dictionary (upval), PartOrModel (copy), UserId2 (ref)
							return Dictionary.join(p13, { [PartOrModel] = UserId2 })
						end)
					end
				end
				local JoinResult = if UserId2 == Data.userId then Data else Dictionary.join(Data, { userId = UserId2 })
				local ChannelNameOverride = nil
				
				if GetFFlagTextChatEnableUniverseChatTabsFunction() and JoinResult.channelNameOverride then
					ChannelNameOverride = JoinResult.channelNameOverride
				elseif JoinResult.textChannel then
					ChannelNameOverride = if JoinResult.textChannel.Name == "RBXSystem" or GetFFlagTextChatEnableUniverseChatTabsFunction() and not Signal11(false) then "RBXGeneral" else JoinResult.textChannel.Name
				end
				if JoinResult.isVisibleInChatWindow then
					local v4 = Signal3(false)
					local T = if ChannelNameOverride then Signal4(false)[ChannelNameOverride] or {} else {}
					
					if Config.messageLimit <= #v4 then
						local MessageId1 = v4[1]
						local v5 = v1 and v1[MessageId1]
						
						if v5 then
							if not FFlagExpChatMessagesStoreKeepInByMessageIdModule then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[MessageId1] = nil
								else
									Signal2(function(p13)
										-- upvalues: Dictionary (upval), MessageId1 (copy)
										return Dictionary.removeKey(p13, MessageId1)
									end)
								end
							end
							if v5.userId then
								local UserId3 = v5.userId
								
								local function v169(p13)
									-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), MessageId1 (copy), Signal9 (upval), v5 (copy), Signal2_7 (upval), Dictionary (upval), Signal2_6 (upval)
									if not p13 then
										return nil
									end
									local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p13, function(p14): boolean
										-- upvalues: MessageId1 (upval)
										return p14 ~= MessageId1
									end) else List.filter(p13, function(p14): boolean
										-- upvalues: MessageId1 (upval)
										return p14.messageId ~= MessageId1
									end)
									
									if #FilterResult ~= 0 then
										return FilterResult
									end
									local v6 = Signal9(false)
									
									if v6[v5.userId] then
										local v7 = v6[v5.userId]
										Signal2_7(function(p14)
											-- upvalues: Dictionary (upval), v7 (copy)
											return Dictionary.removeKey(p14, v7)
										end)
										Signal2_6(function(p14)
											-- upvalues: Dictionary (upval), v5 (upval)
											return Dictionary.removeKey(p14, v5.userId)
										end)
									end
									return nil
								end
								
								
								updateMessagesBySenderId(UserId3, v169)
							end
							Signal2_2(function(p13)
								-- upvalues: List (upval)
								return List.removeIndex(p13, 1)
							end)
							
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[MessageId1] = nil
							end
						end
					end
					if ChannelNameOverride and Config.messageLimit <= #T then
						local Entry = T[1]
						
						if Entry then
							Signal2_3(function(p13)
								-- upvalues: ChannelNameOverride (ref), List (upval), Dictionary (upval)
								local RemoveIndexResult = List.removeIndex(p13[ChannelNameOverride] or {}, 1)
								
								return Dictionary.join(p13, { [ChannelNameOverride] = RemoveIndexResult })
							end)
							
							if v1 and v1[Entry] then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[Entry] = nil
								else
									Signal2(function(p13)
										-- upvalues: Dictionary (upval), Entry (copy)
										return Dictionary.removeKey(p13, Entry)
									end)
								end
							end
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[Entry] = nil
							end
						end
					end
				end
				writeByMessageId(JoinResult.messageId, JoinResult)
				
				if JoinResult.userId then
					local UserId = JoinResult.userId
					
					local function v152(p13)
						-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), JoinResult (copy), List (upval)
						local p14 = p13 or {}
						local Flag = false
						repeat
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								for _, Value in ipairs(p14) do
									if Value == JoinResult.messageId then
										Flag = true
										break
									end
								end
								break
							end
							for _, Value1 in ipairs(p14) do
								if Value1.messageId == JoinResult.messageId then
									Flag = true
								end
							end
							break
						until true
						if Flag then
							return p14
						else
							return List.append(p14, if FFlagExpChatMessagesStoreMemoryCleanupModule then JoinResult.messageId else JoinResult)
						end
					end
					
					
					updateMessagesBySenderId(UserId, v152)
				end
				local v6 = false
				
				if JoinResult.isVisibleInChatWindow then
					Signal2_2(function(p13)
						-- upvalues: insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
						local v7 = insertWindowMessageIdInOrder(p13, JoinResult.messageId, JoinResult.isHistorical)
						v6 = v6 or v7[#v7] ~= JoinResult.messageId
						
						if FFlagExpChatMessageHistoryExperiment then
							local v8 = capHistoricalPrefix(v7, JoinResult)
							v6 = v6 or #v8 < #v7
							
							return v8
						else
							return v7
						end
					end)
					
					if ChannelNameOverride then
						Signal2_3(function(p13)
							-- upvalues: ChannelNameOverride (ref), insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), Dictionary (upval)
							local v7 = insertWindowMessageIdInOrder(p13[ChannelNameOverride] or {}, JoinResult.messageId, JoinResult.isHistorical)
							v6 = v6 or v7[#v7] ~= JoinResult.messageId
							
							if FFlagExpChatMessageHistoryExperiment then
								v7 = capHistoricalPrefix(v7, JoinResult)
							end
							return Dictionary.join(p13, { [ChannelNameOverride] = v7 })
						end)
					end
					if FFlagExpChatEnableV2ChatWindowModule then
						local ChannelNameOverride1 = Signal14(false)
						
						if ChannelNameOverride1 == nil or ChannelNameOverride == ChannelNameOverride1 then
							local MessageId2 = JoinResult.messageId
							syncPoolForInsert(MessageId2, v6)
						end
					end
				end
			end
		end
		
		if FFlagExpChatMessagesStoreBatchModule then
			SignalsExperimentalModule.batch(v221)
		else
			v221()
		end
	end
	
	local function rebuildMessageWithTranslation(p13, UseTranslation)
		-- upvalues: IsBorderlessBubbleChatEnabledModule (upval), GetFFlagExpChatTelemetryEventTriggerModule (upval), FFlagEnableInExpChatRewriteModule (upval), FFlagEnableInExpChatSummaryOnLuaModule (upval), FFlagExpChatPresetChatEnabled (upval), FFlagExpChatRenderHistoricalMessagesModule (upval)
		return {
			prefixText = p13.prefixText,
			text = p13.text,
			translation = p13.translation,
			useTranslation = UseTranslation,
			messageId = p13.messageId,
			status = p13.status,
			timestamp = p13.timestamp,
			bubbleChatReceivedAtMillis = if IsBorderlessBubbleChatEnabledModule() then p13.bubbleChatReceivedAtMillis else nil,
			isVisibleInBubbleChat = p13.isVisibleInBubbleChat,
			isVisibleInChatWindow = p13.isVisibleInChatWindow,
			partOrModel = p13.partOrModel,
			shouldOverrideBubbleChatSettings = p13.shouldOverrideBubbleChatSettings,
			bubbleChatMessageProperties = p13.bubbleChatMessageProperties,
			chatWindowMessageProperties = p13.chatWindowMessageProperties,
			textChatMessageInstance = if GetFFlagExpChatTelemetryEventTriggerModule() then p13.textChatMessageInstance else nil,
			userId = p13.userId,
			textChannel = p13.textChannel,
			wasRewritten = if FFlagEnableInExpChatRewriteModule then p13.wasRewritten else nil,
			originalText = if FFlagEnableInExpChatRewriteModule then p13.originalText else nil,
			chatActionType = if FFlagEnableInExpChatSummaryOnLuaModule then p13.chatActionType else nil,
			presetId = if FFlagExpChatPresetChatEnabled then p13.presetId else nil,
			presetChatVersion = if FFlagExpChatPresetChatEnabled then p13.presetChatVersion else nil,
			isHistorical = if FFlagExpChatRenderHistoricalMessagesModule then p13.isHistorical else nil
		}
	end
	
	local function handleLegacyBubbleCreated(p13)
		-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), IsBorderlessBubbleChatEnabledModule (upval), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (copy), List (upval), resolveChannelNameForMapOrder (copy), Signal2_3 (copy), Dictionary (upval), Signal2 (copy), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (copy), Signal2_1 (copy), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (copy), keepHistoricalFlag (copy), Signal3 (copy), Config (copy), Signal10 (copy), HttpService (upval), Signal2_6 (copy), Signal2_7 (copy), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (copy), Signal4 (copy), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (copy), T2 (copy), insertWindowMessageIdInOrder (copy), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (copy), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (copy), Flag1 (ref), Callback2 (ref), Flag (ref), Callback1 (ref), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval)
		local Timestamp = p13.timestamp
		local Data = {
			prefixText = "",
			shouldOverrideBubbleChatSettings = true,
			isVisibleInBubbleChat = true,
			isVisibleInChatWindow = false,
			translation = nil,
			useTranslation = false,
			textChannel = nil,
			bubbleChatMessageProperties = nil,
			chatWindowMessageProperties = nil,
			userId = p13.userId,
			text = p13.text,
			messageId = p13.id,
			status = Enum.TextChatMessageStatus.Success,
			timestamp = if Timestamp then DateTime.fromUnixTimestampMillis(Timestamp) else DateTime.now(),
			partOrModel = p13.adornee
		}
		
		local function v237()
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval), IsBorderlessBubbleChatEnabledModule (upval), Data (copy), GetServerTimeNowMillisModule (upval), FFlagExpChatEvictFloodcheckedFromWindowOrderModule (upval), Signal2_2 (upval), List (upval), resolveChannelNameForMapOrder (upval), Signal2_3 (upval), Dictionary (upval), Signal2 (upval), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), Proxy1 (upval), Signal2_1 (upval), FFlagExpChatRenderHistoricalMessagesModule (upval), writeByMessageId (upval), keepHistoricalFlag (upval), Signal3 (upval), Config (upval), Signal10 (upval), HttpService (upval), Signal2_6 (upval), Signal2_7 (upval), GetFFlagTextChatEnableUniverseChatTabsFunction (upval), Signal11 (upval), Signal4 (upval), FFlagExpChatMessagesStoreKeepInByMessageIdModule (upval), Signal9 (upval), T2 (upval), insertWindowMessageIdInOrder (upval), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), FFlagExpChatEnableV2ChatWindowModule (upval), Signal14 (upval), Flag1 (upval), Callback2 (upval), Flag (upval), Callback1 (upval)
			local v1 = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false)
			
			if IsBorderlessBubbleChatEnabledModule() then
				local v2 = v1 and v1[Data.messageId]
				Data.bubbleChatReceivedAtMillis = v2 and v2.bubbleChatReceivedAtMillis or GetServerTimeNowMillisModule()
			end
			if v1 and v1[Data.messageId] then
				if FFlagExpChatEvictFloodcheckedFromWindowOrderModule and (Data.status == Enum.TextChatMessageStatus.Floodchecked or Data.status == Enum.TextChatMessageStatus.MessageTooLong) then
					Signal2_2(function(p14)
						-- upvalues: List (upval), Data (upval)
						return List.filter(p14, function(MessageId): boolean
							-- upvalues: Data (upval)
							return MessageId ~= Data.messageId
						end)
					end)
					local v3 = resolveChannelNameForMapOrder(Data, Data.channelNameOverride)
					
					if v3 then
						Signal2_3(function(p14)
							-- upvalues: v3 (copy), List (upval), Data (upval), Dictionary (upval)
							local v4 = p14[v3]
							
							if v4 then
								return Dictionary.join(p14, {
									[v3] = List.filter(v4, function(MessageId): boolean
										-- upvalues: Data (upval)
										return MessageId ~= Data.messageId
									end)
								})
							else
								return p14
							end
						end)
					end
					local MessageId = Data.messageId
					
					if FFlagExpChatMessagesStoreUseProxyModule then
						Proxy[MessageId] = nil
					else
						Signal2(function(p14)
							-- upvalues: Dictionary (upval), MessageId (copy)
							return Dictionary.removeKey(p14, MessageId)
						end)
					end
					if Data.userId then
						local UserId = Data.userId
						
						local function v157(p14)
							-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), Data (upval)
							if p14 then
								local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p14, function(MessageId): boolean
									-- upvalues: Data (upval)
									return MessageId ~= Data.messageId
								end) else List.filter(p14, function(p15): boolean
									-- upvalues: Data (upval)
									return p15.messageId ~= Data.messageId
								end)
								
								return if #FilterResult == 0 then nil else FilterResult
							else
								return nil
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId] = v157(Proxy1[UserId])
							
							return
						end
						Signal2_1(function(p14)
							-- upvalues: v157 (copy), UserId (copy), Dictionary (upval)
							local v4 = v157(p14[UserId])
							
							if v4 == nil then
								return Dictionary.removeKey(p14, UserId)
							else
								return Dictionary.join(p14, { [UserId] = v4 })
							end
						end)
					end
				else
					if FFlagExpChatRenderHistoricalMessagesModule then
						writeByMessageId(Data.messageId, keepHistoricalFlag(Data))
					else
						writeByMessageId(Data.messageId, Data)
					end
					if not FFlagExpChatMessagesStoreMemoryCleanupModule and Data.userId then
						local UserId1 = Data.userId
						
						local function v159(List1)
							-- upvalues: Data (upval), List (upval)
							if not List1 then
								return nil
							end
							local v4 = nil
							
							for i, Value in ipairs(List1) do
								if Value.messageId == Data.messageId then
									v4 = i
									break
								end
							end
							if v4 then
								return List.set(List1, v4, Data)
							else
								return List1
							end
						end
						
						if FFlagExpChatMessagesStoreUseProxyModule then
							Proxy1[UserId1] = v159(Proxy1[UserId1])
							
							return
						end
						Signal2_1(function(p14)
							-- upvalues: v159 (copy), UserId1 (copy), Dictionary (upval)
							local v5 = v159(p14[UserId1])
							
							if v5 == nil then
								return Dictionary.removeKey(p14, UserId1)
							else
								return Dictionary.join(p14, { [UserId1] = v5 })
							end
						end)
					end
				end
			else
				if FFlagExpChatRenderHistoricalMessagesModule then
					if shouldDropHistoricalAtLimit(Data) then return end
				end
				local UserId2 = Data.userId
				local PartOrModel = Data.partOrModel
				
				if not UserId2 and PartOrModel then
					UserId2 = Signal10(false)[PartOrModel]
					
					if not UserId2 then
						UserId2 = HttpService:GenerateGUID(false)
						Signal2_6(function(p14)
							-- upvalues: Dictionary (upval), UserId2 (ref), PartOrModel (copy)
							return Dictionary.join(p14, { [UserId2] = PartOrModel })
						end)
						Signal2_7(function(p14)
							-- upvalues: Dictionary (upval), PartOrModel (copy), UserId2 (ref)
							return Dictionary.join(p14, { [PartOrModel] = UserId2 })
						end)
					end
				end
				local JoinResult = if UserId2 == Data.userId then Data else Dictionary.join(Data, { userId = UserId2 })
				local ChannelNameOverride = nil
				
				if GetFFlagTextChatEnableUniverseChatTabsFunction() and JoinResult.channelNameOverride then
					ChannelNameOverride = JoinResult.channelNameOverride
				elseif JoinResult.textChannel then
					ChannelNameOverride = if JoinResult.textChannel.Name == "RBXSystem" or GetFFlagTextChatEnableUniverseChatTabsFunction() and not Signal11(false) then "RBXGeneral" else JoinResult.textChannel.Name
				end
				if JoinResult.isVisibleInChatWindow then
					local v4 = Signal3(false)
					local T = if ChannelNameOverride then Signal4(false)[ChannelNameOverride] or {} else {}
					
					if Config.messageLimit <= #v4 then
						local MessageId1 = v4[1]
						local v5 = v1 and v1[MessageId1]
						
						if v5 then
							if not FFlagExpChatMessagesStoreKeepInByMessageIdModule then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[MessageId1] = nil
								else
									Signal2(function(p14)
										-- upvalues: Dictionary (upval), MessageId1 (copy)
										return Dictionary.removeKey(p14, MessageId1)
									end)
								end
							end
							if v5.userId then
								local UserId3 = v5.userId
								
								local function v169(p14)
									-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), List (upval), MessageId1 (copy), Signal9 (upval), v5 (copy), Signal2_7 (upval), Dictionary (upval), Signal2_6 (upval)
									if not p14 then
										return nil
									end
									local FilterResult = if FFlagExpChatMessagesStoreMemoryCleanupModule then List.filter(p14, function(p15): boolean
										-- upvalues: MessageId1 (upval)
										return p15 ~= MessageId1
									end) else List.filter(p14, function(p15): boolean
										-- upvalues: MessageId1 (upval)
										return p15.messageId ~= MessageId1
									end)
									
									if #FilterResult ~= 0 then
										return FilterResult
									end
									local v6 = Signal9(false)
									
									if v6[v5.userId] then
										local v7 = v6[v5.userId]
										Signal2_7(function(p15)
											-- upvalues: Dictionary (upval), v7 (copy)
											return Dictionary.removeKey(p15, v7)
										end)
										Signal2_6(function(p15)
											-- upvalues: Dictionary (upval), v5 (upval)
											return Dictionary.removeKey(p15, v5.userId)
										end)
									end
									return nil
								end
								
								
								updateMessagesBySenderId(UserId3, v169)
							end
							Signal2_2(function(p14)
								-- upvalues: List (upval)
								return List.removeIndex(p14, 1)
							end)
							
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[MessageId1] = nil
							end
						end
					end
					if ChannelNameOverride and Config.messageLimit <= #T then
						local Entry = T[1]
						
						if Entry then
							Signal2_3(function(p14)
								-- upvalues: ChannelNameOverride (ref), List (upval), Dictionary (upval)
								local RemoveIndexResult = List.removeIndex(p14[ChannelNameOverride] or {}, 1)
								
								return Dictionary.join(p14, { [ChannelNameOverride] = RemoveIndexResult })
							end)
							
							if v1 and v1[Entry] then
								if FFlagExpChatMessagesStoreUseProxyModule then
									Proxy[Entry] = nil
								else
									Signal2(function(p14)
										-- upvalues: Dictionary (upval), Entry (copy)
										return Dictionary.removeKey(p14, Entry)
									end)
								end
							end
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								T2[Entry] = nil
							end
						end
					end
				end
				writeByMessageId(JoinResult.messageId, JoinResult)
				
				if JoinResult.userId then
					local UserId = JoinResult.userId
					
					local function v152(p14)
						-- upvalues: FFlagExpChatMessagesStoreMemoryCleanupModule (upval), JoinResult (copy), List (upval)
						local p15 = p14 or {}
						local Flag = false
						repeat
							if FFlagExpChatMessagesStoreMemoryCleanupModule then
								for _, Value in ipairs(p15) do
									if Value == JoinResult.messageId then
										Flag = true
										break
									end
								end
								break
							end
							for _, Value1 in ipairs(p15) do
								if Value1.messageId == JoinResult.messageId then
									Flag = true
								end
							end
							break
						until true
						if Flag then
							return p15
						else
							return List.append(p15, if FFlagExpChatMessagesStoreMemoryCleanupModule then JoinResult.messageId else JoinResult)
						end
					end
					
					
					updateMessagesBySenderId(UserId, v152)
				end
				local v6 = false
				
				if JoinResult.isVisibleInChatWindow then
					Signal2_2(function(p14)
						-- upvalues: insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval)
						local v7 = insertWindowMessageIdInOrder(p14, JoinResult.messageId, JoinResult.isHistorical)
						v6 = v6 or v7[#v7] ~= JoinResult.messageId
						
						if FFlagExpChatMessageHistoryExperiment then
							local v8 = capHistoricalPrefix(v7, JoinResult)
							v6 = v6 or #v8 < #v7
							
							return v8
						else
							return v7
						end
					end)
					
					if ChannelNameOverride then
						Signal2_3(function(p14)
							-- upvalues: ChannelNameOverride (ref), insertWindowMessageIdInOrder (upval), JoinResult (copy), v6 (ref), FFlagExpChatMessageHistoryExperiment (upval), capHistoricalPrefix (upval), Dictionary (upval)
							local v7 = insertWindowMessageIdInOrder(p14[ChannelNameOverride] or {}, JoinResult.messageId, JoinResult.isHistorical)
							v6 = v6 or v7[#v7] ~= JoinResult.messageId
							
							if FFlagExpChatMessageHistoryExperiment then
								v7 = capHistoricalPrefix(v7, JoinResult)
							end
							return Dictionary.join(p14, { [ChannelNameOverride] = v7 })
						end)
					end
					if FFlagExpChatEnableV2ChatWindowModule then
						local ChannelNameOverride1 = Signal14(false)
						
						if ChannelNameOverride1 == nil or ChannelNameOverride == ChannelNameOverride1 then
							local MessageId2 = JoinResult.messageId
							syncPoolForInsert(MessageId2, v6)
						end
					end
				end
			end
		end
		
		if FFlagExpChatMessagesStoreBatchModule then
			SignalsExperimentalModule.batch(v237)
		else
			v237()
		end
	end
	
	Callback2 = function(p14)
		-- upvalues: Signal12 (copy), Signal13 (copy), Signal2_10 (copy), T (copy), FFlagEnableInExpChatRewriteModule (upval), T1 (copy), FFlagExpChatRenderHistoricalMessagesModule (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), Total1 (ref), Total (ref), isHistoricalWindowMessage (copy)
		local SignalResult = Signal12(false)
		
		if #SignalResult == 0 then return end
		local SignalResult1: number = Signal13(false)
		local SignalResultEntry = SignalResult[SignalResult1]
		
		if not SignalResultEntry then
			Signal2_10(1)
			
			return
		end
		local Entry = T[SignalResultEntry]
		
		if Entry then
			Entry.setter(p14)
		end
		local A: number = if FFlagEnableInExpChatRewriteModule then 10 else 1
		local Entry1 = T1[SignalResultEntry]
		local Flag = false
		
		if FFlagExpChatRenderHistoricalMessagesModule then
			if isHistoricalWindowMessage(p14) then
				Total1 += A
				
				if Entry1 then
					Entry1.setter(Total1 + -1000000)
				end
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			Total += A
			
			if Entry1 then
				Entry1.setter(Total)
			end
		end
		Signal2_10(SignalResult1 % #SignalResult + 1)
	end
	
	Callback1 = function()
		-- upvalues: Signal14 (copy), Signal4 (copy), Signal3 (copy), Signal2_10 (copy), Total (ref), Total1 (ref), Callback2 (ref), Signal12 (copy), Signal13 (copy), T (copy), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval)
		local function doRepopulate()
			-- upvalues: Signal14 (upval), Signal4 (upval), Signal3 (upval), Signal2_10 (upval), Total (upval), Total1 (upval), Callback2 (upval), Signal12 (upval), Signal13 (upval), T (upval)
			local SignalResult = Signal14(false)
			local SignalResultEntry = if SignalResult then Signal4(false)[SignalResult] or {} else Signal3(false)
			Signal2_10(1)
			Total = 0
			Total1 = 0
			
			for _, Value in ipairs(SignalResultEntry) do
				Callback2(Value)
			end
			local SignalResult1 = Signal12(false)
			
			if #SignalResultEntry < #SignalResult1 then
				for i = Signal13(false), #SignalResult1 do
					local Entry = T[SignalResult1[i]]
					
					if Entry then
						Entry.setter(nil)
					end
				end
			end
		end
		
		if FFlagExpChatMessagesStoreBatchModule then
			SignalsExperimentalModule.batch(doRepopulate)
		else
			doRepopulate()
		end
	end
	
	return {
		getByMessageId = if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal,
		getMessages = if FFlagExpChatMessagesStoreMemoryCleanupModule then nil else CreateComputedFunction(function(p14)
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy)
			local ProxyResult = if FFlagExpChatMessagesStoreUseProxyModule then Proxy(p14) else Signal(p14)
			
			if not ProxyResult then
				return {}
			end
			local List = {}
			
			for _, Value in ProxyResult do
				table.insert(List, Value)
			end
			return List
		end),
		getMessagesBySenderId = if FFlagExpChatMessagesStoreUseProxyModule then Proxy1 else Signal1,
		getWindowMessagesInOrder = Signal3,
		getWindowMessagesInOrderByTabId = Signal4,
		getHistoricalWindowMessageCount = Computed,
		getHistoricalWindowUnreadCount = Computed1,
		getMutedUserIds = Signal6,
		getCanLocalUserChat = Signal7,
		getIsBubbleChatEnabled = Signal8,
		getMockUserIdToPartOrModel = Signal9,
		getPartOrModelToMockUserId = Signal10,
		getMessage = function(Key)
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), T2 (copy), CreateComputedFunction (upval)
			if FFlagExpChatMessagesStoreUseProxyModule then
				return function(p15)
					-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval), Key (copy)
					return (if FFlagExpChatMessagesStoreUseProxyModule then Proxy(p15) else Signal(p15))[Key]
				end
			end
			if not T2[Key] then
				T2[Key] = CreateComputedFunction(function(p15)
					-- upvalues: Signal (upval), Key (copy)
					local SignalResult = Signal(p15)
					
					return if SignalResult and SignalResult[Key] then SignalResult[Key] else nil
				end)
			end
			return T2[Key]
		end,
		getUserMessages = if FFlagExpChatMessagesStoreMemoryCleanupModule then nil else getUserMessages,
		getUserBubbleMessages = function(p15)
			-- upvalues: getUserMessageCache (copy)
			return getUserMessageCache(p15).bubbleMessages
		end,
		getUserLastMessage = if FFlagExpChatMessagesStoreMemoryCleanupModule then nil else getUserLastMessage,
		registerMessageComponent = function(Key)
			-- upvalues: T (copy), CreateSignalFunction (upval), T1 (copy), Signal2_9 (copy), List (upval)
			if not T[Key] then
				local Signal, Signal2 = CreateSignalFunction(nil)
				T[Key] = { getter = Signal, setter = Signal2 }
				local Signal1, Signal2_1 = CreateSignalFunction(0)
				T1[Key] = { getter = Signal1, setter = Signal2_1 }
				Signal2_9(function(p15)
					-- upvalues: List (upval), Key (copy)
					return List.append(p15, Key)
				end)
			end
			return T[Key].getter
		end,
		unregisterMessageComponent = function(Key)
			-- upvalues: Signal12 (copy), T (copy), T1 (copy), Signal2_9 (copy), List (upval), Signal13 (copy), Signal2_10 (copy), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval), maybeBatch (copy)
			local SignalResult = Signal12(false)
			local v1 = nil
			
			for i, Value in ipairs(SignalResult) do
				if Value == Key then
					v1 = i
					break
				end
			end
			if T[Key] then
				T[Key] = nil
			end
			if T1[Key] then
				T1[Key] = nil
			end
			if v1 then
				local function doUnregister()
					-- upvalues: Signal2_9 (upval), List (upval), Key (copy), Signal12 (upval), Signal13 (upval), Signal2_10 (upval), v1 (ref)
					Signal2_9(function(p15)
						-- upvalues: List (upval), Key (upval)
						return List.filter(p15, function(Key1): boolean
							-- upvalues: Key (upval)
							return Key1 ~= Key
						end)
					end)
					local SignalResult = Signal12(false)
					local SignalResult1: number = Signal13(false)
					
					if #SignalResult == 0 then
						Signal2_10(1)
						
						return
					end
					if v1 < SignalResult1 then
						Signal2_10(SignalResult1 - 1)
						
						return
					end
					if #SignalResult < SignalResult1 then
						Signal2_10(1)
					end
				end
				
				
				maybeBatch(doUnregister)
			end
		end,
		repopulateMessageComponents = Callback1,
		getMessageComponentSignal = function(p15)
			-- upvalues: T (copy)
			local Entry = T[p15]
			
			return if Entry then Entry.getter else nil
		end,
		getLayoutOrderSignal = function(p15)
			-- upvalues: T1 (copy)
			local Entry = T1[p15]
			
			return if Entry then Entry.getter else nil
		end,
		updateNextMessageComponent = Callback2,
		getMessageComponentRingBuffer = Signal12,
		getNextMessageComponentPointer = Signal13,
		setActiveChannelFilter = Signal2_11,
		getActiveChannelFilter = Signal14,
		setCanLocalUserChat = Signal2_5,
		muteUser = function(p15)
			-- upvalues: Signal2_4 (copy), Set (upval)
			Signal2_4(function(p16)
				-- upvalues: Set (upval), p15 (copy)
				return if p16 then Set.add(p16, p15) else {}
			end)
		end,
		unmuteUser = function(p15)
			-- upvalues: Signal2_4 (copy), Set (upval)
			Signal2_4(function(p16)
				-- upvalues: Set (upval), p15 (copy)
				return if p16 then Set.subtract(p16, p15) else {}
			end)
		end,
		handlePlayerRemoved = function(p15)
			-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (copy), Signal2_1 (copy), Dictionary (upval), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), T3 (copy), Signal2_4 (copy), Set (upval), Signal1 (copy), Signal9 (copy), Signal2_7 (copy), Signal2_6 (copy), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval)
			local Text = tostring(p15)
			
			local function doHandlePlayerRemoved() --[[ Line: 1312 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Text (copy), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (upval), Signal2_1 (upval), Dictionary (upval), FFlagExpChatMessagesStoreMemoryCleanupModule (upval), T3 (upval), Signal2_4 (upval), Set (upval), Signal1 (upval), Signal9 (upval), Signal2_7 (upval), Signal2_6 (upval)
				if FFlagExpChatMessagesStoreUseProxyModule then
					Proxy1[Text] = nil
				else
					Signal2_1(function(p16)
						-- upvalues: Dictionary (upval), Text (copy)
						return Dictionary.removeKey(p16, Text)
					end)
				end
				if FFlagExpChatMessagesStoreMemoryCleanupModule then
					T3[Text] = nil
				end
				Signal2_4(function(p16)
					-- upvalues: Set (upval), Text (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy1 (upval), Signal1 (upval), Signal9 (upval), Signal2_7 (upval), Dictionary (upval), Signal2_6 (upval)
					if not p16 then
						return {}
					end
					local Inverted = not Set.has(p16, Text)
					
					if #((if FFlagExpChatMessagesStoreUseProxyModule then Proxy1 else Signal1(false))[Text] or {}) == 0 and Inverted then
						return p16
					end
					local SignalResult = Signal9(false)
					
					if SignalResult[Text] then
						local SignalResultEntry = SignalResult[Text]
						Signal2_7(function(p17)
							-- upvalues: Dictionary (upval), SignalResultEntry (copy)
							return Dictionary.removeKey(p17, SignalResultEntry)
						end)
						Signal2_6(function(p17)
							-- upvalues: Dictionary (upval), Text (upval)
							return Dictionary.removeKey(p17, Text)
						end)
					end
					return Set.subtract(p16, Text)
				end)
			end
			
			if FFlagExpChatMessagesStoreBatchModule then
				SignalsExperimentalModule.batch(doHandlePlayerRemoved)
				
				return
			end
			doHandlePlayerRemoved()
		end,
		clearWindowMessages = function()
			-- upvalues: forEachByMessageId (copy), Dictionary (upval), Signal2_2 (copy), Signal2_3 (copy), FFlagExpChatEnableV2ChatWindowModule (upval), Signal2_10 (copy), Total (ref), Total1 (ref), Signal12 (copy), T (copy), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval)
			local function doClearWindowMessages()
				-- upvalues: forEachByMessageId (upval), Dictionary (upval), Signal2_2 (upval), Signal2_3 (upval), FFlagExpChatEnableV2ChatWindowModule (upval), Signal2_10 (upval), Total (upval), Total1 (upval), Signal12 (upval), T (upval)
				forEachByMessageId(function(_, p15)
					-- upvalues: Dictionary (upval)
					return Dictionary.join(p15, { isVisibleInChatWindow = false })
				end)
				Signal2_2(function(_)
					return {}
				end)
				Signal2_3(function(_)
					return {}
				end)
				
				if FFlagExpChatEnableV2ChatWindowModule then
					Signal2_10(1)
					Total = 0
					Total1 = 0
					
					for _, Value in ipairs((Signal12(false))) do
						local Entry = T[Value]
						
						if Entry then
							Entry.setter(nil)
						end
					end
				end
			end
			
			if FFlagExpChatMessagesStoreBatchModule then
				SignalsExperimentalModule.batch(doClearWindowMessages)
			else
				doClearWindowMessages()
			end
		end,
		toggleGlobalTranslation = function(UseTranslation)
			-- upvalues: forEachByMessageId (copy), rebuildMessageWithTranslation (copy), FFlagExpChatMessagesStoreBatchModule (upval), SignalsExperimentalModule (upval)
			local function doToggleGlobalTranslation()
				-- upvalues: forEachByMessageId (upval), rebuildMessageWithTranslation (upval), UseTranslation (copy)
				forEachByMessageId(function(_, p15)
					-- upvalues: rebuildMessageWithTranslation (upval), UseTranslation (upval)
					return (rebuildMessageWithTranslation(p15, UseTranslation))
				end)
			end
			
			if FFlagExpChatMessagesStoreBatchModule then
				SignalsExperimentalModule.batch(doToggleGlobalTranslation)
			else
				forEachByMessageId(function(_, p15)
					-- upvalues: rebuildMessageWithTranslation (upval), UseTranslation (copy)
					return (rebuildMessageWithTranslation(p15, UseTranslation))
				end)
			end
		end,
		toggleMessageTranslation = function(UseTranslation, Key)
			-- upvalues: rebuildMessageWithTranslation (copy), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal2 (copy), Dictionary (upval)
			local function v232(p15) --[[ Line: 1487 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: rebuildMessageWithTranslation (upval), UseTranslation (copy)
				return (rebuildMessageWithTranslation(p15, UseTranslation))
			end
			
			if FFlagExpChatMessagesStoreUseProxyModule then
				local ProxyEntry = Proxy[Key]
				
				if ProxyEntry then
					local v2 = v232(ProxyEntry)
					
					if v2 then
						Proxy[Key] = v2
					end
				end
			else
				Signal2(function(p15)
					-- upvalues: Key (copy), v232 (copy), Dictionary (upval)
					if not p15 or not p15[Key] then
						return p15 or {}
					end
					local v3 = v232(p15[Key])
					
					if v3 then
						return Dictionary.join(p15, { [Key] = v3 })
					else
						return p15
					end
				end)
			end
		end,
		handleIncomingOrOutgoingMessage = handleIncomingOrOutgoingMessage,
		batchWrites = batchWrites,
		handleIncomingBubbleChatMessage = handleIncomingBubbleChatMessage,
		handleLegacyBubbleCreated = handleLegacyBubbleCreated,
		handleLegacyBubbleTextUpdated = function(Key, Text)
			-- upvalues: Dictionary (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal2 (copy)
			local function v238(p15)
				-- upvalues: Dictionary (upval), Text (copy)
				return Dictionary.join(p15, { text = Text })
			end
			
			if FFlagExpChatMessagesStoreUseProxyModule then
				local ProxyEntry = Proxy[Key]
				
				if ProxyEntry then
					local JoinResult = Dictionary.join(ProxyEntry, { text = Text })
					
					if JoinResult then
						Proxy[Key] = JoinResult
					end
				end
			else
				Signal2(function(p15)
					-- upvalues: Key (copy), v238 (copy), Dictionary (upval)
					if not p15 or not p15[Key] then
						return p15 or {}
					end
					local v2 = v238(p15[Key])
					
					if v2 then
						return Dictionary.join(p15, { [Key] = v2 })
					else
						return p15
					end
				end)
			end
		end,
		handleHiddenMessageReceived = handleHiddenMessageReceived,
		handleHiddenMessagesCleared = function()
			-- upvalues: FFlagExpChatClearHiddenMessagesPostAgeCheckModule (upval), forEachByMessageId (copy), Dictionary (upval), FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (copy), Signal (copy), Signal2_2 (copy), List (upval), Signal2_3 (copy)
			if FFlagExpChatClearHiddenMessagesPostAgeCheckModule then
				forEachByMessageId(function(_, p15)
					-- upvalues: Dictionary (upval)
					if p15 and p15.isHiddenMessage then
						return Dictionary.join(p15, { isVisibleInChatWindow = false })
					else
						return nil
					end
				end)
				
				local function isNotHidden(p15): boolean
					-- upvalues: FFlagExpChatMessagesStoreUseProxyModule (upval), Proxy (upval), Signal (upval)
					local ProxyEntry = (if FFlagExpChatMessagesStoreUseProxyModule then Proxy else Signal(false))[p15]
					
					return ProxyEntry and not ProxyEntry.isHiddenMessage
				end
				
				Signal2_2(function(p15)
					-- upvalues: List (upval), isNotHidden (copy)
					return List.filter(p15, isNotHidden)
				end)
				Signal2_3(function(p15)
					-- upvalues: Dictionary (upval), List (upval), isNotHidden (copy)
					return Dictionary.map(p15, function(p16)
						-- upvalues: List (upval), isNotHidden (upval)
						return List.filter(p16, isNotHidden)
					end)
				end)
			end
		end,
		addSystemMessage = addSystemMessage,
		getChannelTabsConfigurationEnabled = Signal11,
		setChannelTabsConfigurationEnabled = Signal2_8
	}
end