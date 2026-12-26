-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local _ = require(script.BuyRobuxStoreTypes)
local CreateBuyRobuxStoreModule = require(script.createBuyRobuxStore)

return {
	createBuyRobuxStore = CreateBuyRobuxStoreModule,
	getOneTimeProductStore = SignalsModule.createComputed(function()
		-- upvalues: CreateBuyRobuxStoreModule (copy)
		return CreateBuyRobuxStoreModule()
	end),
	getSubscriptionProductStore = SignalsModule.createComputed(function()
		-- upvalues: CreateBuyRobuxStoreModule (copy)
		return CreateBuyRobuxStoreModule()
	end),
	getPendingTransferStore = SignalsModule.createComputed(function()
		-- upvalues: CreateBuyRobuxStoreModule (copy)
		return CreateBuyRobuxStoreModule()
	end),
	getBonusItemStore = SignalsModule.createComputed(function()
		-- upvalues: CreateBuyRobuxStoreModule (copy)
		return CreateBuyRobuxStoreModule()
	end)
}