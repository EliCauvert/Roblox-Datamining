local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SduiTextIconRowModule = require(SduiSharedContent.View.React.Components.SduiTextIconRow)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function mountRows(p1, p2)
	-- upvalues: TypedReactModule (copy), CountNodesModule (copy), SduiTextIconRowModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	local config = { hosts = 0, components = 0, elements = 0 }
	local CreateElementFunction = TypedReactModule.createElement
	
	function TypedReactModule.createElement(FoundationProvider, ...)
		-- upvalues: config (copy), CreateElementFunction (copy)
		config.elements += 1
		
		if type(FoundationProvider) == "string" then
			config.hosts += 1
		else
			config.components += 1
		end
		return CreateElementFunction(FoundationProvider, ...)
	end
	
	TypedReactModule.createElement = CreateElementFunction
	
	return config, (CountNodesModule(function()
		-- upvalues: p1 (copy), TypedReactModule (upval), SduiTextIconRowModule (upval), p2 (copy), ReactTestingLibraryModule (upval), FoundationModule (upval)
		local Elements = {}
		
		for i = 1, p1 do
			Elements[`Row{i}`] = TypedReactModule.createElement(SduiTextIconRowModule, (table.clone(p2 or {})))
		end
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
	end))
end

local config = {
	text = "text",
	icon = "icons/status/games/rating_small",
	iconWidth = 16,
	gap = 4
}
DescribeFunction("SduiTextIconRow", function()
	-- upvalues: AfterEachFunction (copy), ReactTestingLibraryModule (copy), ItFunction (copy), mountRows (copy), config (copy), ExpectFunction (copy), TypedReactModule (copy), FoundationModule (copy), SduiTextIconRowModule (copy)
	AfterEachFunction(function()
		-- upvalues: ReactTestingLibraryModule (upval)
		ReactTestingLibraryModule.cleanup()
	end)
	ItFunction("SHOULD cost the same for every row: the slope from 1 to 3 rows equals the slope from 3 to 6", function()
		-- upvalues: mountRows (upval), config (upval), ExpectFunction (upval)
		mountRows(1, config)
		local MountRowsResult = mountRows(1, config)
		local MountRowsResult1 = mountRows(3, config)
		local MountRowsResult2 = mountRows(6, config)
		ExpectFunction((MountRowsResult1.elements - MountRowsResult.elements) / 2).toBe((MountRowsResult2.elements - MountRowsResult1.elements) / 3)
		ExpectFunction((MountRowsResult1.hosts - MountRowsResult.hosts) / 2).toBe((MountRowsResult2.hosts - MountRowsResult1.hosts) / 3)
	end)
	ItFunction("SHOULD add no reactive node per row", function()
		-- upvalues: mountRows (upval), config (upval), ExpectFunction (upval)
		mountRows(1, config)
		local _, MountRowsResult2 = mountRows(1, config)
		local _, MountRowsResult2_1 = mountRows(6, config)
		ExpectFunction(MountRowsResult2_1).toEqual(MountRowsResult2)
	end)
	ItFunction("SHOULD make a text with link markers rich text and a pressable row a button", function()
		-- upvalues: ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SduiTextIconRowModule (upval), ExpectFunction (upval)
		local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement(SduiTextIconRowModule, {
			text = "Read {linkStart}terms{linkEnd}",
			onActivated = function() end
		})))
		local SduiTextIconRowTextByTestId = RenderResult.getByTestId("--sdui-text-icon-row-text")
		ExpectFunction(SduiTextIconRowTextByTestId.RichText).toBe(true)
		ExpectFunction(SduiTextIconRowTextByTestId.Text).toBe("Read <u><b>terms</b></u>")
		ExpectFunction(RenderResult.getByTestId("--sdui-text-icon-row-button").ClassName).toBe("TextButton")
	end)
end)