local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydrationModule = require(Parent.DataHydration)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local _ = require(AppChat.Models.ConversationChannels)
local GetChatModerationStatusDataHydrationModule = require(AppChat.Stores.GetChatModerationStatusDataHydration)
local GetEffectiveChatTimeoutDetailsModule = require(AppChat.Utils.getEffectiveChatTimeoutDetails)
local ToTimeoutEntryModule = require(AppChat.Utils.toTimeoutEntry)
local NewResult = require(AppChat.Logger):new(script.Name)

local function areChatTimeoutDetailsEqual(p1, p2): boolean
	return p1.isTimedOut == p2.isTimedOut and (p1.timeoutEndTimestamp == p2.timeoutEndTimestamp and (p1.decisionEventId == p2.decisionEventId and p1.duration == p2.duration)) and p1.requiresAcknowledgement == p2.requiresAcknowledgement
end

return function(p1)
	-- upvalues: GetChatModerationStatusDataHydrationModule (copy), ReactModule (copy), NewResult (copy), SignalsModule (copy), GetEffectiveChatTimeoutDetailsModule (copy), DataHydrationModule (copy), ToTimeoutEntryModule (copy), areChatTimeoutDetailsEqual (copy), ClearTimeoutFunction (copy), SetTimeoutFunction (copy)
	local ChatModerationStatusDataHydrationModule = GetChatModerationStatusDataHydrationModule(false)
	local CachedUserStatus, CachedUserStatus2 = ChatModerationStatusDataHydrationModule.getCachedUserStatus()
	local ConversationId = p1.conversationId
	local CachedUserStatus1 = CachedUserStatus
	local v1 = false
	
	if ConversationId then
		CachedUserStatus1, v17 = ChatModerationStatusDataHydrationModule.getCachedConversationStatus(ConversationId)
	end
	ReactModule.useEffect(function()
		-- upvalues: CachedUserStatus2 (copy), v1 (ref), ChatModerationStatusDataHydrationModule (copy), ConversationId (copy), NewResult (upval)
		if CachedUserStatus2 or v1 then
			ChatModerationStatusDataHydrationModule.refreshStatuses(if ConversationId then { ConversationId } else nil):catch(function()
				-- upvalues: NewResult (upval)
				NewResult:warning("Failed to fetch Party Chat moderation status")
			end)
		end
	end, {
		ConversationId,
		v1,
		ChatModerationStatusDataHydrationModule,
		CachedUserStatus2
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), CachedUserStatus (copy), CachedUserStatus1 (ref), GetEffectiveChatTimeoutDetailsModule (upval), DataHydrationModule (upval), ToTimeoutEntryModule (upval), ConversationId (copy), p1 (copy), areChatTimeoutDetailsEqual (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: CachedUserStatus (upval), CachedUserStatus1 (upval), GetEffectiveChatTimeoutDetailsModule (upval), DataHydrationModule (upval), ToTimeoutEntryModule (upval), ConversationId (upval), p1 (upval)
			local DataResult = CachedUserStatus.data(p2)
			local DataResult1 = CachedUserStatus1.data(p2)
			local StatusResult = CachedUserStatus1.status(p2)
			
			return GetEffectiveChatTimeoutDetailsModule(if CachedUserStatus.status(p2) == DataHydrationModule.DataStatus.Failed then nil else ToTimeoutEntryModule(DataResult), if ConversationId and StatusResult ~= DataHydrationModule.DataStatus.Failed then ToTimeoutEntryModule(DataResult1) else nil, p1.conversationModerationType, DateTime.now().UnixTimestamp)
		end, areChatTimeoutDetailsEqual)
	end, {
		ConversationId, CachedUserStatus1.data, CachedUserStatus1.status,
		p1.conversationModerationType, CachedUserStatus.data, CachedUserStatus.status
	})
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), ClearTimeoutFunction (upval), UseMemoResult (copy), SetTimeoutFunction (upval), ChatModerationStatusDataHydrationModule (copy), ConversationId (copy), NewResult (upval)
		local v2 = nil
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: v2 (ref), ClearTimeoutFunction (upval), UseMemoResult (upval), SetTimeoutFunction (upval), ChatModerationStatusDataHydrationModule (upval), ConversationId (upval), NewResult (upval)
			local v3 = v2
			
			if v3 then
				ClearTimeoutFunction(v3)
				v2 = nil
			end
			local UseMemoResultResult = UseMemoResult(p2)
			local UnixTimestamp = DateTime.now().UnixTimestamp
			
			if UseMemoResultResult.isTimedOut and UnixTimestamp < UseMemoResultResult.timeoutEndTimestamp then
				v2 = SetTimeoutFunction(function()
					-- upvalues: v2 (upval), ChatModerationStatusDataHydrationModule (upval), ConversationId (upval), NewResult (upval)
					v2 = nil
					ChatModerationStatusDataHydrationModule.refreshStatuses(if ConversationId then { ConversationId } else nil):catch(function()
						-- upvalues: NewResult (upval)
						NewResult:warning("Failed to refresh expired Party Chat restriction")
					end)
				end, (UseMemoResultResult.timeoutEndTimestamp - UnixTimestamp + 1) * 1000)
			end
		end)
		
		return function()
			-- upvalues: v2 (ref), ClearTimeoutFunction (upval), Effect (copy)
			local v3 = v2
			
			if v3 then
				ClearTimeoutFunction(v3)
			end
			Effect()
		end
	end, {
		ConversationId,
		UseMemoResult,
		ChatModerationStatusDataHydrationModule
	})
	
	return UseMemoResult
end