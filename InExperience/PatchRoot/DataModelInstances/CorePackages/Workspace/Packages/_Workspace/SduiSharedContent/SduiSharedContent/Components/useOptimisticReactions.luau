-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(SduiSharedContent.Stores.ContentReactionsStoreTypes)
local CreateContentReactionsStoreModule = require(SduiSharedContent.Stores.createContentReactionsStore)
local GetContentReactionsStoreModule = require(SduiSharedContent.Stores.getContentReactionsStore)
local T = {}

return function(p1, p2, Callback)
	-- upvalues: T (copy), ReactModule (copy), CreateContentReactionsStoreModule (copy), GetContentReactionsStoreModule (copy), SignalsReactModule (copy), PromiseModule (copy)
	local p3 = p2 or T
	local p4 = p1 or ""
	local IsPMatch = p4 == ""
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsPMatch (copy), CreateContentReactionsStoreModule (upval)
		return if IsPMatch then CreateContentReactionsStoreModule() else nil
	end, { IsPMatch })
	local UseMemoResult1 = UseMemoResult or GetContentReactionsStoreModule(false)
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return if UseMemoResult then UseMemoResult.dispose else nil
	end, { UseMemoResult })
	local UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult1 (copy), p4 (copy), p3 (copy)
		return UseMemoResult1.getReactions(p4, p3)
	end, {
		UseMemoResult1,
		p4,
		SignalsReactModule.useSignalState(UseMemoResult1.getContentReactions(p4).data),
		p3
	})
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult1 (copy), p4 (copy), p3 (copy)
		UseMemoResult1.reconcileReactions(p4, p3)
	end, { UseMemoResult1, p4, p3 })
	
	return UseMemoResult2, (ReactModule.useCallback(function(p5)
		-- upvalues: Callback (copy), UseMemoResult1 (copy), p4 (copy), PromiseModule (upval), p3 (copy)
		local EmoteId = p5.emoteId
		
		if EmoteId == "" or Callback == nil then return end
		if UseMemoResult1.isReactionPending(p4, EmoteId) then return end
		local NoHasUserAppliedReaction = not p5.hasUserAppliedReaction
		local CallbackResult = Callback(nil, nil, { emoteId = EmoteId, shouldAdd = NoHasUserAppliedReaction })
		
		if PromiseModule.is(CallbackResult) then
			UseMemoResult1.updateReaction(p4, p3, p5, {
				emoteId = EmoteId,
				reactionType = p5.reactionType,
				hasUserAppliedReaction = NoHasUserAppliedReaction,
				reactionCount = math.max(0, (p5.reactionCount or 0) + (if NoHasUserAppliedReaction then 1 else -1))
			}, CallbackResult)
		end
	end, { UseMemoResult1, p4, p3, Callback }))
end