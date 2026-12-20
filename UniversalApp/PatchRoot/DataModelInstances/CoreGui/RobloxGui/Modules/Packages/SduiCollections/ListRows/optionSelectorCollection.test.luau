local Parent = script:FindFirstAncestor("SduiCollections").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function loadMapper(Callback1)
	-- upvalues: Callback (copy), Parent (copy), SduiComponentTypeModule (copy)
	Callback()
	local LazyListRowsMapperModule = require(Parent.SduiPage.List.lazyListRowsMapper)
	local v1 = require(Parent.SduiPage.List.getSduiListRowsRegistry)()
	
	if Callback1 ~= nil then
		v1.registerAll({
			[SduiComponentTypeModule.CollectionGrid] = LazyListRowsMapperModule(function()
				-- upvalues: Callback1 (copy)
				return function(_, _, _, p1)
					-- upvalues: Callback1 (upval)
					return { rows = Callback1(p1) }
				end
			end)
		})
	end
	return require(script.Parent.optionSelectorCollection)
end

local config = {
	header = function()
		return nil
	end,
	itemHeight = function(): number
		return 32
	end
}

local function entryRowOf(p1)
	-- upvalues: config (copy)
	return {
		key = "entry",
		spacingBefore = 12,
		view = {
			node = {
				component = function()
					-- upvalues: p1 (copy), config (upval)
					return if p1 == nil then nil else {
						optionRow = function()
							-- upvalues: config (upval)
							return config
						end,
						getCollection = function()
							-- upvalues: p1 (upval)
							return p1.collection
						end,
						title = function()
							-- upvalues: p1 (upval)
							return p1.title
						end,
						paddingBetweenOptionSelectorAndCollection = function(): number
							return 16
						end
					}
				end
			}
		}
	}
end

local function _()
	return { componentType = "CollectionGrid" }
end

