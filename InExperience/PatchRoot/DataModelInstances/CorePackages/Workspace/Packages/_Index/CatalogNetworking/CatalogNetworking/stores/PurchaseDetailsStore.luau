-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local SignalsModule = require(Parent.Signals)
local PromiseModule = require(Parent.Promise)
local DashModule = require(Parent.Dash)
local _ = require(CatalogNetworking.Types)
local FetchPurchaseDetailsModule = require(CatalogNetworking.networkRequests.fetchPurchaseDetails)
local Signal, Signal2 = SignalsModule.createSignal({})

local function mergeResponse(Result)
	-- upvalues: Signal (copy), Signal2 (copy)
	if Result and Result.look and Result.look.items then
		local Copy = table.clone(Signal(false))
		
		for _, Item in Result.look.items do
			Copy[tostring(Item.id)] = Item
		end
		Signal2(Copy)
	end
	return Result
end

return {
	getCache = Signal,
	fetchAndCache = function(p1, p2)
		-- upvalues: Signal (copy), DashModule (copy), PromiseModule (copy), FetchPurchaseDetailsModule (copy), mergeResponse (copy)
		local SignalResult = Signal(false)
		local FilterResult = DashModule.filter(p2, function(p3): boolean
			-- upvalues: SignalResult (copy)
			return not SignalResult[tostring(p3.id)]
		end)
		
		if #FilterResult == 0 then
			return PromiseModule.resolve()
		else
			return FetchPurchaseDetailsModule(p1, FilterResult):andThen(mergeResponse)
		end
	end,
	fetchAll = function(p1, p2)
		-- upvalues: FetchPurchaseDetailsModule (copy), mergeResponse (copy)
		return FetchPurchaseDetailsModule(p1, p2):andThen(mergeResponse)
	end,
	getItem = function(p1)
		-- upvalues: Signal (copy)
		return Signal(false)[p1]
	end,
	clear = function()
		-- upvalues: Signal2 (copy)
		Signal2({})
	end,
	markItemsOwned = function(List)
		-- upvalues: Signal (copy), Signal2 (copy)
		local Copy = table.clone(Signal(false))
		
		for _, Value in List do
			if Copy[Value] then
				local Copy1 = table.clone(Copy[Value])
				Copy1.quantityOwned = (Copy1.quantityOwned or 0) + 1
				Copy1.isPurchasable = false
				Copy[Value] = Copy1
			end
		end
		Signal2(Copy)
	end
}