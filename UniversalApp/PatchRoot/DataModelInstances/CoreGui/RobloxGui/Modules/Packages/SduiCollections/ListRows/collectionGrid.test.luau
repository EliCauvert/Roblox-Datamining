local Parent = script:FindFirstAncestor("SduiCollections").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function _()
	-- upvalues: Callback (copy)
	Callback()
	
	return require(script.Parent.collectionGrid)
end

local function entryRowOf(p1)
	return {
		key = "entry",
		view = {
			node = {
				component = function()
					-- upvalues: p1 (copy)
					return p1
				end
			}
		}
	}
end

DescribeFunction("CollectionGrid List rows", function()
	-- upvalues: ItFunction (copy), entryRowOf (copy), Callback (copy), ExpectFunction (copy)
	ItFunction("SHOULD project the grid's rows in order, each with its kind, estimate, gap and ViewModel", function()
		-- upvalues: entryRowOf (upval), Callback (upval), ExpectFunction (upval)
		local config = { header = {}, band1 = {}, band2 = {}, showMore = {} }
		local list = {
			{
				key = "grid:header",
				kind = "header",
				estimatedHeight = 40,
				gapBefore = 3,
				view = { viewModel = config.header }
			},
			{
				key = "grid:1",
				kind = "band",
				estimatedHeight = 100,
				view = { viewModel = config.band1 }
			},
			{
				key = "grid:2",
				kind = "band",
				estimatedHeight = 90,
				view = { viewModel = config.band2 }
			},
			{
				key = "grid:showMore",
				kind = "showMore",
				estimatedHeight = 30,
				gapBefore = 7,
				view = { viewModel = config.showMore }
			}
		}
		local EntryRowOfResult = entryRowOf({
			rows = function()
				-- upvalues: list (copy)
				return list
			end,
			children = function()
				return nil
			end,
			focusNavActions = function()
				return nil
			end
		})
		Callback()
		local v1 = require(script.Parent.collectionGrid)(nil, 1, nil, EntryRowOfResult, false)
		ExpectFunction(#v1.rows).toBe(#list)
		
		for i, value in list do
			local Row = v1.rows[i]
			ExpectFunction(Row.key).toBe(value.key)
			ExpectFunction(Row.kind).toBe(value.kind)
			ExpectFunction(Row.estimatedHeight).toBe(value.estimatedHeight)
			ExpectFunction(Row.spacingBefore).toBe(value.gapBefore)
			ExpectFunction(Row.view).toBe(value.view)
			
			for _, value1 in Row do
				ExpectFunction((typeof(value1))).never.toBe("function")
			end
		end
	end)
	
	for _, value in {
		{ name = "children", grid = { children = { Below = {} } } },
		{
			name = "focus nav actions",
			grid = { focusNavActions = {} }
		}
	} do
		ItFunction(`SHOULD draw the entry's node as one row WHEN the grid has {value.name}`, function()
			-- upvalues: value (copy), entryRowOf (upval), Callback (upval), ExpectFunction (upval)
			local EntryRowOfResult = entryRowOf({
				rows = function()
					return {
						{
							key = "grid:1",
							kind = "band",
							estimatedHeight = 100,
							view = { viewModel = {} }
						}
					}
				end,
				children = function()
					-- upvalues: value (upval)
					return value.grid.children
				end,
				focusNavActions = function()
					-- upvalues: value (upval)
					return value.grid.focusNavActions
				end
			})
			EntryRowOfResult.estimatedHeight = 55
			EntryRowOfResult.spacingBefore = 4
			Callback()
			local v2 = require(script.Parent.collectionGrid)(nil, 1, nil, EntryRowOfResult, false)
			ExpectFunction(#v2.rows).toBe(1)
			ExpectFunction(v2.rows[1].key).toBe(EntryRowOfResult.key)
			ExpectFunction(v2.rows[1].kind).toBe("node")
			ExpectFunction(v2.rows[1].estimatedHeight).toBe(55)
			ExpectFunction(v2.rows[1].spacingBefore).toBe(4)
			ExpectFunction(v2.rows[1].view.viewModel).toBe(EntryRowOfResult.view.node)
		end)
	end
	ItFunction("SHOULD keep the entry's one row while the entry has no grid ViewModel", function()
		-- upvalues: entryRowOf (upval), Callback (upval), ExpectFunction (upval)
		local EntryRowOfResult = entryRowOf(nil)
		Callback()
		local v3 = require(script.Parent.collectionGrid)(nil, 1, nil, EntryRowOfResult, false)
		ExpectFunction(#v3.rows).toBe(1)
		ExpectFunction(v3.rows[1].key).toBe(EntryRowOfResult.key)
		ExpectFunction(v3.rows[1].view).toEqual({})
	end)
end)