local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local Lax = nil
local GetService = nil
BeforeAllFunction(function()
	-- upvalues: GetService (ref), Jest (copy), Lax (ref)
	local GetServiceFunction = game.GetService
	GetService = Jest.spyOn(game, "GetService")
	GetService.mockImplementation(function(p1, p2)
		-- upvalues: Lax (upval), GetServiceFunction (copy)
		return if p2 == "PopLatencyService" then Lax else GetServiceFunction(p1, p2)
	end)
end)
AfterAllFunction(function()
	-- upvalues: GetService (ref)
	GetService:mockRestore()
end)

local function fakeService(ForcedPop, p1)
	local ForcedPop1 = ForcedPop
	
	return {
		SetForcedPop = function(_, Value)
			-- upvalues: p1 (copy), ForcedPop1 (ref)
			if p1 then
				ForcedPop1 = Value
				
				return
			else
				error("rejected")
			end
		end,
		GetForcedPop = function()
			-- upvalues: ForcedPop1 (ref)
			return ForcedPop1
		end,
		GetSnapshot = function()
			return { { popCode = "a", rttMs = 5 } }
		end
	}
end

local function _()
	-- upvalues: Callback (copy), GamePlayButton (copy)
	Callback()
	
	return require(GamePlayButton.Generated.StateStores.PopForcePickerStateStore).get()
end

DescribeFunction("PopForcePicker store", function()
	-- upvalues: ItFunction (copy), Lax (ref), Callback (copy), GamePlayButton (copy), ExpectFunction (copy), fakeService (copy)
	ItFunction("SHOULD be unsupported without the service or without SetForcedPop", function()
		-- upvalues: Lax (upval), Callback (upval), GamePlayButton (upval), ExpectFunction (upval)
		Lax = nil
		Callback()
		local GetResult = require(GamePlayButton.Generated.StateStores.PopForcePickerStateStore).get()
		GetResult.refresh()
		ExpectFunction(GetResult.getSupported(false)).toBe(false)
		Lax = {
			GetForcedPop = function(): string
				return ""
			end
		}
		GetResult.refresh()
		ExpectFunction(GetResult.getSupported(false)).toBe(false)
		ExpectFunction(GetResult.getSnapshot()).toBeNil()
	end)
	ItFunction("SHOULD report the engine's pin and return true only for an accepted write", function()
		-- upvalues: Lax (upval), fakeService (upval), Callback (upval), GamePlayButton (upval), ExpectFunction (upval)
		Lax = fakeService("lax", true)
		Callback()
		local GetResult = require(GamePlayButton.Generated.StateStores.PopForcePickerStateStore).get()
		GetResult.refresh()
		ExpectFunction(GetResult.getSupported(false)).toBe(true)
		ExpectFunction(GetResult.getSelection(false)).toBe("lax")
		ExpectFunction(GetResult.select("ams")).toBe(true)
		ExpectFunction(GetResult.getSelection(false)).toBe("ams")
		ExpectFunction(#GetResult.getSnapshot()).toBe(1)
	end)
	ItFunction("SHOULD reread the engine and return false for a rejected write", function()
		-- upvalues: Lax (upval), fakeService (upval), Callback (upval), GamePlayButton (upval), ExpectFunction (upval)
		Lax = fakeService("lax", false)
		Callback()
		local GetResult = require(GamePlayButton.Generated.StateStores.PopForcePickerStateStore).get()
		ExpectFunction(GetResult.select("ams")).toBe(false)
		ExpectFunction(GetResult.getSelection(false)).toBe("lax")
	end)
end)