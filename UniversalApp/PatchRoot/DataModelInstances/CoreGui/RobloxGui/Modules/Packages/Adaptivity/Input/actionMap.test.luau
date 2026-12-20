local Parent = script:FindFirstAncestor("Adaptivity").Parent
local ActionMapModule = require(script.Parent.actionMap)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)

local function _()
	-- upvalues: ActionMapModule (copy)
	local List = {}
	
	for action in ActionMapModule.actions do
		table.insert(List, action)
	end
	table.sort(List)
	
	return List
end

DescribeFunction("actionMap", function()
	-- upvalues: ItFunction (copy), ActionMapModule (copy), ExpectFunction (copy), Callback (copy)
	ItFunction("binds each key to one action", function()
		-- upvalues: ActionMapModule (upval), ExpectFunction (upval)
		local t = {}
		local List = {}
		local List1 = {}
		
		for action in ActionMapModule.actions do
			table.insert(List1, action)
		end
		table.sort(List1)
		
		for _, value in List1 do
			for _, binding in ActionMapModule.actions[value].bindings do
				local Entry = t[binding.keyCode]
				
				if Entry ~= nil and Entry ~= value then
					table.insert(List, `{binding.keyCode.Name}: {Entry}, {value}`)
				end
				t[binding.keyCode] = value
			end
		end
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("builds an event map from every action's keys, logging nothing", function()
		-- upvalues: Callback (upval), ActionMapModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local List = {}
		
		for action in ActionMapModule.actions do
			table.insert(List, action)
		end
		table.sort(List)
		local EventMapResult = ActionMapModule.eventMap(List)
		local Count = 0
		
		for _, value in List do
			for _, binding in ActionMapModule.actions[value].bindings do
				ExpectFunction(EventMapResult[binding.keyCode]).toBe(value)
				Count += 1
			end
		end
		for _ in EventMapResult do
			Count -= 1
		end
		ExpectFunction(Count).toBe(0)
		ExpectFunction(CallbackResult.recorded.logs).toEqual({})
		ExpectFunction(table.isfrozen(EventMapResult)).toBe(true)
	end)
	ItFunction("lists an action's keys per device, each key's device its binding's", function()
		-- upvalues: ActionMapModule (upval), ExpectFunction (upval)
		local List = {}
		
		for action in ActionMapModule.actions do
			table.insert(List, action)
		end
		table.sort(List)
		
		for _, value in List do
			local BindingsResult = ActionMapModule.bindings(value)
			ExpectFunction(#BindingsResult).toBe(#ActionMapModule.actions[value].bindings)
			
			for _, value1 in { "Keyboard", "Gamepad" } do
				for _, value2 in ActionMapModule.bindings(value, value1) do
					ExpectFunction(ActionMapModule.deviceOf(value2)).toBe(value1)
					ExpectFunction(table.find(BindingsResult, value2)).never.toBeNil()
				end
			end
		end
	end)
	ItFunction("completes every hold after its intent", function()
		-- upvalues: ActionMapModule (upval), ExpectFunction (upval)
		local List = {}
		
		for action in ActionMapModule.actions do
			table.insert(List, action)
		end
		table.sort(List)
		
		for _, value in List do
			local HoldOfResult = ActionMapModule.holdOf(value)
			
			if HoldOfResult ~= nil then
				ExpectFunction(HoldOfResult.intentSec >= 0).toBe(true)
				ExpectFunction(HoldOfResult.intentSec < HoldOfResult.holdSec).toBe(true)
			end
		end
	end)
end)