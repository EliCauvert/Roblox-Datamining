local Parent = script:FindFirstAncestor("MockNotification").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Tbl = {}
JestGlobalsModule.jest.mock(script.Parent.publishDisplayMessage, function()
	-- upvalues: Tbl (copy)
	return function(p1)
		-- upvalues: Tbl (upval)
		table.insert(Tbl, p1)
	end
end)
local MockNotificationViewModelModule = require(script.Parent.MockNotificationViewModel)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local List = {}
JestGlobalsModule.afterEach(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function _()
	-- upvalues: Callback (copy), Tbl (copy), CreateViewModelParentModule (copy), List (copy), MockNotificationViewModelModule (copy)
	Callback()
	table.clear(Tbl)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
	table.insert(List, ViewModelParentModule2)
	
	return MockNotificationViewModelModule(ViewModelParentModule)
end

DescribeFunction("MockNotification ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), Tbl (copy), CreateViewModelParentModule (copy), List (copy), MockNotificationViewModelModule (copy), ExpectFunction (copy)
	ItFunction("Show Notification publishes one display message", function()
		-- upvalues: Callback (upval), Tbl (upval), CreateViewModelParentModule (upval), List (upval), MockNotificationViewModelModule (upval), ExpectFunction (upval)
		Callback()
		table.clear(Tbl)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		MockNotificationViewModelModule(ViewModelParentModule).onShowNotification()
		ExpectFunction(#Tbl).toBe(1)
		ExpectFunction(Tbl[1].content.states.initial.visualItems[1].textBody.title.text).toBe("this is a title")
	end)
	ItFunction("Show two publishes two messages with different ids", function()
		-- upvalues: Callback (upval), Tbl (upval), CreateViewModelParentModule (upval), List (upval), MockNotificationViewModelModule (upval), ExpectFunction (upval)
		Callback()
		table.clear(Tbl)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		MockNotificationViewModelModule(ViewModelParentModule).onShowTwo()
		ExpectFunction(#Tbl).toBe(2)
		ExpectFunction(Tbl[1].content.id).never.toBe(Tbl[2].content.id)
	end)
	ItFunction("Show with actions: a Growth button and a Dismiss button with the dismiss action", function()
		-- upvalues: Callback (upval), Tbl (upval), CreateViewModelParentModule (upval), List (upval), MockNotificationViewModelModule (upval), ExpectFunction (upval)
		Callback()
		table.clear(Tbl)
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		table.insert(List, ViewModelParentModule2)
		MockNotificationViewModelModule(ViewModelParentModule).onShowWithActions()
		local VisualItems = Tbl[1].content.states.initial.visualItems
		ExpectFunction(VisualItems[2].button.buttonStyle).toBe("Growth")
		ExpectFunction(VisualItems[3].button.label.text).toBe("Dismiss")
		ExpectFunction(VisualItems[3].button.actions).toEqual({ { actionType = "dismiss" } })
	end)
end)