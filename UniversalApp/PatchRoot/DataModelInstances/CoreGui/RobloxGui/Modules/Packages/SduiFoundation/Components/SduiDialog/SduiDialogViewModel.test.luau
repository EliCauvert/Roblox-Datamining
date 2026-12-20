local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local DialogContentModule = require(Parent.AppShell.dialogContent)
local SignalsModule = require(Parent.Signals)
local SduiDialogModule = require(Components.SduiDialog)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback({})
end)

local function create(p1)
	-- upvalues: CreateViewModelParentModule (copy), SduiDialogModule (copy), SignalsModule (copy)
	local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule({ entryKey = "entry-1" })
	
	return ViewModelParentModule.createChild(SduiDialogModule.definition, (SignalsModule.createSignal(p1)))(false), ViewModelParentModule2
end

ItFunction("SHOULD keep an image style that sets only the transparency", function()
	-- upvalues: create (copy), DialogContentModule (copy), ExpectFunction (copy)
	local _, CreateResult2 = create({
		image = "rbxassetid://7",
		imageStyle = { Transparency = 0.5 }
	})
	local Entry1 = DialogContentModule.contentOf("entry-1", false)
	ExpectFunction(Entry1.media.style.Color3).toBeNil()
	ExpectFunction(Entry1.media.style.Transparency).toBe(0.5)
	CreateResult2()
end)
ItFunction("SHOULD hold the title, size, media and the two buttons in order", function()
	-- upvalues: create (copy), DialogContentModule (copy), ExpectFunction (copy)
	local List = {}
	local CreateResult, CreateResult2 = create({
		size = "Large",
		titleText = "Leave?",
		image = "rbxassetid://7",
		actionsLabel = "Choose",
		primaryButtonText = "Go",
		primaryButtonInputDelay = 2,
		secondaryButtonText = "Stay",
		imageStyle = { Color3 = Color3.new(1, 0, 0) },
		primaryButtonAction = function()
			-- upvalues: List (copy)
			table.insert(List, "primary")
		end,
		primaryButtonSideEffectAction = function()
			-- upvalues: List (copy)
			table.insert(List, "primarySide")
		end,
		secondaryButtonAction = function()
			-- upvalues: List (copy)
			table.insert(List, "secondary")
		end
	})
	local Entry1 = DialogContentModule.contentOf("entry-1", false)
	ExpectFunction(CreateResult).never.toBeNil()
	ExpectFunction(Entry1.size).toBe("Large")
	ExpectFunction(Entry1.title).toBe("Leave?")
	ExpectFunction(Entry1.media.image).toBe("rbxassetid://7")
	ExpectFunction(Entry1.media.aspectRatio).toBeCloseTo(1.7777777777777777, 5)
	ExpectFunction(Entry1.media.style.Color3).toEqual(Color3.new(1, 0, 0))
	ExpectFunction(Entry1.actionsLabel).toBe("Choose")
	ExpectFunction(Entry1.actionsOrientation).toBe("Horizontal")
	ExpectFunction(#Entry1.actions).toBe(2)
	ExpectFunction(Entry1.actions[1].testId).toBe("--sdui-dialog-primary-button")
	ExpectFunction(Entry1.actions[1].variant).toBe("Emphasis")
	ExpectFunction(Entry1.actions[1].text).toBe("Go")
	ExpectFunction(Entry1.actions[1].inputDelay).toBe(2)
	ExpectFunction(Entry1.actions[2].testId).toBe("--sdui-dialog-secondary-button")
	ExpectFunction(Entry1.actions[2].variant).toBe("Standard")
	Entry1.actions[1].onActivated()
	Entry1.actions[2].onActivated()
	ExpectFunction(List).toEqual({ "primary", "primarySide", "secondary" })
	CreateResult2()
	ExpectFunction(DialogContentModule.contentOf("entry-1", false)).toBeNil()
end)
ItFunction("SHOULD keep a set image height without the default aspect ratio, and draw no actions without buttons", function()
	-- upvalues: create (copy), DialogContentModule (copy), ExpectFunction (copy)
	local _, CreateResult2 = create({
		image = "rbxassetid://7",
		bodyText = "Hi",
		imageHeight = UDim.new(0, 120)
	})
	local Entry1 = DialogContentModule.contentOf("entry-1", false)
	ExpectFunction(Entry1.media.aspectRatio).toBeNil()
	ExpectFunction(Entry1.media.height).toEqual(UDim.new(0, 120))
	ExpectFunction(Entry1.actions).toBeNil()
	CreateResult2()
end)
ItFunction("SHOULD show the body node, else the body text", function()
	-- upvalues: create (copy), ExpectFunction (copy)
	local BodyComponent = { id = "body" }
	local CreateResult, CreateResult2 = create({ bodyText = "Text", bodyComponent = BodyComponent })
	ExpectFunction(CreateResult.bodyNode(false)).toBe(BodyComponent)
	CreateResult2()
	local CreateResult1, CreateResult2_1 = create({ bodyText = "Text" })
	ExpectFunction(CreateResult1.bodyNode(false)).toBeNil()
	ExpectFunction(CreateResult1.bodyText(false)).toBe("Text")
	CreateResult2_1()
end)