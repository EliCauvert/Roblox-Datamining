local React = script:FindFirstAncestor("React")
local Parent = React.Parent.Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local Callback1 = require(Parent.Dev.LayoutCoreDev.createClickWhenLaidOut)(ReactTestingLibraryModule.fireEvent)
local SduiListItemModule = require(React.Components.SduiListItem)

local function render(Element)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, { Subject = Element }))
end

AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
DescribeFunction("SduiListItem", function()
	-- upvalues: ItFunction (copy), render (copy), TypedReactModule (copy), SduiListItemModule (copy), ExpectFunction (copy), Jest (copy), Callback1 (copy), DescribeFunction (copy), BeforeEachFunction (copy), FoundationModule (copy), AfterEachFunction (copy)
	ItFunction("SHOULD draw the title, its metadata and the description", function()
		-- upvalues: render (upval), TypedReactModule (upval), SduiListItemModule (upval), ExpectFunction (upval)
		local RenderResult = render(TypedReactModule.createElement(SduiListItemModule, {
			title = "Debug",
			titleMetadata = "Beta",
			description = "Debug settings",
			leadingIcon = "Bug"
		}))
		ExpectFunction(RenderResult.queryByText("Debug")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Beta")).never.toBeNil()
		ExpectFunction(RenderResult.queryByText("Debug settings")).never.toBeNil()
	end)
	ItFunction("SHOULD run onActivated once when pressed", function()
		-- upvalues: Jest (upval), render (upval), TypedReactModule (upval), SduiListItemModule (upval), Callback1 (upval), ExpectFunction (upval)
		local FnResult = Jest.fn()
		Callback1(render(TypedReactModule.createElement(SduiListItemModule, { title = "Debug", onActivated = FnResult })).getByText("Debug"))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
	DescribeFunction("input", function()
		-- upvalues: BeforeEachFunction (upval), FoundationModule (upval), AfterEachFunction (upval), ItFunction (upval), render (upval), TypedReactModule (upval), SduiListItemModule (upval), ExpectFunction (upval), Jest (upval)
		local Entry = nil
		local Item = nil
		BeforeEachFunction(function()
			-- upvalues: Entry (ref), Item (ref), FoundationModule (upval)
			Entry = {}
			Item = FoundationModule.List.Item
			
			function FoundationModule.List.Item(p1)
				-- upvalues: Entry (upval)
				table.insert(Entry, p1.input)
				
				return nil
			end
		end)
		AfterEachFunction(function()
			-- upvalues: FoundationModule (upval), Item (ref)
			FoundationModule.List.Item = Item
		end)
		ItFunction("SHOULD hand Foundation the Chevron and None shorthands and a control named by a bare string", function()
			-- upvalues: render (upval), TypedReactModule (upval), SduiListItemModule (upval), ExpectFunction (upval), Entry (ref)
			render(TypedReactModule.createElement(SduiListItemModule, { title = "A", input = "Chevron" }))
			render(TypedReactModule.createElement(SduiListItemModule, { title = "B", input = "None" }))
			render(TypedReactModule.createElement(SduiListItemModule, { title = "C", input = "Toggle" }))
			render(TypedReactModule.createElement(SduiListItemModule, { title = "D", input = "Sparkle" }))
			ExpectFunction(Entry).toEqual({ "Chevron", "None", { type = "Toggle" } })
		end)
		ItFunction("SHOULD run a control's action with the isChecked override when Foundation activates it", function()
			-- upvalues: Jest (upval), render (upval), TypedReactModule (upval), SduiListItemModule (upval), Entry (ref), ExpectFunction (upval)
			local FnResult = Jest.fn()
			render(TypedReactModule.createElement(SduiListItemModule, {
				title = "Debug",
				input = {
					type = "Checkbox",
					isChecked = false,
					onActivated = FnResult
				}
			}))
			local Entry1 = Entry[1]
			ExpectFunction(Entry1.type).toBe("Checkbox")
			ExpectFunction(Entry1.isChecked).toBe(false)
			Entry1.onActivated(true)
			ExpectFunction(FnResult).toHaveBeenCalledWith(nil, nil, { isChecked = true })
		end)
		ItFunction("SHOULD draw no accessory for a control of an unknown type", function()
			-- upvalues: render (upval), TypedReactModule (upval), SduiListItemModule (upval), ExpectFunction (upval), Entry (ref)
			render(TypedReactModule.createElement(SduiListItemModule, { title = "Debug", input = { type = "Chevron" } }))
			ExpectFunction(Entry).toEqual({})
		end)
	end)
end)