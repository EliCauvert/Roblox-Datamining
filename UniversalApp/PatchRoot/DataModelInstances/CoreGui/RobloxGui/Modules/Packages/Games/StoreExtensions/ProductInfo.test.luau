local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ProductInfoDataStoreModule = require(Games.Generated.DataStores.ProductInfoDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("ProductInfo fetch", function()
	-- upvalues: ItFunction (copy), Callback (copy), ProductInfoDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("decodes Robux and fiat records, else skips the entry", function()
		-- upvalues: Callback (upval), ProductInfoDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"universeId\":1,\"isForSale\":true,\"productId\":5,\"price\":10,\"sellerId\":7},{\"universeId\":2,\"isForSale\":true,\"fiatPurchaseData\":{\"localizedFiatPrice\":\"$4.99\",\"basePriceId\":\"b\"}},{\"universeId\":3}]}",
				headers = {}
			}
		end)
		local GetResult = ProductInfoDataStoreModule.get()
		local list = {
			GetResult.getAndFetch("1"),
			GetResult.getAndFetch("2"),
			GetResult.getAndFetch("3")
		}
		CallbackResult.advance(10)
		ExpectFunction(list[1].data(false)).toEqual({
			universeId = "1",
			isForSale = true,
			productId = 5,
			price = 10,
			sellerId = 7
		})
		ExpectFunction(list[2].data(false).localizedFiatPrice).toBe("$4.99")
		ExpectFunction(list[3].data(false)).toBe(nil)
	end)
	ItFunction("replaces the record on a refetch, dropping a field the new response leaves out", function()
		-- upvalues: Callback (upval), ProductInfoDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local Body = "{\"data\":[{\"universeId\":1,\"isForSale\":true,\"fiatPurchaseData\":{\"localizedFiatPrice\":\"$4.99\",\"basePriceId\":\"b\"}}]}"
		CallbackResult.respond(function()
			-- upvalues: Body (ref)
			return { ok = true, status = 200, body = Body, headers = {} }
		end)
		local GetResult = ProductInfoDataStoreModule.get()
		local _1AndFetch = GetResult.getAndFetch("1")
		CallbackResult.advance(10)
		ExpectFunction(_1AndFetch.data(false).localizedFiatPrice).toBe("$4.99")
		Body = "{\"data\":[{\"universeId\":1,\"isForSale\":true,\"productId\":5,\"price\":10,\"sellerId\":7}]}"
		GetResult.refetch("1")
		CallbackResult.advance(10)
		ExpectFunction(_1AndFetch.data(false)).toEqual({
			universeId = "1",
			isForSale = true,
			productId = 5,
			price = 10,
			sellerId = 7
		})
	end)
	ItFunction("sends 100 ids per request and skips a failed batch, keeping the others' records", function()
		-- upvalues: Callback (upval), ProductInfoDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy)
			local _, Replaced2 = string.gsub(p1.url, ",", "")
			local _, Replaced2_1 = string.gsub(p1.url, "%%2C", "")
			table.insert(List, 1 + Replaced2 + Replaced2_1)
			
			return if string.find(p1.url, "universeIds=101", 1, true) then { ok = false, status = 500, body = "", headers = {} } else {
				ok = true,
				status = 200,
				body = "{\"data\":[{\"universeId\":1,\"isForSale\":true,\"productId\":5,\"price\":10,\"sellerId\":7}]}",
				headers = {}
			}
		end)
		local GetResult = ProductInfoDataStoreModule.get()
		local _1AndFetch = GetResult.getAndFetch("1")
		local AndFetch = nil
		
		for i = 2, 101 do
			AndFetch = GetResult.getAndFetch((tostring(i)))
		end
		CallbackResult.advance(10)
		table.sort(List)
		ExpectFunction(List).toEqual({ 1, 100 })
		ExpectFunction(_1AndFetch.data(false).productId).toBe(5)
		ExpectFunction(AndFetch.data(false)).toBe(nil)
	end)
end)