local Parent = script:FindFirstAncestor("RoseSideSheet").Parent
local HoldUntilTestEndModule = require(Parent.Dev.HostDev.holdUntilTestEnd)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FlyoutSidePanelFlagsModule = require(Parent.FlyoutSidePanel.FlyoutSidePanelFlags)
local RoseSideSheetViewModelModule = require(script.Parent.RoseSideSheetViewModel)
local NavigationStructureOfModule = require(Parent.AppShell.navigationStructureOf)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local Callback1 = HoldUntilTestEndModule(AfterEach)

local function _(p1)
	local List = {}
	
	for _, call in p1.calls do
		table.insert(List, call.method)
	end
	return List
end

local _ = function(p2): boolean
	for _, value in p2.rows(false) do
		if value.id == "debugSettings" then
			return true
		end
	end
	return false
end

DescribeFunction("RoseSideSheet ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), ExpectFunction (copy), RoseSideSheetViewModelModule (copy), NavigationStructureOfModule (copy), Callback1 (copy), FlyoutSidePanelFlagsModule (copy)
	ItFunction("shows the Debug row only while its flag is on and the app can open the route, and opens the page", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), RoseSideSheetViewModelModule (upval), NavigationStructureOfModule (upval), Callback1 (upval), FlyoutSidePanelFlagsModule (upval)
		local CallbackResult = Callback({})
		local Flag = false
		
		for _, value in RoseSideSheetViewModelModule({}).rows(false) do
			if value.id == "debugSettings" then
				Flag = true
				break
			end
		end
		ExpectFunction(Flag).toBe(false)
		NavigationStructureOfModule.register(CallbackResult, Callback1({
			canOpen = function(p3): boolean
				return p3 == "DebugSettings"
			end
		}))
		local RoseSideSheetViewModelModuleResult = RoseSideSheetViewModelModule({})
		local Flag1 = false
		
		for _, value1 in RoseSideSheetViewModelModuleResult.rows(false) do
			if value1.id == "debugSettings" then
				Flag1 = true
				break
			end
		end
		ExpectFunction(Flag1).toBe(FlyoutSidePanelFlagsModule.FFlagDebugEnableDebugSettings)
		RoseSideSheetViewModelModuleResult.onActivate("debugSettings")
		local List = {}
		
		for _, call in CallbackResult.calls do
			table.insert(List, call.method)
		end
		ExpectFunction(List).toEqual({ "navigate" })
	end)
	ItFunction("opens Charts in a window, or closes then opens it in a sheet or a dialog, and logs a stub without navigating", function()
		-- upvalues: Callback (upval), RoseSideSheetViewModelModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback({})
		local RoseSideSheetViewModelModuleResult = RoseSideSheetViewModelModule({})
		RoseSideSheetViewModelModuleResult.onActivate("chartsWindow")
		local List = {}
		
		for _, call in CallbackResult.calls do
			table.insert(List, call.method)
		end
		ExpectFunction(List).toEqual({ "navigate" })
		RoseSideSheetViewModelModuleResult.onActivate("chartsSheet")
		local List1 = {}
		
		for _, call1 in CallbackResult.calls do
			table.insert(List1, call1.method)
		end
		ExpectFunction(List1).toEqual({ "navigate", "goBack", "showSheet" })
		RoseSideSheetViewModelModuleResult.onActivate("chartsDialog")
		local List2 = {}
		
		for _, call2 in CallbackResult.calls do
			table.insert(List2, call2.method)
		end
		ExpectFunction(List2).toEqual({
			"navigate",
			"goBack",
			"showSheet",
			"goBack",
			"showDialog"
		})
		RoseSideSheetViewModelModuleResult.onActivate("people")
		local List3 = {}
		
		for _, call3 in CallbackResult.calls do
			table.insert(List3, call3.method)
		end
		ExpectFunction(#List3).toBe(5)
	end)
end)