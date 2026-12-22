local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local JestGlobalsModule = require(RobloxAppHost.Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreateTestRobloxAppHostModule = require(RobloxAppHost.createTestRobloxAppHost)
local GetServiceFunction = game.GetService
local Flag = true
local Loading = Enum.AssetFetchStatus.Loading
local config = {
	GetAssetFetchStatus = function(_, _)
		-- upvalues: Flag (ref), Loading (ref)
		if Flag then
			error("fetch status unavailable")
		end
		return Loading
	end,
	GetAssetFetchStatusChangedSignal = function(_, _)
		return {
			Connect = function(_, _)
				return { Disconnect = function() end }
			end
		}
	end
}
local GetService = Jest.spyOn(game, "GetService")
GetService.mockImplementation(function(_, p1)
	-- upvalues: config (copy), GetServiceFunction (copy)
	return if p1 == "ContentProvider" then config else GetServiceFunction(game, p1)
end)
AfterAllFunction(function()
	-- upvalues: GetService (copy)
	GetService.mockRestore()
end)
local List = {}

local function _()
	-- upvalues: CreateTestRobloxAppHostModule (copy), List (copy)
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule()
	local List1 = {}
	
	function TestRobloxAppHostModule.analytics.reportError(p1, p2)
		-- upvalues: List1 (copy), List (upval)
		table.insert(List1, p1)
		table.insert(List, p2)
	end
	
	return TestRobloxAppHostModule, List1
end

ItFunction("reports a throwing engine call and returns a no-op cancel", function()
	-- upvalues: Flag (ref), CreateTestRobloxAppHostModule (copy), List (copy), Jest (copy), ExpectFunction (copy)
	Flag = true
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule()
	local List1 = {}
	
	function TestRobloxAppHostModule.analytics.reportError(p1, p2)
		-- upvalues: List1 (copy), List (upval)
		table.insert(List1, p1)
		table.insert(List, p2)
	end
	
	local FnResult = Jest.fn()
	TestRobloxAppHostModule.content.watchAssetFetchFailure("rbxassetid://1", FnResult)()
	ExpectFunction(#List1).toBe(1)
	ExpectFunction(FnResult).never.toHaveBeenCalled()
end)
ItFunction("calls onFailure once for an asset that had already failed", function()
	-- upvalues: Flag (ref), Loading (ref), CreateTestRobloxAppHostModule (copy), List (copy), Jest (copy), ExpectFunction (copy)
	Flag = false
	Loading = Enum.AssetFetchStatus.TimedOut
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule()
	local List1 = {}
	
	function TestRobloxAppHostModule.analytics.reportError(p1, p2)
		-- upvalues: List1 (copy), List (upval)
		table.insert(List1, p1)
		table.insert(List, p2)
	end
	
	local FnResult = Jest.fn()
	TestRobloxAppHostModule.content.watchAssetFetchFailure("rbxassetid://2", FnResult)
	ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	ExpectFunction(FnResult).toHaveBeenCalledWith("TimedOut")
	ExpectFunction(#List1).toBe(0)
end)
ItFunction("reports the asset without the access context getAuthorizedVideoUri appends", function()
	-- upvalues: Flag (ref), CreateTestRobloxAppHostModule (copy), List (copy), Jest (copy), ExpectFunction (copy)
	Flag = true
	local TestRobloxAppHostModule = CreateTestRobloxAppHostModule()
	local List1 = {}
	
	function TestRobloxAppHostModule.analytics.reportError(p1, p2)
		-- upvalues: List1 (copy), List (upval)
		table.insert(List1, p1)
		table.insert(List, p2)
	end
	
	TestRobloxAppHostModule.content.watchAssetFetchFailure("rbxassetid://3&accessContext=secret", (Jest.fn()))
	ExpectFunction(List[#List].uri).toBe("rbxassetid://3")
end)