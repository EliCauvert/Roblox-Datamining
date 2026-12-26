-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local SignalsModule = require(Parent.Signals)
local PromiseModule = require(Parent.Promise)
local DashModule = require(Parent.Dash)
local FetchBundleOwnershipModule = require(CatalogNetworking.networkRequests.fetchBundleOwnership)
local Signal, Signal2 = SignalsModule.createSignal({})

return {
	getCache = Signal,
	fetchAndCache = function(p1, List)
		-- upvalues: Signal (copy), PromiseModule (copy), DashModule (copy), FetchBundleOwnershipModule (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		local List1 = {}
		
		for _, Value in List do
			if SignalResult[tostring(Value)] == nil then
				table.insert(List1, Value)
			end
		end
		if #List1 == 0 then
			return PromiseModule.resolve()
		else
			return PromiseModule.all((DashModule.map(List1, function(p2)
				-- upvalues: FetchBundleOwnershipModule (upval), p1 (copy)
				return FetchBundleOwnershipModule(p1, p2)
			end))):andThen(function(Result)
				-- upvalues: Signal (upval), Signal2 (upval)
				local Copy = table.clone(Signal(false))
				
				for _, Value in Result do
					if Value then
						Copy[Value.id] = Value.owned
					end
				end
				Signal2(Copy)
			end)
		end
	end,
	isOwned = function(p2)
		-- upvalues: Signal (copy)
		return Signal(false)[p2]
	end,
	clear = function()
		-- upvalues: Signal2 (copy)
		Signal2({})
	end,
	markOwned = function(List)
		-- upvalues: Signal (copy), Signal2 (copy)
		local Copy = table.clone(Signal(false))
		
		for _, Value in List do
			Copy[Value] = true
		end
		Signal2(Copy)
	end
}