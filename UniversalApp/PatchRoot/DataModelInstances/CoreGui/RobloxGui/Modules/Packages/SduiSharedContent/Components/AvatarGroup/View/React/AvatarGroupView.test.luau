local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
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
local AvatarGroupViewModule = require(Components.AvatarGroup.View.React.AvatarGroupView)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local ParityCostsModule = require(Parent.Dev.PageRuntimeDev.Generated.ParityCosts)
local AssertWithinCostModule = require(Parent.Dev.PageRuntimeDev.assertWithinCost)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function render(p1)
	-- upvalues: ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), AvatarGroupViewModule (copy)
	return ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
		Subject = TypedReactModule.createElement(AvatarGroupViewModule, p1)
	}))
end

DescribeFunction("AvatarGroupView", function()
	-- upvalues: ItFunction (copy), render (copy), ExpectFunction (copy), TypedReactModule (copy), FoundationModule (copy), AvatarGroupViewModule (copy), ReactTestingLibraryModule (copy)
	ItFunction("SHOULD draw nothing when the server sends no avatars", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render({}).queryByTestId("--foundation-avatar-group")).toBeNil()
	end)
	ItFunction("SHOULD show how many avatars are over the max", function()
		-- upvalues: render (upval), ExpectFunction (upval)
		ExpectFunction(render({
			type = "Stacked",
			max = 2,
			avatars = {
				{ userId = 1 },
				{ userId = 2 },
				{ userId = 3, userPresence = "InExperience" },
				{ userId = 4 }
			}
		}).getByText("+2")).never.toBeNil()
	end)
	ItFunction("SHOULD draw the avatars when the same group first had none, and none when they are cleared", function()
		-- upvalues: TypedReactModule (upval), FoundationModule (upval), AvatarGroupViewModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval)
		local function tree(p1)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval), AvatarGroupViewModule (upval)
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Subject = TypedReactModule.createElement(AvatarGroupViewModule, p1)
			})
		end
		
		local RenderResult = ReactTestingLibraryModule.render(tree({ max = 1 }))
		ExpectFunction(RenderResult.queryByTestId("--foundation-avatar-group")).toBeNil()
		RenderResult.rerender(tree({
			max = 1,
			avatars = { { userId = 1 }, { userId = 2 }, { userId = 3 } }
		}))
		ExpectFunction(RenderResult.getByText("+2")).never.toBeNil()
		RenderResult.rerender(tree({ max = 1 }))
		ExpectFunction(RenderResult.queryByTestId("--foundation-avatar-group")).toBeNil()
	end)
end)

local function _(p1)
	-- upvalues: CountNodesModule (copy), TypedReactModule (copy), AvatarGroupViewModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy)
	return (CountNodesModule(function()
		-- upvalues: p1 (copy), TypedReactModule (upval), AvatarGroupViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
		local Elements = {}
		
		for i = 1, p1 do
			Elements[`Group{i}`] = TypedReactModule.createElement(AvatarGroupViewModule, {
				avatars = { { userId = 1 }, { userId = 2 }, { userId = 3 } }
			})
		end
		ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
	end))
end

DescribeFunction("AvatarGroupView cost per group", function()
	-- upvalues: ItFunction (copy), CountNodesModule (copy), TypedReactModule (copy), AvatarGroupViewModule (copy), ReactTestingLibraryModule (copy), FoundationModule (copy), ExpectFunction (copy), AssertWithinCostModule (copy), ParityCostsModule (copy)
	ItFunction("SHOULD add no reactive node per group, at or under lua-apps' group", function()
		-- upvalues: CountNodesModule (upval), TypedReactModule (upval), AvatarGroupViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval), ExpectFunction (upval), AssertWithinCostModule (upval), ParityCostsModule (upval)
		local v1 = 1
		local _ = CountNodesModule(function()
			-- upvalues: v1 (copy), TypedReactModule (upval), AvatarGroupViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v1 do
				Elements[`Group{i}`] = TypedReactModule.createElement(AvatarGroupViewModule, {
					avatars = { { userId = 1 }, { userId = 2 }, { userId = 3 } }
				})
			end
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
		end)
		local v2 = 1
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v2 (copy), TypedReactModule (upval), AvatarGroupViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v2 do
				Elements[`Group{i}`] = TypedReactModule.createElement(AvatarGroupViewModule, {
					avatars = { { userId = 1 }, { userId = 2 }, { userId = 3 } }
				})
			end
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
		end)
		local v3 = 6
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: v3 (copy), TypedReactModule (upval), AvatarGroupViewModule (upval), ReactTestingLibraryModule (upval), FoundationModule (upval)
			local Elements = {}
			
			for i = 1, v3 do
				Elements[`Group{i}`] = TypedReactModule.createElement(AvatarGroupViewModule, {
					avatars = { { userId = 1 }, { userId = 2 }, { userId = 3 } }
				})
			end
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, TypedReactModule.createElement("Frame", nil, Elements)))
		end)
		ExpectFunction(CountNodesModuleResult1).toEqual(CountNodesModuleResult)
		AssertWithinCostModule(ParityCostsModule["sdui-shared-content:modules/server-driven-ui/sdui-shared-content/src/Components/SduiAvatarGroup.lua"].mount, {
			signals = CountNodesModuleResult1.signals,
			computeds = CountNodesModuleResult1.computeds,
			effects = CountNodesModuleResult1.effects
		})
	end)
end)