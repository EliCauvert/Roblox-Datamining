local Parent = script:FindFirstAncestor("AppFocus").Parent
local CreateFakeUserInputServiceModule = require(Parent.Dev.AdaptivityDev.createFakeUserInputService)
local CreateInputStoreModule = require(Parent.Adaptivity.Input.createInputStore)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CaptureFocusOnMountModule = require(script.Parent.captureFocusOnMount)
local CreateTypingGateModule = require(script.Parent.createTypingGate)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local GetServiceFunction = game.GetService
local Services = {}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), Services (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: Services (upval), GetServiceFunction (upval)
		local Service = Services[p1]
		
		return if Service == nil then GetServiceFunction(game, p1) else Service
	end)
end)
AfterEachFunction(function()
	-- upvalues: Services (ref)
	Services = {}
end)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function _()
	-- upvalues: Callback (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), CreateTypingGateModule (copy)
	Callback()
	local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
	Services = FakeUserInputServiceModule.services
	local InputStoreModule = CreateInputStoreModule()
	
	return FakeUserInputServiceModule, InputStoreModule, CreateTypingGateModule(InputStoreModule)
end

DescribeFunction("createTypingGate", function()
	-- upvalues: ItFunction (copy), Callback (copy), CreateFakeUserInputServiceModule (copy), Services (ref), CreateInputStoreModule (copy), CreateTypingGateModule (copy), ExpectFunction (copy), CaptureFocusOnMountModule (copy)
	ItFunction("follows text box focus and release", function()
		-- upvalues: Callback (upval), CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), CreateTypingGateModule (upval), ExpectFunction (upval)
		Callback()
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		local TypingGateModule = CreateTypingGateModule(InputStoreModule)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(false)
		FakeUserInputServiceModule.textBox(true)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(true)
		FakeUserInputServiceModule.textBox(false)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(false)
		TypingGateModule.destroy()
		InputStoreModule.destroy()
	end)
	ItFunction("stays true until the Escape or ButtonB (on any gamepad) that released the text box is let go", function()
		-- upvalues: Callback (upval), CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), CreateTypingGateModule (upval), ExpectFunction (upval)
		Callback()
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		local TypingGateModule = CreateTypingGateModule(InputStoreModule)
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad1, {})
		FakeUserInputServiceModule.connectGamepad(Enum.UserInputType.Gamepad2, {})
		
		for _, value in {
			{ gamepad = nil, keyCode = Enum.KeyCode.Escape },
			{
				keyCode = Enum.KeyCode.ButtonB,
				gamepad = Enum.UserInputType.Gamepad1
			},
			{
				keyCode = Enum.KeyCode.ButtonB,
				gamepad = Enum.UserInputType.Gamepad2
			}
		} do
			local KeyCode = value.keyCode
			FakeUserInputServiceModule.textBox(true)
			FakeUserInputServiceModule.keyDown(KeyCode, value.gamepad)
			FakeUserInputServiceModule.textBox(false)
			ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(true)
			FakeUserInputServiceModule.keyUp(Enum.KeyCode.Return)
			ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(true)
			FakeUserInputServiceModule.keyUp(KeyCode, value.gamepad)
			ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(false)
		end
		TypingGateModule.destroy()
		InputStoreModule.destroy()
	end)
	ItFunction("swallows Back for a text box focused later, not for one captured on mount", function()
		-- upvalues: Callback (upval), CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), CreateTypingGateModule (upval), ExpectFunction (upval), CaptureFocusOnMountModule (upval)
		Callback()
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		local FakeUserInputServiceModule1 = FakeUserInputServiceModule
		local TypingGateModule = CreateTypingGateModule(InputStoreModule)
		local TextBox = nil
		
		function FakeUserInputServiceModule1.userInput.GetFocusedTextBox()
			-- upvalues: TextBox (ref)
			return TextBox
		end
		
		local TextBox1 = Instance.new("TextBox")
		TextBox = TextBox1
		FakeUserInputServiceModule1.textBox(true, TextBox1)
		ExpectFunction(TypingGateModule.getTextBoxBlocksBack(false)).toBe(true)
		TextBox = nil
		FakeUserInputServiceModule1.textBox(false, TextBox1)
		ExpectFunction(TypingGateModule.getTextBoxBlocksBack(false)).toBe(false)
		local TextBox2 = Instance.new("TextBox")
		TextBox = TextBox2
		CaptureFocusOnMountModule.captureFocusOnMount(TextBox2)
		FakeUserInputServiceModule1.textBox(true, TextBox2)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(true)
		ExpectFunction(TypingGateModule.getTextBoxBlocksBack(false)).toBe(false)
		TextBox = nil
		FakeUserInputServiceModule1.keyDown(Enum.KeyCode.Escape)
		FakeUserInputServiceModule1.textBox(false, TextBox2)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(true)
		ExpectFunction(TypingGateModule.getTextBoxBlocksBack(false)).toBe(false)
		FakeUserInputServiceModule1.keyUp(Enum.KeyCode.Escape)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(false)
		ExpectFunction(CaptureFocusOnMountModule.isCapturedOnMount(TextBox2)).toBe(false)
		TextBox = TextBox2
		FakeUserInputServiceModule1.textBox(true, TextBox2)
		ExpectFunction(TypingGateModule.getTextBoxBlocksBack(false)).toBe(true)
		TypingGateModule.destroy()
		InputStoreModule.destroy()
	end)
	ItFunction("keeps a captured box captured when late focus events for an earlier box arrive", function()
		-- upvalues: Callback (upval), CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), CreateTypingGateModule (upval), CaptureFocusOnMountModule (upval), ExpectFunction (upval)
		Callback()
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		local TypingGateModule = CreateTypingGateModule(InputStoreModule)
		local TextBox = Instance.new("TextBox")
		local TextBox1 = Instance.new("TextBox")
		FakeUserInputServiceModule.lateDelivery(true)
		FakeUserInputServiceModule.textBox(true, TextBox)
		FakeUserInputServiceModule.textBox(false, TextBox)
		CaptureFocusOnMountModule.captureFocusOnMount(TextBox1)
		FakeUserInputServiceModule.captureFocus(TextBox1)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(true)
		ExpectFunction(TypingGateModule.getTextBoxBlocksBack(false)).toBe(false)
		ExpectFunction(CaptureFocusOnMountModule.isCapturedOnMount(TextBox1)).toBe(true)
		FakeUserInputServiceModule.lateDelivery(false)
		FakeUserInputServiceModule.textBox(false, TextBox1)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(false)
		TypingGateModule.destroy()
		InputStoreModule.destroy()
	end)
	ItFunction("stays focused when the captured box's late release arrives after focus moved to another box", function()
		-- upvalues: Callback (upval), CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), CreateTypingGateModule (upval), CaptureFocusOnMountModule (upval), ExpectFunction (upval)
		Callback()
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		local InputStoreModule = CreateInputStoreModule()
		local TypingGateModule = CreateTypingGateModule(InputStoreModule)
		local TextBox = Instance.new("TextBox")
		local TextBox1 = Instance.new("TextBox")
		CaptureFocusOnMountModule.captureFocusOnMount(TextBox)
		FakeUserInputServiceModule.captureFocus(TextBox)
		FakeUserInputServiceModule.lateDelivery(true)
		FakeUserInputServiceModule.textBox(false, TextBox)
		FakeUserInputServiceModule.captureFocus(TextBox1)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(true)
		ExpectFunction(TypingGateModule.getTextBoxBlocksBack(false)).toBe(true)
		TypingGateModule.destroy()
		InputStoreModule.destroy()
	end)
	ItFunction("is true when built while a text box has focus", function()
		-- upvalues: Callback (upval), CreateFakeUserInputServiceModule (upval), Services (upval), CreateInputStoreModule (upval), CreateTypingGateModule (upval), ExpectFunction (upval)
		Callback()
		local FakeUserInputServiceModule = CreateFakeUserInputServiceModule(Enum.UserInputType.None)
		Services = FakeUserInputServiceModule.services
		
		function FakeUserInputServiceModule.userInput.GetFocusedTextBox()
			return Instance.new("TextBox")
		end
		
		local InputStoreModule = CreateInputStoreModule()
		local TypingGateModule = CreateTypingGateModule(InputStoreModule)
		ExpectFunction(TypingGateModule.getTextBoxFocused(false)).toBe(true)
		TypingGateModule.destroy()
		InputStoreModule.destroy()
	end)
end)