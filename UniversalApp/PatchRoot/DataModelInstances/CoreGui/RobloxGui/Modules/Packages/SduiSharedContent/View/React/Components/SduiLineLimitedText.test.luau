local Components = script:FindFirstAncestor("Components")
local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local SduiLineLimitedTextModule = require(Components.SduiLineLimitedText)

local function render(Element)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, { Subject = Element }))
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function _(p1)
	-- upvalues: render (copy), TypedReactModule (copy), SduiLineLimitedTextModule (copy)
	return render(TypedReactModule.createElement(SduiLineLimitedTextModule, p1)).getByText("Hello")
end

DescribeFunction("SduiLineLimitedText", function()
	-- upvalues: ItFunction (copy), render (copy), TypedReactModule (copy), SduiLineLimitedTextModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep the given width and grow its fixed height with maxLines", function()
		-- upvalues: render (upval), TypedReactModule (upval), SduiLineLimitedTextModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local HelloByText = render(TypedReactModule.createElement(SduiLineLimitedTextModule, { text = "Hello", size = UDim2.new(0, 120, 0, 0) })).getByText("Hello")
		local Size = HelloByText.Size
		local TextWrapped = HelloByText.TextWrapped
		ReactTestingLibraryModule.cleanup()
		local HelloByText1 = render(TypedReactModule.createElement(SduiLineLimitedTextModule, {
			text = "Hello",
			maxLines = 3,
			size = UDim2.new(0, 120, 0, 0)
		})).getByText("Hello")
		ExpectFunction(Size.X).toEqual(UDim.new(0, 120))
		ExpectFunction(HelloByText1.Size.X).toEqual(UDim.new(0, 120))
		ExpectFunction(HelloByText1.Size.Y.Offset).toBeGreaterThan(Size.Y.Offset * 2)
		ExpectFunction(TextWrapped).toBe(false)
		ExpectFunction(HelloByText1.TextWrapped).toBe(true)
	end)
end)