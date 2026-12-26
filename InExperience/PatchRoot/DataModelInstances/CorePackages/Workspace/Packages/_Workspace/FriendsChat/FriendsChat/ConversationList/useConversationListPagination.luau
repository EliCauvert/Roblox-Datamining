-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local ReactModule = require(Parent.React)
local ExpChatSharedModule = require(Parent.ExpChatShared)
local FetchConversationListPageToSignalsFunction = require(script.Parent.ExpChatConversationListAdapter).fetchConversationListPageToSignals
local NewResult = ExpChatSharedModule.Logger:new(script.Name)

return function(p1, p2)
	-- upvalues: ReactModule (copy), FetchConversationListPageToSignalsFunction (copy), NewResult (copy)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), p2 (copy), FetchConversationListPageToSignalsFunction (upval), NewResult (upval)
		if p1 and p2.isFetchingConversations ~= true then
			FetchConversationListPageToSignalsFunction():catch(function(Err)
				-- upvalues: NewResult (upval)
				NewResult:warning(`Failed to retry FriendsChat conversation list fetch: {tostring(Err)}`)
			end)
		end
	end, { p1, p2.isFetchingConversations })
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), p2 (copy), FetchConversationListPageToSignalsFunction (upval), NewResult (upval)
		if not p1 then return end
		if p2.isFetchingConversations == true or p2.isExhausted == true then return end
		local NextCursor = p2.nextCursor
		
		if NextCursor ~= nil and NextCursor ~= "" then
			FetchConversationListPageToSignalsFunction({ cursor = NextCursor }):catch(function(Err)
				-- upvalues: NewResult (upval)
				NewResult:warning(`Failed to fetch next FriendsChat conversation list page: {tostring(Err)}`)
			end)
		end
	end, {
		p1,
		p2.isFetchingConversations,
		p2.isExhausted,
		p2.nextCursor
	})
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), FetchConversationListPageToSignalsFunction (upval), NewResult (upval)
		if not p1 then
			return nil
		elseif p2.isFetchingConversations == true then
			return nil
		elseif p2.hasFetchedInitialPage == true or p2.error ~= nil then
			return nil
		else
			FetchConversationListPageToSignalsFunction():catch(function(Err)
				-- upvalues: NewResult (upval)
				NewResult:warning(`Failed to fetch initial FriendsChat conversation list page: {tostring(Err)}`)
			end)
			
			return nil
		end
	end, {
		p1,
		p2.error,
		p2.hasFetchedInitialPage,
		p2.isFetchingConversations
	})
	
	return { loadNext = UseResult1, retryInitialFetch = UseResult }
end