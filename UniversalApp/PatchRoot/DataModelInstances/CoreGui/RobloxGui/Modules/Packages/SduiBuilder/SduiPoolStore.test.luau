local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local SignalsModule = require(Parent.Signals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local SduiPoolStoreModule = require(script.Parent.SduiPoolStore)
local Count = 0

local function _(): string
	-- upvalues: Count (ref)
	Count += 1
	
	return `pool_test_{Count}`
end

local _ = function(Id)
	return { id = Id }
end

local function mockLayoutStore(p1)
	-- upvalues: SignalsModule (copy)
	local t = {}
	local GetItemsPerRow = {}
	
	for _, value in {
		"XSmall",
		"Small",
		"Medium",
		"Large",
		"XLarge"
	} do
		GetItemsPerRow[value], t[value] = SignalsModule.createSignal(if typeof(p1) == "number" then p1 else p1[value] or 1)
	end
	return { getItemsPerRow = GetItemsPerRow }, function(p2, p3)
		-- upvalues: t (copy)
		t[p2](p3)
	end
end

local function realIds(p2)
	local Ids = {}
	
	for _, cell in p2.cells do
		if cell.item ~= nil then
			table.insert(Ids, cell.item.id)
		end
	end
	return Ids
end

DescribeFunction("SduiPoolStore", function()
	-- upvalues: DescribeFunction (copy), ItFunction (copy), Count (ref), SduiPoolStoreModule (copy), ExpectFunction (copy), mockLayoutStore (copy), realIds (copy), JestGlobalsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy)
	DescribeFunction("registry", function()
		-- upvalues: ItFunction (upval), Count (upval), SduiPoolStoreModule (upval), ExpectFunction (upval)
		ItFunction("SHOULD lazily create a store on first call and return the same store for repeated calls with the same key", function()
			-- upvalues: Count (upval), SduiPoolStoreModule (upval), ExpectFunction (upval)
			Count += 1
			local PoolName: string = `pool_test_{Count}`
			ExpectFunction((SduiPoolStoreModule.getSduiPoolStore(PoolName))).toBe((SduiPoolStoreModule.getSduiPoolStore(PoolName)))
		end)
	end)
	DescribeFunction("basic ingest + getSectionInfo", function()
		-- upvalues: ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
		ItFunction("SHOULD pack a single pool-backed section against the pool's columnCount", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 4 })))
			local Items = {}
			
			for i = 1, 6 do
				table.insert(Items, { id = `g{i}` })
			end
			SduiPoolStore.setPools({ rfy = { collectionItemSize = "Medium", items = Items } })
			SduiPoolStore.setSections({
				{ sectionId = "block_a", poolId = "rfy", numberOfRows = 1 }
			})
			local v1 = SduiPoolStore.getSectionInfo("block_a")(false)
			ExpectFunction(v1.actualRowCount).toBe(1)
			ExpectFunction(v1.startRow).toBe(1)
			ExpectFunction(#v1.cells).toBe(4)
			ExpectFunction((realIds(v1))).toEqual({ "g1", "g2", "g3", "g4" })
		end)
		ItFunction("SHOULD emit no cells and forward the row count for self-contained sections", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), ExpectFunction (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setSections({
				{ sectionId = "carousel", poolId = nil, numberOfRows = 1 }
			})
			local v2 = SduiPoolStore.getSectionInfo("carousel")(false)
			ExpectFunction(v2.actualRowCount).toBe(1)
			ExpectFunction(#v2.cells).toBe(0)
		end)
		ItFunction("SHOULD ignore an unrecognized pool collectionItemSize and fall back to Medium default", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 2 })))
			SduiPoolStore.setPools({
				rfy = {
					collectionItemSize = "BogusSize",
					items = { { id = "g1" }, { id = "g2" } }
				}
			})
			SduiPoolStore.setSections({
				{ sectionId = "block_a", poolId = "rfy", numberOfRows = 1 }
			})
			ExpectFunction(#SduiPoolStore.getSectionInfo("block_a")(false).cells).toBe(2)
		end)
	end)
	DescribeFunction("cross-section carry within a pool", function()
		-- upvalues: ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
		ItFunction("SHOULD carry items linearly across sections of the same pool", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 2 })))
			local Items = {}
			
			for i = 1, 8 do
				table.insert(Items, { id = `g{i}` })
			end
			SduiPoolStore.setPools({ rfy = { collectionItemSize = "Medium", items = Items } })
			SduiPoolStore.setSections({
				{ sectionId = "block_a", poolId = "rfy", numberOfRows = 2 },
				{ sectionId = "block_b", poolId = "rfy", numberOfRows = 2 }
			})
			local v1 = SduiPoolStore.getSectionInfo("block_a")(false)
			local v2 = SduiPoolStore.getSectionInfo("block_b")(false)
			ExpectFunction(v1.actualRowCount).toBe(2)
			ExpectFunction(v2.actualRowCount).toBe(2)
			ExpectFunction(v1.startRow).toBe(1)
			ExpectFunction(v2.startRow).toBe(3)
			ExpectFunction((realIds(v1))).toEqual({ "g1", "g2", "g3", "g4" })
			ExpectFunction((realIds(v2))).toEqual({ "g5", "g6", "g7", "g8" })
			ExpectFunction(v2.cells[1].realIndex).toBe(5)
		end)
		ItFunction("SHOULD carry a deferred 2x1 span across sections of the same pool", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 3 })))
			SduiPoolStore.setPools({
				rfy = {
					collectionItemSize = "Medium",
					items = {
						{ id = "g1" },
						{ id = "g2" },
						{ id = "g3" },
						{ id = "wide" },
						{ id = "g5" }
					},
					layouts = { [4] = { colSpan = 2, rowSpan = 1 } }
				}
			})
			SduiPoolStore.setSections({
				{ sectionId = "a", poolId = "rfy", numberOfRows = 1 },
				{ sectionId = "b", poolId = "rfy", numberOfRows = 1 }
			})
			local v3 = SduiPoolStore.getSectionInfo("b")(false)
			ExpectFunction((realIds((SduiPoolStore.getSectionInfo("a")(false))))).toEqual({ "g1", "g2", "g3" })
			ExpectFunction(v3.cells[1].item.id).toBe("wide")
			ExpectFunction(v3.cells[1].spanOverride.colSpan).toBe(2)
			ExpectFunction(v3.cells[1].spanOverride.rowSpan).toBe(1)
			ExpectFunction(v3.cells[2].item).toBeNil()
			ExpectFunction(v3.cells[3].item.id).toBe("g5")
		end)
	end)
	DescribeFunction("analytics start row exclusions", function()
		-- upvalues: ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), ExpectFunction (upval)
		ItFunction("SHOULD exclude all visual rows from a skipped section when accumulating startRow", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), ExpectFunction (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setSections({
				{
					sectionId = "chrome",
					numberOfRows = 2,
					isNotAdvancingStartRow = true
				},
				{ sectionId = "collection", numberOfRows = 1 }
			})
			ExpectFunction(SduiPoolStore.getSectionInfo("chrome")(false).actualRowCount).toBe(2)
			ExpectFunction(SduiPoolStore.getSectionStartRow("collection")(false)).toBe(1)
		end)
	end)
	DescribeFunction("per-section collection item sizing", function()
		-- upvalues: ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
		ItFunction("SHOULD apportion a Large section before a Medium section from one shared pool", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Large = 2, Medium = 3 })))
			local Items = {}
			
			for i = 1, 8 do
				table.insert(Items, { id = `g{i}` })
			end
			SduiPoolStore.setPools({ rfy = { items = Items } })
			SduiPoolStore.setSections({
				{
					sectionId = "rfy_large",
					poolId = "rfy",
					numberOfRows = 1,
					entryCollectionItemSize = "Large",
					templateCollectionItemSize = "Medium"
				},
				{
					sectionId = "rfy_medium",
					poolId = "rfy",
					numberOfRows = 1,
					entryCollectionItemSize = "Medium",
					templateCollectionItemSize = "Medium"
				}
			})
			ExpectFunction((realIds(SduiPoolStore.getSectionInfo("rfy_large")(false)))).toEqual({ "g1", "g2" })
			ExpectFunction((realIds(SduiPoolStore.getSectionInfo("rfy_medium")(false)))).toEqual({ "g3", "g4", "g5" })
		end)
	end)
	DescribeFunction("multi-pool independence", function()
		-- upvalues: ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
		ItFunction("SHOULD apportion sections of different pools independently with each pool's own size", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Small = 4, Medium = 2 })))
			local Items = {}
			
			for i = 1, 4 do
				table.insert(Items, { id = `r{i}` })
			end
			local Items1 = {}
			
			for i1 = 1, 4 do
				table.insert(Items1, { id = `t{i1}` })
			end
			SduiPoolStore.setPools({
				rfy = { collectionItemSize = "Small", items = Items },
				topic = { collectionItemSize = "Medium", items = Items1 }
			})
			SduiPoolStore.setSections({
				{ sectionId = "rfy_grid", poolId = "rfy", numberOfRows = 1 },
				{
					sectionId = "topic_grid",
					poolId = "topic",
					numberOfRows = 1
				},
				{
					sectionId = "rfy_grid_b",
					poolId = "rfy",
					numberOfRows = 1
				}
			})
			local v1 = SduiPoolStore.getSectionInfo("rfy_grid")(false)
			local v2 = SduiPoolStore.getSectionInfo("topic_grid")(false)
			local v3 = SduiPoolStore.getSectionInfo("rfy_grid_b")(false)
			ExpectFunction((realIds(v1))).toEqual({ "r1", "r2", "r3", "r4" })
			ExpectFunction(v1.cells[1].spanOverride).toBeNil()
			ExpectFunction((realIds(v2))).toEqual({ "t1", "t2" })
			ExpectFunction(#v3.cells).toBe(0)
			ExpectFunction(v3.actualRowCount).toBe(1)
			ExpectFunction(v1.startRow).toBe(1)
			ExpectFunction(v2.startRow).toBe(2)
			ExpectFunction(v3.startRow).toBe(3)
		end)
	end)
	DescribeFunction("layout store reactivity", function()
		-- upvalues: ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
		ItFunction("SHOULD re-pack when the active layout store's columnCount for the pool's size changes", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			local MockLayoutStoreResult, MockLayoutStoreResult2 = mockLayoutStore({ Medium = 4 })
			SduiPoolStore.setLayoutStore(MockLayoutStoreResult)
			local Items = {}
			
			for i = 1, 4 do
				table.insert(Items, { id = `g{i}` })
			end
			SduiPoolStore.setPools({ rfy = { collectionItemSize = "Medium", items = Items } })
			SduiPoolStore.setSections({
				{ sectionId = "block_a", poolId = "rfy", numberOfRows = 1 }
			})
			ExpectFunction(#SduiPoolStore.getSectionInfo("block_a")(false).cells).toBe(4)
			MockLayoutStoreResult2("Medium", 2)
			local v4 = SduiPoolStore.getSectionInfo("block_a")(false)
			ExpectFunction(#v4.cells).toBe(2)
			ExpectFunction((realIds(v4))).toEqual({ "g1", "g2" })
		end)
	end)
	DescribeFunction("displayed row count overrides", function()
		-- upvalues: ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval)
		ItFunction("SHOULD update later start rows without changing allocated cells", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 2 })))
			local Items = {}
			
			for i = 1, 8 do
				table.insert(Items, { id = `g{i}` })
			end
			SduiPoolStore.setPools({ rfy = { collectionItemSize = "Medium", items = Items } })
			SduiPoolStore.setSections({
				{
					sectionId = "rfy_grid",
					poolId = "rfy",
					numberOfRows = -1
				},
				{ sectionId = "favorites", numberOfRows = 1 }
			})
			local v4 = SduiPoolStore.getSectionInfo("rfy_grid")(false)
			ExpectFunction(v4.actualRowCount).toBe(4)
			ExpectFunction(SduiPoolStore.getSectionStartRow("favorites")(false)).toBe(5)
			local RfyGridSectionLayoutOutput = SduiPoolStore.getSectionLayoutOutput("rfy_grid")
			RfyGridSectionLayoutOutput.setOccupiedRows(2)
			local v5 = SduiPoolStore.getSectionInfo("rfy_grid")(false)
			ExpectFunction(v5.startRow).toBe(1)
			ExpectFunction(v5.actualRowCount).toBe(4)
			ExpectFunction(v5.cells).toEqual(v4.cells)
			ExpectFunction(SduiPoolStore.getSectionStartRow("favorites")(false)).toBe(3)
			RfyGridSectionLayoutOutput.setOccupiedRows(3)
			ExpectFunction(SduiPoolStore.getSectionStartRow("favorites")(false)).toBe(4)
			RfyGridSectionLayoutOutput.setOccupiedRows(nil)
			ExpectFunction(SduiPoolStore.getSectionStartRow("favorites")(false)).toBe(5)
		end)
	end)
	DescribeFunction("memoization (append past tail is O(1))", function()
		-- upvalues: ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
		ItFunction("SHOULD preserve visible content of full sections when items are appended past their tail", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 2 })))
			SduiPoolStore.setPools({
				rfy = {
					collectionItemSize = "Medium",
					items = {
						{ id = "g1" },
						{ id = "g2" },
						{ id = "g3" },
						{ id = "g4" }
					}
				}
			})
			SduiPoolStore.setSections({
				{ sectionId = "block_a", poolId = "rfy", numberOfRows = 1 },
				{ sectionId = "block_b", poolId = "rfy", numberOfRows = 1 }
			})
			local Cells = SduiPoolStore.getSectionInfo("block_a")(false).cells
			local Cells1 = SduiPoolStore.getSectionInfo("block_b")(false).cells
			SduiPoolStore.setPools({
				rfy = {
					collectionItemSize = "Medium",
					items = {
						{ id = "g1" },
						{ id = "g2" },
						{ id = "g3" },
						{ id = "g4" },
						{ id = "g5" },
						{ id = "g6" }
					}
				}
			})
			local Cells2 = SduiPoolStore.getSectionInfo("block_b")(false).cells
			ExpectFunction(SduiPoolStore.getSectionInfo("block_a")(false).cells).toEqual(Cells)
			ExpectFunction(Cells2).toEqual(Cells1)
		end)
		ItFunction("SHOULD rebuild cells when pool items are replaced with same length (re-rank, ad rotation)", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), realIds (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 2 })))
			SduiPoolStore.setPools({
				rfy = {
					collectionItemSize = "Medium",
					items = {
						{ id = "a1" },
						{ id = "a2" },
						{ id = "a3" },
						{ id = "a4" }
					}
				}
			})
			SduiPoolStore.setSections({
				{ sectionId = "block_a", poolId = "rfy", numberOfRows = 1 },
				{ sectionId = "block_b", poolId = "rfy", numberOfRows = 1 }
			})
			ExpectFunction((realIds(SduiPoolStore.getSectionInfo("block_a")(false)))).toEqual({ "a1", "a2" })
			ExpectFunction((realIds(SduiPoolStore.getSectionInfo("block_b")(false)))).toEqual({ "a3", "a4" })
			SduiPoolStore.setPools({
				rfy = {
					collectionItemSize = "Medium",
					items = {
						{ id = "b1" },
						{ id = "b2" },
						{ id = "b3" },
						{ id = "b4" }
					}
				}
			})
			ExpectFunction((realIds(SduiPoolStore.getSectionInfo("block_a")(false)))).toEqual({ "b1", "b2" })
			ExpectFunction((realIds(SduiPoolStore.getSectionInfo("block_b")(false)))).toEqual({ "b3", "b4" })
		end)
	end)
	local BeforeEachFunction = JestGlobalsModule.beforeEach
	local Jest = JestGlobalsModule.jest
	DescribeFunction("pool-item hooks", function()
		-- upvalues: BeforeEachFunction (copy), Jest (copy), ItFunction (upval), SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), ExpectFunction (upval), SduiLoggerModule (upval), SduiErrorsModule (upval)
		local FnResult = nil
		local FnResult1 = nil
		BeforeEachFunction(function()
			-- upvalues: FnResult (ref), Jest (upval), FnResult1 (ref)
			FnResult = Jest.fn()
			FnResult1 = Jest.fn()
		end)
		
		local function _(p3)
			-- upvalues: FnResult (ref), FnResult1 (ref)
			return {
				name = "TallTile",
				onNormalize = function()
					return nil
				end,
				onPlaced = p3 or FnResult,
				onSkipped = FnResult1
			}
		end
		
		local function makeTallPool(p3, Item)
			return {
				collectionItemSize = "Medium",
				items = { Item, { id = "g1" } },
				layouts = { [1] = { colSpan = 1, rowSpan = 2 } },
				tracked = { [1] = p3 }
			}
		end
		
		ItFunction("SHOULD tell the hook where a tracked item was seated", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), makeTallPool (copy), FnResult (ref), FnResult1 (ref), ExpectFunction (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 3 })))
			local config = { id = "tall" }
			SduiPoolStore.setPools({
				rfy = makeTallPool({
					name = "TallTile",
					onNormalize = function()
						return nil
					end,
					onPlaced = FnResult,
					onSkipped = FnResult1
				}, config)
			})
			SduiPoolStore.setSections({ { sectionId = "a", poolId = "rfy", numberOfRows = 2 } })
			local v4 = SduiPoolStore.getSectionCells("a")(false)
			local Flag = false
			
			for _, value in v4 do
				if value.item == config then
					Flag = true
					ExpectFunction(value.spanOverride and value.spanOverride.rowSpan).toBe(2)
				end
			end
			ExpectFunction(Flag).toBe(true)
			ExpectFunction(FnResult1).never.toHaveBeenCalled()
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
			ExpectFunction(FnResult.mock.calls[1][1]).toBe(config)
			ExpectFunction(FnResult.mock.calls[1][2].gridRow).toBe(1)
			ExpectFunction(FnResult.mock.calls[1][2].gridCol).toBe(1)
		end)
		ItFunction("SHOULD tell the hook when the last pool grid cannot seat a tracked item", function()
			-- upvalues: Count (upval), SduiPoolStoreModule (upval), mockLayoutStore (upval), makeTallPool (copy), FnResult (ref), FnResult1 (ref), ExpectFunction (upval)
			Count += 1
			local PoolName: string = `pool_test_{Count}`
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(PoolName)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 3 })))
			local config = { id = "tall" }
			SduiPoolStore.setPools({
				rfy = makeTallPool({
					name = "TallTile",
					onNormalize = function()
						return nil
					end,
					onPlaced = FnResult,
					onSkipped = FnResult1
				}, config)
			})
			SduiPoolStore.setSections({ { sectionId = "a", poolId = "rfy", numberOfRows = 1 } })
			
			for _, value in SduiPoolStore.getSectionCells("a")(false) do
				ExpectFunction(value.item).never.toBe(config)
			end
			ExpectFunction(FnResult).never.toHaveBeenCalled()
			ExpectFunction(FnResult1).toHaveBeenCalledTimes(1)
			ExpectFunction(FnResult1.mock.calls[1][1]).toBe(config)
			ExpectFunction(FnResult1.mock.calls[1][2]).toBe(PoolName)
		end)
		ItFunction("SHOULD call no hook for a pool nothing claimed", function()
			-- upvalues: SduiPoolStoreModule (upval), Count (upval), mockLayoutStore (upval), makeTallPool (copy), FnResult (ref), FnResult1 (ref), ExpectFunction (upval)
			Count += 1
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(`pool_test_{Count}`)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 3 })))
			local TallTile = makeTallPool({
				name = "TallTile",
				onNormalize = function()
					return nil
				end,
				onPlaced = FnResult,
				onSkipped = FnResult1
			}, { id = "tall" })
			TallTile.tracked = nil
			SduiPoolStore.setPools({ rfy = TallTile })
			SduiPoolStore.setSections({ { sectionId = "a", poolId = "rfy", numberOfRows = 1 } })
			SduiPoolStore.getSectionCells("a")(false)
			ExpectFunction(FnResult).never.toHaveBeenCalled()
			ExpectFunction(FnResult1).never.toHaveBeenCalled()
		end)
		
		local function stubReportError()
			-- upvalues: SduiLoggerModule (upval)
			local ReportError = SduiLoggerModule.reportError
			local List = {}
			
			function SduiLoggerModule.reportError(ErrorType, Dimensions, AppPage)
				-- upvalues: List (copy)
				table.insert(List, {
					errorType = ErrorType,
					dimensions = Dimensions,
					appPage = AppPage
				})
			end
			
			return List, function()
				-- upvalues: SduiLoggerModule (upval), ReportError (copy)
				SduiLoggerModule.reportError = ReportError
			end
		end
		
		ItFunction("SHOULD still seat the item and report an SDUI error by hook name when placed throws", function()
			-- upvalues: Count (upval), SduiPoolStoreModule (upval), mockLayoutStore (upval), stubReportError (copy), makeTallPool (copy), FnResult (ref), FnResult1 (ref), ExpectFunction (upval), SduiErrorsModule (upval)
			Count += 1
			local PoolName: string = `pool_test_{Count}`
			local SduiPoolStore = SduiPoolStoreModule.getSduiPoolStore(PoolName)
			SduiPoolStore.setLayoutStore((mockLayoutStore({ Medium = 3 })))
			local StubReportErrorResult, StubReportErrorResult2 = stubReportError()
			local config = { id = "tall" }
			SduiPoolStore.setPools({
				rfy = makeTallPool({
					name = "TallTile",
					onNormalize = function()
						return nil
					end,
					onPlaced = function()
						error("placed failed")
					end or FnResult,
					onSkipped = FnResult1
				}, config)
			})
			SduiPoolStore.setSections({ { sectionId = "a", poolId = "rfy", numberOfRows = 2 } })
			local v5 = SduiPoolStore.getSectionCells("a")(false)
			StubReportErrorResult2()
			local Flag = false
			
			for _, value in v5 do
				if value.item == config then
					Flag = true
				end
			end
			ExpectFunction(Flag).toBe(true)
			ExpectFunction(StubReportErrorResult).toHaveLength(1)
			ExpectFunction(StubReportErrorResult[1].errorType).toBe(SduiErrorsModule.SduiErrorType.CodeError)
			ExpectFunction(StubReportErrorResult[1].dimensions.name).toBe("TallTilePlaced")
			ExpectFunction((typeof(StubReportErrorResult[1].dimensions.message))).toBe("string")
			ExpectFunction(StubReportErrorResult[1].appPage).toBe(PoolName)
		end)
	end)
end)