local Parent = script:FindFirstAncestor("FriendsDev").Parent.Parent
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)

local function _(p1)
	-- upvalues: SignalsModule (copy)
	return (SignalsModule.createSignal(p1))
end

local function createFakeList(p1, p2)
	-- upvalues: SignalsModule (copy), PromiseModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(p1 or {})
	local config = {
		ids = Signal,
		meta = SignalsModule.createSignal(nil),
		status = SignalsModule.createSignal("Ready"),
		hasMore = SignalsModule.createSignal(false),
		isLoadingMore = SignalsModule.createSignal(false),
		fetch = function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve()
		end,
		loadMore = function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve()
		end,
		refresh = function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve()
		end
	}
	local Copy = table.clone({
		get = function()
			-- upvalues: config (copy)
			return config
		end,
		getAndFetch = function()
			-- upvalues: config (copy)
			return config
		end,
		refetch = function() end,
		removeId = function(_, p3)
			-- upvalues: Signal (copy), Signal2 (copy)
			local List = {}
			
			for _, value in Signal(false) do
				if value ~= p3 then
					table.insert(List, value)
				end
			end
			Signal2(List)
		end,
		insertId = function(_, Value)
			-- upvalues: Signal (copy), Signal2 (copy)
			local Copy = table.clone(Signal(false))
			
			if not table.find(Copy, Value) then
				table.insert(Copy, Value)
			end
			Signal2(Copy)
		end,
		release = function() end,
		dispose = function() end
	})
	local P2 = p2 or {}
	for i, value in P2 do
		Copy[i] = value
	end
	return Copy
end

return table.freeze({
	AllFriends = function(p4, p5)
		-- upvalues: createFakeList (copy)
		return (createFakeList(p4, p5))
	end,
	FriendsSearch = function(p4, p5)
		-- upvalues: createFakeList (copy)
		return (createFakeList(p4, p5))
	end
})