local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local Service = {
	registerEventMap = Jest.fn(),
	deregisterEventMap = Jest.fn(),
	registerEventHandlers = Jest.fn(),
	deregisterEventHandlers = Jest.fn()
}
Jest.mock(Parent.AppFocus.createFocusManager, function()
	-- upvalues: Jest (copy), Parent (copy), Service (copy)
	local Copy = table.clone((Jest.requireActual(Parent.AppFocus.createFocusManager)))
	
	function Copy.getFocusManager()
		-- upvalues: Service (upval)
		return { service = Service }
	end
	
	return Copy
end)
local FocusNavActionsModule = require(Components.FocusNavActions)
DescribeFunction("FocusNavActions ViewModel", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateViewModelParentModule (copy), FocusNavActionsModule (copy), SignalsModule (copy), ExpectFunction (copy), Service (copy)
	ItFunction("SHOULD register its keys and events on the given object while attached and unregister on dispose", function()
		-- upvalues: Callback (upval), CreateViewModelParentModule (upval), FocusNavActionsModule (upval), SignalsModule (upval), ExpectFunction (upval), Service (upval)
		local Frame = Instance.new("Frame")
		local Keys = { [Enum.KeyCode.ButtonX] = "Details" }
		local Events = { Details = { handler = function() end } }
		Callback()
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({})
		ViewModelParentModule.createChild(FocusNavActionsModule.definition, (SignalsModule.createSignal({
			focusNavActions = { keys = Keys, events = Events },
			guiObject = Frame
		})))
		ExpectFunction(Service.registerEventMap).toHaveBeenCalledWith(Service, Frame, Keys)
		ExpectFunction(Service.registerEventHandlers).toHaveBeenCalledWith(Service, Frame, Events)
		ExpectFunction(Service.deregisterEventHandlers).never.toHaveBeenCalled()
		ViewModelParentModule2()
		ExpectFunction(Service.deregisterEventMap).toHaveBeenCalledWith(Service, Frame, Keys)
		ExpectFunction(Service.deregisterEventHandlers).toHaveBeenCalledWith(Service, Frame, Events)
	end)
end)