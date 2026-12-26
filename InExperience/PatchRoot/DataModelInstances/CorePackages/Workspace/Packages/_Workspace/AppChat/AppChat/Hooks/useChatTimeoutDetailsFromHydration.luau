-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local CreateCurrentTimeSignalFunction = require(Parent.SignalsUtils).createCurrentTimeSignal
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local _ = require(AppChat.Models.ConversationChannels)
local GetChatModerationStatusDataHydrationModule = require(AppChat.Stores.GetChatModerationStatusDataHydration)
local GetEffectiveChatTimeoutDetailsModule = require(AppChat.Utils.getEffectiveChatTimeoutDetails)
local ToTimeoutEntryModule = require(AppChat.Utils.toTimeoutEntry)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions
local NewResult = require(AppChat.Logger):new(script.Name)

local function areChatTimeoutDetailsEqual(p1, p2): boolean
	-- upvalues: FFlagAppChatReactiveFeatureRestrictions (copy)
	return p1.isTimedOut == p2.isTimedOut and (p1.timeoutEndTimestamp == p2.timeoutEndTimestamp and (p1.decisionEventId == p2.decisionEventId and p1.duration == p2.duration)) and (not FFlagAppChatReactiveFeatureRestrictions or p1.requiresAcknowledgement == p2.requiresAcknowledgement)
end

return function(p1)
	-- upvalues: ReactModule (copy), FFlagAppChatReactiveFeatureRestrictions (copy), CreateCurrentTimeSignalFunction (copy), GetChatModerationStatusDataHydrationModule (copy), NewResult (copy), SignalsModule (copy), GetEffectiveChatTimeoutDetailsModule (copy), DataHydrationModule (copy), ToTimeoutEntryModule (copy), areChatTimeoutDetailsEqual (copy), ClearTimeoutFunction (copy), SetTimeoutFunction (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), CreateCurrentTimeSignalFunction (upval)
		if FFlagAppChatReactiveFeatureRestrictions then
			return function()
				return DateTime.now().UnixTimestamp
			end
		else
			return CreateCurrentTimeSignalFunction(1)
		end
	end, {})
	local ChatModerationStatusDataHydrationModule = GetChatModerationStatusDataHydrationModule(false)
	local CachedUserStatus = nil
	local Enabled = false
	
	if FFlagAppChatReactiveFeatureRestrictions then
		CachedUserStatus, Enabled = ChatModerationStatusDataHydrationModule.getCachedUserStatus()
	else
		CachedUserStatus = ChatModerationStatusDataHydrationModule.getUserStatus()
	end
	local ConversationId = p1.conversationId
	local ConversationStatus = CachedUserStatus
	local Enabled1 = false
	
	if ConversationId then
		if FFlagAppChatReactiveFeatureRestrictions then
			ConversationStatus, Enabled1 = ChatModerationStatusDataHydrationModule.getCachedConversationStatus(ConversationId)
		else
			ConversationStatus = ChatModerationStatusDataHydrationModule.getConversationStatus(ConversationId)
		end
	end
	ReactModule.useEffect(function()
		-- upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), Enabled (ref), Enabled1 (ref), ChatModerationStatusDataHydrationModule (copy), ConversationId (copy), NewResult (upval)
		if FFlagAppChatReactiveFeatureRestrictions and (Enabled or Enabled1) then
			ChatModerationStatusDataHydrationModule.refreshStatuses(if ConversationId then { ConversationId } else nil):catch(function()
				-- upvalues: NewResult (upval)
				NewResult:warning("Failed to fetch Party Chat moderation status")
			end)
		end
	end, {
		ConversationId,
		Enabled1,
		ChatModerationStatusDataHydrationModule,
		Enabled
	})
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), CachedUserStatus (ref), ConversationStatus (ref), GetEffectiveChatTimeoutDetailsModule (upval), DataHydrationModule (upval), ToTimeoutEntryModule (upval), ConversationId (copy), p1 (copy), UseMemoResult (copy), areChatTimeoutDetailsEqual (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: CachedUserStatus (upval), ConversationStatus (upval), GetEffectiveChatTimeoutDetailsModule (upval), DataHydrationModule (upval), ToTimeoutEntryModule (upval), ConversationId (upval), p1 (upval), UseMemoResult (upval)
			local DataResult = CachedUserStatus.data(p2)
			local StatusResult = CachedUserStatus.status(p2)
			local DataResult1 = ConversationStatus.data(p2)
			local StatusResult1 = ConversationStatus.status(p2)
			
			return GetEffectiveChatTimeoutDetailsModule(if StatusResult == DataHydrationModule.DataStatus.Failed then nil else ToTimeoutEntryModule(DataResult), if ConversationId and StatusResult1 ~= DataHydrationModule.DataStatus.Failed then ToTimeoutEntryModule(DataResult1) else nil, p1.conversationModerationType, UseMemoResult(p2))
		end, areChatTimeoutDetailsEqual)
	end, {
		ConversationId, ConversationStatus.data, ConversationStatus.status,
		UseMemoResult, p1.conversationModerationType, CachedUserStatus.data,
		CachedUserStatus.status
	})
	
	if FFlagAppChatReactiveFeatureRestrictions then
		ReactModule.useEffect(function()
			-- upvalues: SignalsModule (upval), ClearTimeoutFunction (upval), UseMemoResult1 (copy), SetTimeoutFunction (upval), ChatModerationStatusDataHydrationModule (copy), ConversationId (copy), NewResult (upval)
			local v1 = nil
			local Effect = SignalsModule.createEffect(function(p2)
				-- upvalues: v1 (ref), ClearTimeoutFunction (upval), UseMemoResult1 (upval), SetTimeoutFunction (upval), ChatModerationStatusDataHydrationModule (upval), ConversationId (upval), NewResult (upval)
				local v2 = v1
				
				if v2 then
					ClearTimeoutFunction(v2)
					v1 = nil
				end
				local UseMemoResultResult = UseMemoResult1(p2)
				local UnixTimestamp = DateTime.now().UnixTimestamp
				
				if UseMemoResultResult.isTimedOut and UnixTimestamp < UseMemoResultResult.timeoutEndTimestamp then
					v1 = SetTimeoutFunction(function()
						-- upvalues: v1 (upval), ChatModerationStatusDataHydrationModule (upval), ConversationId (upval), NewResult (upval)
						v1 = nil
						ChatModerationStatusDataHydrationModule.refreshStatuses(if ConversationId then { ConversationId } else nil):catch(function()
							-- upvalues: NewResult (upval)
							NewResult:warning("Failed to refresh expired Party Chat restriction")
						end)
					end, (UseMemoResultResult.timeoutEndTimestamp - UnixTimestamp + 1) * 1000)
				end
			end)
			
			return function()
				-- upvalues: v1 (ref), ClearTimeoutFunction (upval), Effect (copy)
				local v2 = v1
				
				if v2 then
					ClearTimeoutFunction(v2)
				end
				Effect()
			end
		end, {
			ConversationId,
			UseMemoResult1,
			ChatModerationStatusDataHydrationModule
		})
	end
	return UseMemoResult1
end