DescribeFunction("OptionSelectorCollection List rows", function()
	-- upvalues: ItFunction (copy), loadMapper (copy), entryRowOf (copy), ExpectFunction (copy), config (copy), CountNodesModule (copy), Callback (copy), Parent (copy)
	ItFunction("SHOULD emit the option row, then the nested collection's rows with the padding on the first", function()
		-- upvalues: loadMapper (upval), entryRowOf (upval), ExpectFunction (upval), config (upval)
		local Collection = { componentType = "CollectionGrid" }
		local v1 = nil
		local v2 = loadMapper(function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
			
			return {
				{
					key = "grid:header",
					kind = "header",
					estimatedHeight = 40,
					spacingBefore = 3,
					view = { viewModel = 1 }
				},
				{
					key = "grid:band1",
					kind = "band",
					estimatedHeight = 100,
					view = { viewModel = 2 }
				}
			}
		end)(nil, 1, nil, entryRowOf({ collection = Collection }), false)
		ExpectFunction(#v2.rows).toBe(3)
		ExpectFunction(v2.rows[1].key).toBe("options")
		ExpectFunction(v2.rows[1].kind).toBe("optionRow")
		ExpectFunction(v2.rows[1].estimatedHeight).toBe(32)
		ExpectFunction(v2.rows[1].spacingBefore).toBe(12)
		ExpectFunction(v2.rows[1].view.viewModel).toBe(config)
		ExpectFunction(v2.rows[2].key).toBe("grid:header")
		ExpectFunction(v2.rows[2].spacingBefore).toBe(19)
		ExpectFunction(v2.rows[3].key).toBe("grid:band1")
		ExpectFunction(v2.rows[3].spacingBefore).toBeNil()
		ExpectFunction(v1.view.node).toBe(Collection)
	end)
	ItFunction("SHOULD hand the nested mapper every field of the entry's view, with only the node replaced", function()
		-- upvalues: entryRowOf (upval), loadMapper (upval), ExpectFunction (upval)
		local EntryRowOfResult = entryRowOf({ collection = { componentType = "CollectionGrid" } })
		EntryRowOfResult.view.futureField = "kept"
		EntryRowOfResult.view.layoutOrder = 7
		local v1 = nil
		loadMapper(function(p1)
			-- upvalues: v1 (ref)
			v1 = p1
			
			return {}
		end)(nil, 1, nil, EntryRowOfResult, false)
		
		for i, value in EntryRowOfResult.view do
			if i ~= "node" then
				ExpectFunction(v1.view[i]).toBe(value)
			end
		end
		ExpectFunction(v1.view.futureField).toBe("kept")
		ExpectFunction(v1.view.node).never.toBe(EntryRowOfResult.view.node)
	end)
	ItFunction("SHOULD create no reactive node in the mapper itself", function()
		-- upvalues: loadMapper (upval), entryRowOf (upval), CountNodesModule (upval), ExpectFunction (upval)
		local Mapper = loadMapper(function()
			return {
				{
					key = "grid:band1",
					kind = "band",
					estimatedHeight = 10,
					view = { viewModel = 0 }
				}
			}
		end)
		local EntryRowOfResult = entryRowOf({ collection = { componentType = "CollectionGrid" } })
		ExpectFunction((CountNodesModule(function()
			-- upvalues: Mapper (copy), EntryRowOfResult (copy)
			Mapper(nil, 1, nil, EntryRowOfResult, false)
			Mapper(nil, 1, nil, EntryRowOfResult, false)
		end))).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
	ItFunction("SHOULD leave the option row without an estimate (measured) when the template sets a header", function()
		-- upvalues: config (upval), entryRowOf (upval), Callback (upval), Parent (upval), ExpectFunction (upval)
		local config1 = {
			header = function()
				return {}
			end,
			itemHeight = config.itemHeight
		}
		local EntryRowOfResult = entryRowOf({ collection = nil })
		local ComponentFunction = EntryRowOfResult.view.node.component
		
		function EntryRowOfResult.view.node.component()
			-- upvalues: ComponentFunction (copy), config1 (copy)
			local ComponentResult = ComponentFunction()
			
			function ComponentResult.optionRow()
				-- upvalues: config1 (upval)
				return config1
			end
			
			return ComponentResult
		end
		
		Callback()
		local _ = require(Parent.SduiPage.List.lazyListRowsMapper)
		local _ = require(Parent.SduiPage.List.getSduiListRowsRegistry)()
		local v2 = require(script.Parent.optionSelectorCollection)(nil, 1, nil, EntryRowOfResult, false)
		ExpectFunction(v2.rows[1].kind).toBe("optionRow")
		ExpectFunction(v2.rows[1].estimatedHeight).toBeNil()
	end)
	ItFunction("SHOULD leave the option row without an estimate (measured) when the template sets a title", function()
		-- upvalues: Callback (upval), Parent (upval), entryRowOf (upval), ExpectFunction (upval)
		Callback()
		local _ = require(Parent.SduiPage.List.lazyListRowsMapper)
		local _ = require(Parent.SduiPage.List.getSduiListRowsRegistry)()
		local v2 = require(script.Parent.optionSelectorCollection)(nil, 1, nil, entryRowOf({ collection = nil, title = "Genres" }), false)
		ExpectFunction(v2.rows[1].kind).toBe("optionRow")
		ExpectFunction(v2.rows[1].estimatedHeight).toBeNil()
	end)
	ItFunction("SHOULD keep the option row's estimate when the title is empty", function()
		-- upvalues: Callback (upval), Parent (upval), entryRowOf (upval), ExpectFunction (upval)
		Callback()
		local _ = require(Parent.SduiPage.List.lazyListRowsMapper)
		local _ = require(Parent.SduiPage.List.getSduiListRowsRegistry)()
		ExpectFunction(require(script.Parent.optionSelectorCollection)(nil, 1, nil, entryRowOf({ collection = nil, title = "" }), false).rows[1].estimatedHeight).toBe(32)
	end)
	ItFunction("SHOULD emit the option row alone while an option's refresh is pending", function()
		-- upvalues: loadMapper (upval), entryRowOf (upval), ExpectFunction (upval)
		local Count = 0
		local v2 = loadMapper(function()
			-- upvalues: Count (ref)
			Count += 1
			
			return {}
		end)(nil, 1, nil, entryRowOf({ collection = nil }), false)
		ExpectFunction(#v2.rows).toBe(1)
		ExpectFunction(v2.rows[1].kind).toBe("optionRow")
		ExpectFunction(Count).toBe(0)
	end)
	ItFunction("SHOULD swap the nested rows when the option changes and back to the option row while it is pending", function()
		-- upvalues: loadMapper (upval), entryRowOf (upval), ExpectFunction (upval)
		local Mapper = loadMapper(function(p1)
			return {
				{
					kind = "band",
					estimatedHeight = 10,
					key = p1.view.node.name,
					view = { viewModel = 0 }
				}
			}
		end)
		local config = {
			collection = { componentType = "CollectionGrid", name = "grid:horror" }
		}
		local EntryRowOfResult = entryRowOf(config)
		ExpectFunction(Mapper(nil, 1, nil, EntryRowOfResult, false).rows[2].key).toBe("grid:horror")
		config.collection = nil
		ExpectFunction(#Mapper(nil, 1, nil, EntryRowOfResult, false).rows).toBe(1)
		config.collection = { componentType = "CollectionGrid", name = "grid:comedy" }
		ExpectFunction(Mapper(nil, 1, nil, EntryRowOfResult, false).rows[2].key).toBe("grid:comedy")
	end)
	ItFunction("SHOULD emit the option row alone when the collection has no rows yet or its type has no mapper", function()
		-- upvalues: loadMapper (upval), ExpectFunction (upval), entryRowOf (upval)
		local Mapper = loadMapper(function(p1)
			return { { kind = "sduiFeedRow", key = p1.key, view = {} } }
		end)
		ExpectFunction(#Mapper(nil, 1, nil, entryRowOf({ collection = { componentType = "CollectionGrid" } }), false).rows).toBe(1)
		ExpectFunction(#Mapper(nil, 1, nil, entryRowOf({ collection = { componentType = "Text" } }), false).rows).toBe(1)
	end)
	ItFunction("SHOULD keep the entry's one row while the entry has no selector ViewModel", function()
		-- upvalues: entryRowOf (upval), Callback (upval), Parent (upval), ExpectFunction (upval)
		local EntryRowOfResult = entryRowOf(nil)
		Callback()
		local _ = require(Parent.SduiPage.List.lazyListRowsMapper)
		local _ = require(Parent.SduiPage.List.getSduiListRowsRegistry)()
		local v2 = require(script.Parent.optionSelectorCollection)(nil, 1, nil, EntryRowOfResult, false)
		ExpectFunction(#v2.rows).toBe(1)
		ExpectFunction(v2.rows[1].key).toBe(EntryRowOfResult.key)
		ExpectFunction(v2.rows[1].view).toEqual({})
	end)
end)