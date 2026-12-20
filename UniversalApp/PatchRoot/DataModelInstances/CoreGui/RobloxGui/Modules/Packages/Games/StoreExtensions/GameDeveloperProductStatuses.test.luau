local Games = script:FindFirstAncestor("Games")
local Parent = Games.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local GameDeveloperProductDataStoreModule = require(Games.Generated.DataStores.GameDeveloperProductDataStore)
local GameDeveloperProductStatusesDataStoreModule = require(Games.Generated.DataStores.GameDeveloperProductStatusesDataStore)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function _(p1): string
	return `\{"receipt":"r","actionArgs":[\{"Key":"productId","Value":{p1}}]}`
end

DescribeFunction("GameDeveloperProductStatuses fetchStatuses", function()
	-- upvalues: ItFunction (copy), Callback (copy), GameDeveloperProductDataStoreModule (copy), GameDeveloperProductStatusesDataStoreModule (copy), ExpectFunction (copy)
	ItFunction("writes pending counts into the products and resets the ones that cleared", function()
		-- upvalues: Callback (upval), GameDeveloperProductDataStoreModule (upval), GameDeveloperProductStatusesDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		local List = {}
		local Text: string = `[{`\{"receipt":"r","actionArgs":[\{"Key":"productId","Value":{1}}]}`},{`\{"receipt":"r","actionArgs":[\{"Key":"productId","Value":{1}}]}`},{`\{"receipt":"r","actionArgs":[\{"Key":"productId","Value":{2}}]}`}]`
		CallbackResult.respond(function(p1)
			-- upvalues: List (copy), Text (ref)
			table.insert(List, p1.url)
			
			return { ok = true, status = 200, body = Text, headers = {} }
		end)
		local GetResult = GameDeveloperProductDataStoreModule.get()
		GetResult.updateMany({ ["1"] = { id = "1", name = "Gems" } })
		GameDeveloperProductStatusesDataStoreModule.get().fetchStatuses("8", "99")
		CallbackResult.advance(0)
		ExpectFunction(List).toEqual({
			"https://apis.roblox.com/game-transactions/v1/receipts?locationType=ExperienceDetailPage&placeId=99&playerId=8&status=pending"
		})
		ExpectFunction(GetResult.get("1").data(false)).toEqual({ id = "1", name = "Gems", pendingReceiptCount = 2 })
		ExpectFunction(GetResult.get("2").data(false)).toEqual({ pendingReceiptCount = 1 })
		Text = `[{`\{"receipt":"r","actionArgs":[\{"Key":"productId","Value":{2}}]}`}]`
		GameDeveloperProductStatusesDataStoreModule.get().fetchStatuses("8", "99")
		CallbackResult.advance(0)
		ExpectFunction(GetResult.get("1").data(false)).toEqual({ id = "1", name = "Gems", pendingReceiptCount = 0 })
		ExpectFunction(GetResult.get("2").data(false)).toEqual({ pendingReceiptCount = 1 })
	end)
	ItFunction("writes nothing into the products for a response that arrives after the user changed", function()
		-- upvalues: Callback (upval), GameDeveloperProductDataStoreModule (upval), GameDeveloperProductStatusesDataStoreModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		CallbackResult.respond(function()
			return {
				ok = true,
				status = 200,
				body = `[{`\{"receipt":"r","actionArgs":[\{"Key":"productId","Value":{1}}]}`}]`,
				headers = {}
			}
		end)
		local GetResult = GameDeveloperProductDataStoreModule.get()
		local HoldResult: () -> () = CallbackResult.hold()
		GameDeveloperProductStatusesDataStoreModule.get().fetchStatuses("8", "99")
		CallbackResult.advance(0)
		CallbackResult.set.userId(2)
		HoldResult()
		CallbackResult.advance(0)
		ExpectFunction(GetResult.get("1").data(false)).toBeNil()
	end)
end)