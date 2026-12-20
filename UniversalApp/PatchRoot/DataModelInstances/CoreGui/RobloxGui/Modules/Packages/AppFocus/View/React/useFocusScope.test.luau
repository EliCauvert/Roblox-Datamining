local Parent = script:FindFirstAncestor("AppFocus").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local UseFocusScopeModule = require(script.Parent.useFocusScope)
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for i = #List, 1, -1 do
		List[i]()
	end
	table.clear(List)
end)

local function Scoped(p1)
	-- upvalues: TypedReactModule (copy), UseFocusScopeModule (copy)
	local UseRefResult = TypedReactModule.useRef(nil)
	p1.onFocus((UseFocusScopeModule(UseRefResult, { isModal = false, autoFocus = false })))
	
	return TypedReactModule.createElement("Frame", { ref = UseRefResult, Size = UDim2.fromOffset(100, 100) }, {
		Inner = TypedReactModule.createElement("TextButton", { ref = p1.innerRef, Size = UDim2.fromOffset(10, 10) })
	})
end

ItFunction("returns focus to the origin when the scope unmounts holding the selection", function()
	-- upvalues: Callback (copy), CoreGui (copy), List (copy), GuiService (copy), DeliverSignalsModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), Scoped (copy), ExpectFunction (copy)
	Callback()
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = CoreGui
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.fromOffset(10, 10)
	Button.Parent = ScreenGui
	GuiService.SelectedCoreObject = Button
	DeliverSignalsModule()
	local Callback1: (any) -> () = nil
	local v1 = nil
	local Folder = Instance.new("Folder")
	Folder.Parent = ScreenGui
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(Scoped, {
		onFocus = function(p1)
			-- upvalues: Callback1 (ref)
			Callback1 = p1
		end,
		innerRef = function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
		end
	}), { container = Folder })
	DeliverSignalsModule()
	local v2 = v1
	Callback1(v2)
	DeliverSignalsModule()
	ExpectFunction(GuiService.SelectedCoreObject).toBe(v2)
	RenderResult.unmount()
	DeliverSignalsModule()
	ExpectFunction(GuiService.SelectedCoreObject).toBe(Button)
end)