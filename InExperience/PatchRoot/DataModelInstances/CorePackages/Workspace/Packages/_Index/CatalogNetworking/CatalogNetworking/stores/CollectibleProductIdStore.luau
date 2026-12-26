-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local SignalsModule = require(Parent.Signals)
local PromiseModule = require(Parent.Promise)
local FetchCollectibleProductIdsModule = require(CatalogNetworking.networkRequests.fetchCollectibleProductIds)
local Signal, Signal2 = SignalsModule.createSignal({})

return {
	getCache = Signal,
	fetchAndCache = function(p1, List)
		-- upvalues: Signal (copy), PromiseModule (copy), FetchCollectibleProductIdsModule (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		local List1 = {}
		
		for _, Value in List do
			if not SignalResult[Value] then
				table.insert(List1, Value)
			end
		end
		if #List1 == 0 then
			return PromiseModule.resolve()
		else
			return FetchCollectibleProductIdsModule(p1, List1):andThen(function(Result)
				-- upvalues: Signal (upval), Signal2 (upval)
				local Copy = table.clone(Signal(false))
				
				for _, Value in Result do
					Copy[Value.collectibleItemId] = {
						productId = Value.collectibleProductId,
						resaleProductId = Value.resaleProductId
					}
				end
				Signal2(Copy)
			end)
		end
	end,
	getProductId = function(p2)
		-- upvalues: Signal (copy)
		local SignalResultEntry = Signal(false)[p2]
		
		return if SignalResultEntry then SignalResultEntry.productId else nil
	end,
	getResaleProductId = function(p2)
		-- upvalues: Signal (copy)
		local SignalResultEntry = Signal(false)[p2]
		
		return if SignalResultEntry then SignalResultEntry.resaleProductId else nil
	end,
	clear = function()
		-- upvalues: Signal2 (copy)
		Signal2({})
	end
}