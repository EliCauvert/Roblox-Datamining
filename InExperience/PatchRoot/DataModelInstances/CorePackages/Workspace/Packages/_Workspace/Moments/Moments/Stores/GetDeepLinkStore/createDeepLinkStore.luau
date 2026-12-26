-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local SignalsModule = require(Parent.Signals)
local FFlagMomentsStatsDeepLink = require(Parent.SharedFlags).FFlagMomentsStatsDeepLink
local CreateSignalFunction = SignalsModule.createSignal

return function()
	-- upvalues: CreateSignalFunction (copy), FFlagMomentsStatsDeepLink (copy)
	local Signal, Signal2 = CreateSignalFunction(nil)
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	local Signal3, Signal2_2 = CreateSignalFunction(nil)
	
	local function GetPendingStatsFeedItemId(_)
		return nil
	end
	
	local function SetPendingStatsFeedItemId(_) end
	
	if FFlagMomentsStatsDeepLink then
		local Signal2_3
		GetPendingStatsFeedItemId, Signal2_3 = CreateSignalFunction(nil)
		
		SetPendingStatsFeedItemId = function(p1)
			-- upvalues: Signal2_3 (copy)
			Signal2_3(p1)
		end
	end
	return {
		getDeepLinkedMomentId = Signal,
		getDeepLinkedMomentTargetIdType = Signal1,
		getPendingCommentsTarget = Signal3,
		setDeepLinkedMomentId = function(p1)
			-- upvalues: Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			Signal2(p1)
			Signal2_1(if p1 == nil then nil else nil)
			
			if p1 ~= nil then
				Signal2_2(nil)
			end
		end,
		setDeepLinkedMoment = function(DeepLinkId, p1, p2)
			-- upvalues: Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			Signal2(DeepLinkId)
			Signal2_1(if DeepLinkId == nil then nil else p1)
			
			if DeepLinkId ~= nil then
				Signal2_2(if p2 == nil then nil else {
					feedItemId = nil,
					deepLinkId = DeepLinkId,
					commentId = p2.commentId
				})
			end
		end,
		resolvePendingCommentsTarget = function(DeepLinkId, FeedItemId)
			-- upvalues: Signal3 (copy), Signal2_2 (copy)
			local SignalResult = Signal3(false)
			
			if SignalResult ~= nil and SignalResult.deepLinkId == DeepLinkId then
				Signal2_2(if FeedItemId == nil or FeedItemId == "" then nil else {
					deepLinkId = DeepLinkId,
					feedItemId = FeedItemId,
					commentId = SignalResult.commentId
				})
			end
		end,
		takeCommentsTarget = function(FeedItemId)
			-- upvalues: Signal3 (copy), Signal2_2 (copy)
			local SignalResult = Signal3(false)
			
			if SignalResult == nil or SignalResult.feedItemId == nil or SignalResult.feedItemId ~= FeedItemId then
				return nil
			else
				Signal2_2(nil)
				
				return { commentId = SignalResult.commentId }
			end
		end,
		getPendingStatsFeedItemId = GetPendingStatsFeedItemId,
		setPendingStatsFeedItemId = SetPendingStatsFeedItemId,
		takeStatsTarget = function(p1): boolean
			-- upvalues: GetPendingStatsFeedItemId (ref), SetPendingStatsFeedItemId (ref)
			if GetPendingStatsFeedItemId(false) == p1 then
				SetPendingStatsFeedItemId(nil)
				
				return true
			else
				return false
			end
		end
	}
end