local SduiPage = script:FindFirstAncestor("SduiPage")
local Parent = SduiPage.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local LazyListRowsMapperModule = require(SduiPage.List.lazyListRowsMapper)

local function _()
	-- upvalues: SduiPage (copy)
	local v1 = require(SduiPage.List.getSduiListRowsRegistry)()
	assert(v1, "the registry loads")
	
	return v1
end

DescribeFunction("getSduiListRowsRegistry", function()
	-- upvalues: ItFunction (copy), SduiPage (copy), SduiComponentTypeModule (copy), LazyListRowsMapperModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD load a registered mapper once on first read, and read nil for a type without one", function()
		-- upvalues: SduiPage (upval), SduiComponentTypeModule (upval), LazyListRowsMapperModule (upval), ExpectFunction (upval)
		local v1 = require(SduiPage.List.getSduiListRowsRegistry)()
		assert(v1, "the registry loads")
		
		local function v8() end
		
		local Count = 0
		v1.registerAll({
			[SduiComponentTypeModule.CollectionGrid] = LazyListRowsMapperModule(function()
				-- upvalues: Count (ref), v8 (copy)
				Count += 1
				
				return v8
			end)
		})
		ExpectFunction(Count).toBe(0)
		ExpectFunction(v1.get(SduiComponentTypeModule.CollectionGrid)).toBe(v8)
		ExpectFunction(v1.get(SduiComponentTypeModule.CollectionGrid)).toBe(v8)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(v1.get(SduiComponentTypeModule.Text)).toBeNil()
	end)
	ItFunction("SHOULD replace a type's mapper when it is registered again", function()
		-- upvalues: SduiPage (upval), SduiComponentTypeModule (upval), LazyListRowsMapperModule (upval), ExpectFunction (upval)
		local v1 = require(SduiPage.List.getSduiListRowsRegistry)()
		assert(v1, "the registry loads")
		
		local function v11() end
		
		local function v12() end
		
		v1.registerAll({
			[SduiComponentTypeModule.Text] = LazyListRowsMapperModule(function()
				-- upvalues: v11 (copy)
				return v11
			end)
		})
		ExpectFunction(v1.get(SduiComponentTypeModule.Text)).toBe(v11)
		v1.registerAll({
			[SduiComponentTypeModule.Text] = LazyListRowsMapperModule(function()
				-- upvalues: v12 (copy)
				return v12
			end)
		})
		ExpectFunction(v1.get(SduiComponentTypeModule.Text)).toBe(v12)
	end)
end)