local Parent = script:FindFirstAncestor("Localization").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local UseTextModule = require(script.Parent.useText)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)

local function Text()
	-- upvalues: UseTextModule (copy), TypedReactModule (copy)
	return TypedReactModule.createElement("TextLabel", { Text = UseTextModule("Test.Key") })
end

DescribeFunction("useText", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), Callback (copy), GetLocalizationStoreFunction (copy), TypedReactModule (copy), Text (copy), ExpectFunction (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("re-renders when a source is replaced after the first read", function()
		-- upvalues: Callback (upval), GetLocalizationStoreFunction (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), Text (upval), ExpectFunction (upval)
		Callback()
		local LocalizationStore = GetLocalizationStoreFunction()
		LocalizationStore.registerSource("pages", function()
			return { ["Test.Key"] = "first" }
		end)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(Text))
		ExpectFunction(RenderResult.queryByText("first")).never.toBeNil()
		ReactTestingLibraryModule.act(function()
			-- upvalues: LocalizationStore (copy)
			LocalizationStore.registerSource("pages", function()
				return { ["Test.Key"] = "second" }
			end)
		end)
		ExpectFunction(RenderResult.queryByText("second")).never.toBeNil()
	end)
end)