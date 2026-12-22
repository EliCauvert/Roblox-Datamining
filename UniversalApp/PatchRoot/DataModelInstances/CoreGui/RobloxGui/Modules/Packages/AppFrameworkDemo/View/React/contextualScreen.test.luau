local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local CreateAppShellModule = require(Parent.AppShell.createAppShell)
local DevPagesRootModule = require(Parent.DevPages.DevPagesRoot)
local DevPagesSubtabsModule = require(Parent.DevPages.DevPagesSubtabs)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function setup()
	-- upvalues: Callback (copy), CreateAppShellModule (copy), DevPagesRootModule (copy), DevPagesSubtabsModule (copy)
	local _, CallbackResult2 = Callback(nil)
	
	return CreateAppShellModule({
		registry = DevPagesRootModule.create(),
		navigationStructure = DevPagesRootModule.createNavigationStructure(DevPagesSubtabsModule.noPatches),
		display = CallbackResult2
	})
end

local function names(p1)
	local List = {}
	
	for _, value in p1.state.pageStack(false) do
		table.insert(List, value.name)
	end
	return List
end

DescribeFunction("a declared contextual Screen", function()
	-- upvalues: ItFunction (copy), DevPagesRootModule (copy), DevPagesSubtabsModule (copy), ExpectFunction (copy), setup (copy), names (copy)
	ItFunction("is a contextual route in the navigation structure, never a tab", function()
		-- upvalues: DevPagesRootModule (upval), DevPagesSubtabsModule (upval), ExpectFunction (upval)
		local NewDevPagesRoot = DevPagesRootModule.create()
		local NavigationStructure = DevPagesRootModule.createNavigationStructure(DevPagesSubtabsModule.noPatches)
		ExpectFunction(NavigationStructure.routes.MockContextualScreen.contextual).toBe(true)
		
		for _, value in NavigationStructure.bar do
			ExpectFunction(value.route).never.toBe("MockContextualScreen")
		end
		local MockPageDiscovery = NewDevPagesRoot.get("MockPageDiscovery")
		ExpectFunction(MockPageDiscovery and MockPageDiscovery.kind).toBe("page")
	end)
	ItFunction("is entered, takes a page, and Back and Closure return to the source", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("MockContextualScreen")
		ExpectFunction((names(SetupResult))).toEqual({ "MockContextualScreen" })
		ExpectFunction(SetupResult.active(false).context.entryType).toBe("contextual")
		SetupResult.commands.navigate("MockPageDiscovery")
		ExpectFunction((names(SetupResult))).toEqual({ "MockContextualScreen", "MockPageDiscovery" })
		ExpectFunction(SetupResult.commands.goBack()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "MockContextualScreen" })
		ExpectFunction(SetupResult.commands.handleBackButton()).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "DemoList" })
		SetupResult.commands.navigate("MockContextualScreen")
		SetupResult.commands.navigate("MockPageDiscovery")
		ExpectFunction(SetupResult.commands.close({})).toBe(true)
		ExpectFunction((names(SetupResult))).toEqual({ "DemoList" })
		SetupResult.destroy()
	end)
	ItFunction("is dropped when the tab is pressed", function()
		-- upvalues: setup (upval), ExpectFunction (upval), names (upval)
		local SetupResult = setup()
		SetupResult.commands.navigate("MockContextualScreen")
		SetupResult.commands.pressTab("DemoList")
		ExpectFunction((names(SetupResult))).toEqual({ "DemoList" })
		ExpectFunction(#SetupResult.state.contexts(false)).toBe(1)
		SetupResult.destroy()
	end)
end)