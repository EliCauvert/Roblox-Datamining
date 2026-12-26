-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("Moments").Parent.Signals)
local _ = require(script.Parent.Parent.GetCommentCollectionStore.CommentCollectionTypes)
local CreateSignalFunction = SignalsModule.createSignal
local Config = {
	sessionHiddenCommentIds = {},
	recentlyBlockedAuthorIds = {}
}

return function()
	-- upvalues: CreateSignalFunction (copy), Config (copy)
	local Signal, Signal2 = CreateSignalFunction(Config)
	
	return {
		getFilters = Signal,
		reset = function()
			-- upvalues: Signal2 (copy)
			Signal2({
				sessionHiddenCommentIds = {},
				recentlyBlockedAuthorIds = {}
			})
		end,
		hideCommentForSession = function(Key)
			-- upvalues: Signal (copy), Signal2 (copy)
			local SignalResult = Signal(false)
			
			if SignalResult.sessionHiddenCommentIds[Key] ~= true then
				local Copy = table.clone(SignalResult.sessionHiddenCommentIds)
				Copy[Key] = true
				Signal2({
					sessionHiddenCommentIds = Copy,
					recentlyBlockedAuthorIds = SignalResult.recentlyBlockedAuthorIds
				})
			end
		end,
		markAuthorRecentlyBlocked = function(Key)
			-- upvalues: Signal (copy), Signal2 (copy)
			local SignalResult = Signal(false)
			
			if SignalResult.recentlyBlockedAuthorIds[Key] ~= true then
				local Copy = table.clone(SignalResult.recentlyBlockedAuthorIds)
				Copy[Key] = true
				Signal2({
					sessionHiddenCommentIds = SignalResult.sessionHiddenCommentIds,
					recentlyBlockedAuthorIds = Copy
				})
			end
		end,
		unmarkAuthorRecentlyBlocked = function(Key)
			-- upvalues: Signal (copy), Signal2 (copy)
			local SignalResult = Signal(false)
			
			if SignalResult.recentlyBlockedAuthorIds[Key] == true then
				local Copy = table.clone(SignalResult.recentlyBlockedAuthorIds)
				Copy[Key] = nil
				Signal2({
					sessionHiddenCommentIds = SignalResult.sessionHiddenCommentIds,
					recentlyBlockedAuthorIds = Copy
				})
			end
		end,
		isCommentSessionHidden = function(p1): boolean
			-- upvalues: Signal (copy)
			return Signal(false).sessionHiddenCommentIds[p1] == true
		end,
		isAuthorRecentlyBlocked = function(p1): boolean
			-- upvalues: Signal (copy)
			return Signal(false).recentlyBlockedAuthorIds[p1] == true
		end
	}
end