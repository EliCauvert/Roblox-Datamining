-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CatalogNetworking = script:FindFirstAncestor("CatalogNetworking")
local Parent = CatalogNetworking.Parent
local SignalsModule = require(Parent.Signals)
local PromiseModule = require(Parent.Promise)
local _ = require(CatalogNetworking.Types)
local FetchItemDetailsModule = require(CatalogNetworking.networkRequests.fetchItemDetails)
local Signal, Signal2 = SignalsModule.createSignal({})

return {
	getCache = Signal,
	fetchAndCache = function(p1, List)
		-- upvalues: Signal (copy), PromiseModule (copy), FetchItemDetailsModule (copy), Signal2 (copy)
		local SignalResult = Signal(false)
		local List1 = {}
		
		for _, Value in List do
			if not SignalResult[tostring(Value.id)] then
				table.insert(List1, Value)
			end
		end
		if #List1 == 0 then
			return PromiseModule.resolve()
		else
			return FetchItemDetailsModule(p1, List1):andThen(function(Result)
				-- upvalues: Signal (upval), Signal2 (upval)
				if Result and Result.data then
					local Copy = table.clone(Signal(false))
					
					for _, Entry in Result.data do
						Copy[tostring(Entry.id)] = Entry
					end
					Signal2(Copy)
				end
			end)
		end
	end,
	getItem = function(p2)
		-- upvalues: Signal (copy)
		return Signal(false)[p2]
	end,
	clear = function()
		-- upvalues: Signal2 (copy)
		Signal2({})
	end
}