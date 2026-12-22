local Parent = script:FindFirstAncestor("CollectionViews").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local CreateCollectionWidthModule = require(script.Parent.createCollectionWidth)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
DescribeFunction("createCollectionWidth", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetMainCollectionLayoutStoreModule (copy), CountNodesModule (copy), CreateCollectionWidthModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD build one computed per collection and no store of its own", function()
		-- upvalues: Callback (upval), GetMainCollectionLayoutStoreModule (upval), CountNodesModule (upval), CreateCollectionWidthModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(800, 600) })
		GetMainCollectionLayoutStoreModule()
		local v1 = nil
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: v1 (ref), CreateCollectionWidthModule (upval)
			v1 = CreateCollectionWidthModule({ page = nil }, {
				layoutStore = function()
					return nil
				end,
				columnCount = function()
					return nil
				end,
				collectionItemSize = function()
					return nil
				end
			})
		end)
		ExpectFunction(v1.itemsPerRow(false) > 0).toBe(true)
		ExpectFunction(CountNodesModuleResult.signals).toBeLessThanOrEqual(0)
		ExpectFunction(CountNodesModuleResult.computeds).toBeLessThanOrEqual(1)
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(0)
	end)
end)