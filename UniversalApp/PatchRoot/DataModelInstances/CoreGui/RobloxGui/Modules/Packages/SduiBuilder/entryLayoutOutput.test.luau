local Parent = script:FindFirstAncestor("SduiBuilder").Parent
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
local SduiPoolStoreModule = require(script.Parent.SduiPoolStore)

local function twoColumnLayoutStore()
	-- upvalues: SignalsModule (copy)
	local GetItemsPerRow = {}
	
	for _, value in {
		"XSmall",
		"Small",
		"Medium",
		"Large",
		"XLarge"
	} do
		GetItemsPerRow[value] = SignalsModule.createSignal(2)
	end
	return { getItemsPerRow = GetItemsPerRow }
end

local function _(p1)
	return {
		show = function(p2)
			-- upvalues: p1 (copy)
			p1.setOccupiedRows(p2)
		end
	}
end

DescribeFunction("entry layout output", function()
	-- upvalues: ItFunction (copy), SduiPoolStoreModule (copy), twoColumnLayoutStore (copy), ExpectFunction (copy)
	ItFunction("SHOULD place the next section's startRow from the rows the entry reports occupying", function()
		-- upvalues: SduiPoolStoreModule (upval), twoColumnLayoutStore (upval), ExpectFunction (upval)
		local EntryLayoutOutputTestSduiPoolStore = SduiPoolStoreModule.getSduiPoolStore("entry_layout_output_test")
		EntryLayoutOutputTestSduiPoolStore.setLayoutStore((twoColumnLayoutStore()))
		local Items = {}
		
		for i = 1, 8 do
			table.insert(Items, { id = `g{i}` })
		end
		EntryLayoutOutputTestSduiPoolStore.setPools({ rfy = { collectionItemSize = "Medium", items = Items } })
		EntryLayoutOutputTestSduiPoolStore.setSections({
			{
				sectionId = "rfy_grid",
				poolId = "rfy",
				numberOfRows = -1
			},
			{ sectionId = "favorites", numberOfRows = 1 }
		})
		local RfyGridSectionLayoutOutput = EntryLayoutOutputTestSduiPoolStore.getSectionLayoutOutput("rfy_grid")
		ExpectFunction(EntryLayoutOutputTestSduiPoolStore.getSectionLayoutOutput("rfy_grid")).toBe(RfyGridSectionLayoutOutput)
		ExpectFunction(EntryLayoutOutputTestSduiPoolStore.setSectionDisplayedRowCount).toBeNil()
		local FavoritesSectionStartRow = EntryLayoutOutputTestSduiPoolStore.getSectionStartRow("favorites")
		local config = {
			show = function(p1)
				-- upvalues: RfyGridSectionLayoutOutput (copy)
				RfyGridSectionLayoutOutput.setOccupiedRows(p1)
			end
		}
		ExpectFunction(FavoritesSectionStartRow(false)).toBe(5)
		config.show(2)
		ExpectFunction(FavoritesSectionStartRow(false)).toBe(3)
		config.show(3)
		ExpectFunction(FavoritesSectionStartRow(false)).toBe(4)
		config.show(9)
		ExpectFunction(FavoritesSectionStartRow(false)).toBe(5)
		config.show(nil)
		ExpectFunction(FavoritesSectionStartRow(false)).toBe(5)
	end)
	ItFunction("SHOULD keep every startRow at the sum of the earlier sections' allocated rows when no entry reports", function()
		-- upvalues: SduiPoolStoreModule (upval), twoColumnLayoutStore (upval), ExpectFunction (upval)
		local EntryLayoutOutputHomeTestSduiPoolStore = SduiPoolStoreModule.getSduiPoolStore("entry_layout_output_home_test")
		EntryLayoutOutputHomeTestSduiPoolStore.setLayoutStore((twoColumnLayoutStore()))
		
		local function poolOf(p1, CollectionItemSize)
			local Items = {}
			
			for i = 1, p1 do
				table.insert(Items, { id = `i{i}` })
			end
			return { items = Items, collectionItemSize = CollectionItemSize }
		end
		
		EntryLayoutOutputHomeTestSduiPoolStore.setPools({ rfy = poolOf(8, "Medium"), popular = poolOf(5, "Small") })
		EntryLayoutOutputHomeTestSduiPoolStore.setSections({
			{ sectionId = "continue", numberOfRows = 1 },
			{
				sectionId = "rfy_grid",
				poolId = "rfy",
				numberOfRows = -1
			},
			{ sectionId = "favorites", numberOfRows = 1 },
			{
				sectionId = "popular",
				poolId = "popular",
				numberOfRows = 2
			},
			{ sectionId = "footer", numberOfRows = 1 }
		})
		ExpectFunction(EntryLayoutOutputHomeTestSduiPoolStore.getSectionStartRow("continue")(false)).toBe(1)
		ExpectFunction(EntryLayoutOutputHomeTestSduiPoolStore.getSectionStartRow("rfy_grid")(false)).toBe(2)
		ExpectFunction(EntryLayoutOutputHomeTestSduiPoolStore.getSectionStartRow("favorites")(false)).toBe(6)
		ExpectFunction(EntryLayoutOutputHomeTestSduiPoolStore.getSectionStartRow("popular")(false)).toBe(7)
		ExpectFunction(EntryLayoutOutputHomeTestSduiPoolStore.getSectionStartRow("footer")(false)).toBe(9)
	end)
end)