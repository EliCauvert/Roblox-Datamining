local Parent = script:FindFirstAncestor("SduiRenderer").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local GetSduiComponentViewsModule = require(Parent.SduiRenderer.View.React.getSduiComponentViews)
local GetSduiNodeDefinitionsModule = require(Parent.SduiRenderer.getSduiNodeDefinitions)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)

local function Badge(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame")
end

DescribeFunction("split component registration", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetSduiNodeDefinitionsModule (copy), GetSduiComponentViewsModule (copy), Badge (copy), ExpectFunction (copy)
	ItFunction("SHOULD load each half once, on its first read, typed", function()
		-- upvalues: Callback (upval), GetSduiNodeDefinitionsModule (upval), GetSduiComponentViewsModule (upval), Badge (upval), ExpectFunction (upval)
		Callback()
		local config = { definition = 0, view = 0 }
		GetSduiNodeDefinitionsModule().register("Badge", function()
			-- upvalues: config (copy)
			config.definition += 1
			
			return { propInterface = {} }
		end)
		GetSduiComponentViewsModule().register("Badge", function()
			-- upvalues: config (copy), Badge (upval)
			config.view += 1
			
			return { component = Badge }
		end)
		ExpectFunction(GetSduiComponentViewsModule().peek("Badge")).never.toBeNil()
		ExpectFunction(config).toEqual({ definition = 0, view = 0 })
		local Badge1 = GetSduiNodeDefinitionsModule().get("Badge")
		local Badge2 = GetSduiComponentViewsModule().get("Badge")
		ExpectFunction(Badge1 and Badge1.mapping).toBeNil()
		ExpectFunction(Badge2 and Badge2.component).toBe(Badge)
		GetSduiComponentViewsModule().get("Badge")
		GetSduiNodeDefinitionsModule().get("Badge")
		ExpectFunction(config).toEqual({ definition = 1, view = 1 })
	end)
	ItFunction("SHOULD start empty on a new runtime host", function()
		-- upvalues: Callback (upval), GetSduiComponentViewsModule (upval), Badge (upval), ExpectFunction (upval)
		Callback()
		GetSduiComponentViewsModule().register("Badge", function()
			-- upvalues: Badge (upval)
			return { component = Badge }
		end)
		Callback()
		ExpectFunction(GetSduiComponentViewsModule().get("Badge")).toBeNil()
	end)
end)