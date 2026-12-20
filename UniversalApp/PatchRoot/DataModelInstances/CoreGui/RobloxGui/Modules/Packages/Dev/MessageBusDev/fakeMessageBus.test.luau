local Parent = script:FindFirstAncestor("MessageBusDev").Parent.Parent
local HttpService = game:GetService("HttpService")
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateFakeMessageBusModule = require(Parent.Dev.MessageBusDev.createFakeMessageBus)
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function realBus()
	return game:GetService("MessageBusService"), function()
		task.wait()
	end
end

local function fakeBus()
	-- upvalues: CreateFakeMessageBusModule (copy)
	local FakeMessageBusModule = CreateFakeMessageBusModule()
	
	return FakeMessageBusModule, FakeMessageBusModule.flush
end

local function _(MessageBusService)
	-- upvalues: HttpService (copy)
	return MessageBusService:GetMessageId("LuaAppsNextMessageBusContract", HttpService:GenerateGUID(false))
end

BeforeAllFunction(function()
	task.wait()
end)

for _, value in {
	{ name = "MessageBusService", make = realBus },
	{ name = "fake", make = fakeBus }
} do
	DescribeFunction(value.name, function()
		-- upvalues: ItFunction (copy), value (copy), ExpectFunction (copy), HttpService (copy)
		ItFunction("builds message ids as <domain>.<message>", function()
			-- upvalues: value (upval), ExpectFunction (upval)
			ExpectFunction(value.make():GetMessageId("ToastNotifications", "displayToastNotification")).toBe("ToastNotifications.displayToastNotification")
		end)
		ItFunction("delivers a Publish on the next frame, JSON round-tripped", function()
			-- upvalues: value (upval), HttpService (upval), ExpectFunction (upval)
			local MakeResult, MakeResult2 = value.make()
			local LuaAppsNextMessageBusContractMessageId = MakeResult:GetMessageId("LuaAppsNextMessageBusContract", HttpService:GenerateGUID(false))
			local List = {}
			local SubscribeResult = MakeResult:Subscribe(LuaAppsNextMessageBusContractMessageId, function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end, false, true)
			local config = {
				notificationId = "1234",
				timestamp = 1684188569014,
				list = { "a", "b" }
			}
			MakeResult:Publish(LuaAppsNextMessageBusContractMessageId, config)
			ExpectFunction(#List).toBe(0)
			MakeResult2()
			ExpectFunction(List).toEqual({ config })
			ExpectFunction(List[1]).never.toBe(config)
			SubscribeResult:Disconnect()
		end)
		ItFunction("replays a message published before subscribing to a sticky subscriber only", function()
			-- upvalues: value (upval), HttpService (upval), ExpectFunction (upval)
			local MakeResult, MakeResult2 = value.make()
			local LuaAppsNextMessageBusContractMessageId = MakeResult:GetMessageId("LuaAppsNextMessageBusContract", HttpService:GenerateGUID(false))
			local LuaAppsNextMessageBusContractMessageId1 = MakeResult:GetMessageId("LuaAppsNextMessageBusContract", HttpService:GenerateGUID(false))
			MakeResult:Publish(LuaAppsNextMessageBusContractMessageId, { value = 1 })
			MakeResult:Publish(LuaAppsNextMessageBusContractMessageId1, { value = 2 })
			local List = {}
			local SubscribeResult = MakeResult:Subscribe(LuaAppsNextMessageBusContractMessageId, function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end, false, true)
			local SubscribeResult1 = MakeResult:Subscribe(LuaAppsNextMessageBusContractMessageId1, function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end, false, false)
			MakeResult2()
			ExpectFunction(List).toEqual({ { value = 1 } })
			SubscribeResult:Disconnect()
			SubscribeResult1:Disconnect()
		end)
		ItFunction("consumes a delivered message, so a later sticky subscriber gets nothing", function()
			-- upvalues: value (upval), HttpService (upval), ExpectFunction (upval)
			local MakeResult, MakeResult2 = value.make()
			local LuaAppsNextMessageBusContractMessageId = MakeResult:GetMessageId("LuaAppsNextMessageBusContract", HttpService:GenerateGUID(false))
			local SubscribeResult = MakeResult:Subscribe(LuaAppsNextMessageBusContractMessageId, function() end, false, true)
			MakeResult:Publish(LuaAppsNextMessageBusContractMessageId, { value = 1 })
			MakeResult2()
			local List = {}
			local SubscribeResult1 = MakeResult:Subscribe(LuaAppsNextMessageBusContractMessageId, function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end, false, true)
			MakeResult2()
			ExpectFunction(List).toEqual({})
			SubscribeResult:Disconnect()
			SubscribeResult1:Disconnect()
		end)
		ItFunction("stops delivering after Disconnect", function()
			-- upvalues: value (upval), HttpService (upval), ExpectFunction (upval)
			local MakeResult, MakeResult2 = value.make()
			local LuaAppsNextMessageBusContractMessageId = MakeResult:GetMessageId("LuaAppsNextMessageBusContract", HttpService:GenerateGUID(false))
			local List = {}
			MakeResult:Subscribe(LuaAppsNextMessageBusContractMessageId, function(p1)
				-- upvalues: List (copy)
				table.insert(List, p1)
			end, false, true):Disconnect()
			MakeResult:Publish(LuaAppsNextMessageBusContractMessageId, { value = 1 })
			MakeResult2()
			ExpectFunction(List).toEqual({})
		end)
	end)
end