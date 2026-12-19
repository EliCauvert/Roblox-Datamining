local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local PopForcePickerModule = require(Components.PopForcePicker)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local Flag = true
local ForcedPop = ""
local GetService = nil
BeforeAllFunction(function()
	-- upvalues: GetService (ref), Jest (copy), Flag (ref), ForcedPop (ref)
	local GetServiceFunction = game.GetService
	GetService = Jest.spyOn(game, "GetService")
	GetService.mockImplementation(function(p1, p2)
		-- upvalues: GetServiceFunction (copy), Flag (upval), ForcedPop (upval)
		return if p2 == "PopLatencyService" then {
			SetForcedPop = function(_, Value)
				-- upvalues: Flag (upval), ForcedPop (upval)
				if Flag then
					ForcedPop = Value
					
					return
				else
					error("rejected")
				end
			end,
			GetForcedPop = function()
				-- upvalues: ForcedPop (upval)
				return ForcedPop
			end,
			GetSnapshot = function()
				local List = {}
				
				for i = 1, 7 do
					table.insert(List, { popCode = `p{i}`, rttMs = i })
				end
				return List
			end
		} else GetServiceFunction(p1, p2)
	end)
end)
AfterAllFunction(function()
	-- upvalues: GetService (ref)
	GetService:mockRestore()
end)
local Callback1 = nil
AfterEachFunction(function()
	-- upvalues: Callback1 (ref)
	if Callback1 then
		Callback1()
		Callback1 = nil
	end
end)

local function make(Viewport)
	-- upvalues: Callback (copy), CreateViewModelParentModule (copy), Callback1 (ref), PopForcePickerModule (copy)
	local _, CallbackResult2 = Callback(if Viewport then { viewport = Viewport } else nil)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	Callback1 = ViewModelParentModule2
	
	return ViewModelParentModule.createChild(PopForcePickerModule.definition, function()
		return {}
	end)(), CallbackResult2
end

DescribeFunction("PopForcePicker ViewModel", function()
	-- upvalues: ItFunction (copy), Flag (ref), ForcedPop (ref), make (copy), ExpectFunction (copy), GetStoreModule (copy)
	ItFunction("SHOULD read the snapshot on open and reset show-all and the error", function()
		-- upvalues: Flag (upval), ForcedPop (upval), make (upval), ExpectFunction (upval)
		Flag = false
		ForcedPop = ""
		local MakeResult = make()
		ExpectFunction(MakeResult.isSupported(false)).toBe(true)
		MakeResult.onOpenChanged(false)
		ExpectFunction(#MakeResult.rows(false)).toBe(5)
		ExpectFunction(MakeResult.hasMore(false)).toBe(true)
		MakeResult.onToggleShowAll()
		ExpectFunction(#MakeResult.rows(false)).toBe(7)
		ExpectFunction(MakeResult.onSelect("p2")).toBe(false)
		ExpectFunction(MakeResult.errorText(false)).toBe("Could not save this location. Try again.")
		MakeResult.onOpenChanged(false)
		ExpectFunction(MakeResult.shouldShowAll(false)).toBe(false)
		ExpectFunction(MakeResult.errorText(false)).toBeNil()
	end)
	ItFunction("SHOULD close on an accepted select", function()
		-- upvalues: Flag (upval), ForcedPop (upval), make (upval), ExpectFunction (upval)
		Flag = true
		ForcedPop = ""
		local MakeResult = make()
		ExpectFunction(MakeResult.onSelect("p2")).toBe(true)
		ExpectFunction(MakeResult.forcedPop(false)).toBe("p2")
	end)
	ItFunction("SHOULD cap the menu at the viewport less the Medium margin on each side (LayoutCore.menuMaxHeight)", function()
		-- upvalues: make (upval), GetStoreModule (upval), ExpectFunction (upval)
		local MakeResult, MakeResult2 = make(Vector2.new(1280, 720))
		local ScaledMedium = GetStoreModule().getTokens(false).Margin.Medium * 2
		ExpectFunction(MakeResult.maxHeight(false)).toBe(720 - ScaledMedium)
		MakeResult2.setViewportSize(Vector2.new(1000, 400))
		ExpectFunction(MakeResult.maxHeight(false)).toBe(400 - ScaledMedium)
	end)
end)