local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local SendItemImpressionsModule = require(ServerConfiguredEvents.SendItemImpressions)

local function send()
	-- upvalues: SendItemImpressionsModule (copy)
	SendItemImpressionsModule.sendFromServerDrivenUi({ 1 }, {
		{ id = "a", itemPosition = 1, itemComponentType = "Tile" }
	}, {
		collectionId = 7,
		contentType = "Game",
		itemsPerRow = 0,
		collectionPosition = 1,
		totalNumberOfItems = 1,
		collectionComponentType = "Carousel"
	}, "Games", 7, "Game", 0, 1)
end

DescribeFunction("SendItemImpressions ArgCheck", function()
	-- upvalues: ItFunction (copy), Callback (copy), send (copy), DefaultHostFlagsModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD send with itemsPerRow 0 WHEN FFlagDebugLuaArgCheck is off", function()
		-- upvalues: Callback (upval), send (upval)
		local v1 = _G
		local TESTEZRUNNINGTEST = v1.__TESTEZ_RUNNING_TEST__
		v1.__TESTEZ_RUNNING_TEST__ = nil
		Callback()
		send()
		v1.__TESTEZ_RUNNING_TEST__ = TESTEZRUNNINGTEST
	end)
	ItFunction("SHOULD throw with itemsPerRow 0 WHEN FFlagDebugLuaArgCheck is on", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), send (upval)
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FFlagDebugLuaArgCheck = true
		Callback({ flags = DefaultHostFlagsModuleResult })
		ExpectFunction(send).toThrow()
	end)
end)