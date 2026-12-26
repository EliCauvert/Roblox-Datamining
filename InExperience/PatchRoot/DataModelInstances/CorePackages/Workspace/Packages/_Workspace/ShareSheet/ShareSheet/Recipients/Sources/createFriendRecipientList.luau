-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local SignalsModule = require(ShareSheet.Parent.Signals)
local RecipientModule = require(ShareSheet.Recipients.Recipient)
local _ = require(ShareSheet.Types)

local function validateUserId(p1) --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	if (tonumber(p1) or 0) <= 0 then
		error(`Friends returned an invalid user id: {p1}`)
	end
end

local function areSameRecipients(List, p1): boolean
	if #List ~= #p1 then
		return false
	end
	for i, Value in List do
		if p1[i] ~= Value then
			return false
		end
	end
	return true
end

return function(p2)
	-- upvalues: SignalsModule (copy), RecipientModule (copy), areSameRecipients (copy), validateUserId (copy)
	local T = {}
	local Computed = SignalsModule.createComputed(function(p3)
		-- upvalues: p2 (copy), T (copy), RecipientModule (upval), validateUserId (upval)
		local List = {}
		local T1 = {}
		
		for _, UserId in p2.getPage(p3).userIds do
			validateUserId(UserId)
			if T1[UserId] then
				error(`Duplicate user id in the friends page: {UserId}`)
			end
			T1[UserId] = true
			local Entry = T[UserId] or RecipientModule.fromUserId(UserId)
			T[UserId] = Entry
			table.insert(List, Entry)
		end
		return List
	end, areSameRecipients)
	local Computed1 = SignalsModule.createComputed(function(p4)
		-- upvalues: p2 (copy), Computed (copy)
		local Page = p2.getPage(p4)
		
		return {
			recipients = Computed(p4),
			status = Page.status,
			nextPageToken = Page.nextPageToken,
			isFetchingNextPage = Page.isFetchingNextPage
		}
	end)
	
	return {
		getResult = Computed1,
		refresh = p2.refresh,
		search = p2.search,
		loadMore = function(NextPageToken)
			-- upvalues: Computed1 (copy), p2 (copy)
			local ComputedResult = Computed1(false)
			
			if ComputedResult.nextPageToken == NextPageToken and not ComputedResult.isFetchingNextPage then
				p2.fetchNextPage()
			end
		end
	}
end