local SduiCollections = script:FindFirstAncestor("SduiCollections")
local Parent = SduiCollections.Parent
local GetMainCollectionLayoutStoreModule = require(Parent.CollectionLayout.getMainCollectionLayoutStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local BuildSduiCollectionInfoModule = require(SduiCollections.buildSduiCollectionInfo)
local CreateChromeLayoutStoreModule = require(Parent.AppShell.createChromeLayoutStore)
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(AfterEach)
local _UDim = UDim.new(1, 72)

local function _()
	-- upvalues: CreateChromeLayoutStoreModule (copy)
	return {
		paneBounds = nil,
		chromeLayout = CreateChromeLayoutStoreModule()
	}
end

local _ = function(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

DescribeFunction("buildSduiCollectionInfo", function()
	-- upvalues: ItFunction (copy), Callback (copy), BuildSduiCollectionInfoModule (copy), _UDim (copy), CreateChromeLayoutStoreModule (copy), ExpectFunction (copy), GetMainCollectionLayoutStoreModule (copy)
	ItFunction("SHOULD send the main store's items per row for every size", function()
		-- upvalues: Callback (upval), BuildSduiCollectionInfoModule (upval), _UDim (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval), GetMainCollectionLayoutStoreModule (upval)
		Callback({ viewport = Vector2.new(1200, 800) })
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, 3, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).items_per_row).toEqual(GetMainCollectionLayoutStoreModule().getItemCountsForAllCategories(false))
	end)
	ItFunction("SHOULD hydrate more rows above the fold in a taller viewport and fewer under taller items or a top bar", function()
		-- upvalues: Callback (upval), BuildSduiCollectionInfoModule (upval), _UDim (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(1200, 3000) })
		local RowsAboveFold = BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold
		local RowsAboveFold1 = BuildSduiCollectionInfoModule("Small", UDim.new(1, 600), nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold
		local config = {
			min = Vector2.new(0, 1500),
			max = Vector2.new(1200, 3000)
		}
		local RowsAboveFold2 = BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			chromeLayout = CreateChromeLayoutStoreModule(),
			paneBounds = function()
				-- upvalues: config (copy)
				return config
			end
		}).rows_above_fold
		Callback({ viewport = Vector2.new(1200, 300) })
		local RowsAboveFold3 = BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold
		ExpectFunction(RowsAboveFold3 < RowsAboveFold).toBe(true)
		ExpectFunction(RowsAboveFold1 < RowsAboveFold).toBe(true)
		ExpectFunction(RowsAboveFold2 < RowsAboveFold).toBe(true)
		ExpectFunction(RowsAboveFold3).toBe(2)
	end)
	ItFunction("SHOULD send lua-apps' line budget (offset x lines) as the request's rows above the fold, not the drawn one", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), BuildSduiCollectionInfoModule (upval), _UDim (upval), CreateChromeLayoutStoreModule (upval)
		for i = 600, 3000, 7 do
			local _, CallbackResult2 = Callback({ viewport = Vector2.new(1200, i) })
			CallbackResult2.setTextSizeOffset(14)
			ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, 3, {
				paneBounds = nil,
				chromeLayout = CreateChromeLayoutStoreModule()
			}).rows_above_fold).toBe(BuildSduiCollectionInfoModule("Small", UDim.new(1, 114), nil, {
				paneBounds = nil,
				chromeLayout = CreateChromeLayoutStoreModule()
			}).rows_above_fold)
		end
	end)
	ItFunction("SHOULD hydrate fewer rows above the fold as the display store's text size offset grows", function()
		-- upvalues: Callback (upval), BuildSduiCollectionInfoModule (upval), _UDim (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval)
		local _, CallbackResult2 = Callback({ viewport = Vector2.new(1200, 3000) })
		local RowsAboveFold = BuildSduiCollectionInfoModule("Small", _UDim, 3, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold
		CallbackResult2.setTextSizeOffset(200)
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, 3, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold < RowsAboveFold).toBe(true)
	end)
	ItFunction("SHOULD count the content frame: from the lower of the pane top and the content bounds top to the pane bottom, less the bottom inset", function()
		-- upvalues: Callback (upval), CreateChromeLayoutStoreModule (upval), BuildSduiCollectionInfoModule (upval), ExpectFunction (upval)
		Callback({ viewport = Vector2.new(1200, 3000) })
		local _UDim = UDim.new(0, 142)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(100)
		ChromeLayoutStoreModule.setBottomInset(150)
		local config = { min = Vector2.new(400, 0), max = Vector2.new(1200, 2000) }
		local Small = BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			chromeLayout = ChromeLayoutStoreModule,
			paneBounds = function()
				-- upvalues: config (copy)
				return config
			end
		})
		ExpectFunction(Small.rows_above_fold).toBe(9)
		Callback({ viewport = Vector2.new(1200, 1750) })
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold).toBe(Small.rows_above_fold)
	end)
	ItFunction("SHOULD count the rows that show under the bottom device inset when the content bleeds under it", function()
		-- upvalues: Callback (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval), BuildSduiCollectionInfoModule (upval)
		Callback({ viewport = Vector2.new(1200, 3000) })
		local _UDim = UDim.new(0, 142)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(100)
		ChromeLayoutStoreModule.setContentBleed({ top = 0, bottom = 100 })
		ChromeLayoutStoreModule.setBottomInset(200)
		local config = { min = Vector2.new(0, 0), max = Vector2.new(1200, 2000) }
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			chromeLayout = ChromeLayoutStoreModule,
			paneBounds = function()
				-- upvalues: config (copy)
				return config
			end
		}).rows_above_fold).toBe(10)
	end)
	ItFunction("SHOULD take a shown screen-bottom reserve once: the bottom inset counts it, the pane reaches the screen bottom", function()
		-- upvalues: Callback (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval), BuildSduiCollectionInfoModule (upval)
		Callback({ viewport = Vector2.new(1200, 3000) })
		local _UDim = UDim.new(0, 142)
		local ChromeLayoutStoreModule = CreateChromeLayoutStoreModule()
		ChromeLayoutStoreModule.setHeight(100)
		ChromeLayoutStoreModule.setBottomInset(350)
		ChromeLayoutStoreModule.setScreenBottomReservedHeight(200)
		local config = { min = Vector2.new(0, 0), max = Vector2.new(1200, 3000) }
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			chromeLayout = ChromeLayoutStoreModule,
			paneBounds = function()
				-- upvalues: config (copy)
				return config
			end
		}).rows_above_fold).toBe(13)
	end)
	ItFunction("SHOULD end a transient's fold at the bottom of the device safe area, not the screen bottom", function()
		-- upvalues: Callback (upval), BuildSduiCollectionInfoModule (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval)
		local _UDim = UDim.new(0, 142)
		Callback({ viewport = Vector2.new(1200, 2500) })
		local RowsAboveFold = BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold
		Callback({ viewport = Vector2.new(1200, 3000) })
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold).never.toBe(RowsAboveFold)
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule({
				getViewportSize = function(): Vector2
					return Vector2.new(1200, 2500)
				end
			})
		}).rows_above_fold).toBe(RowsAboveFold)
	end)
	ItFunction("SHOULD end a spotlight's fold at the bottom of its area, from the area's own origin", function()
		-- upvalues: Callback (upval), BuildSduiCollectionInfoModule (upval), CreateChromeLayoutStoreModule (upval), ExpectFunction (upval)
		local _UDim = UDim.new(0, 142)
		Callback({ viewport = Vector2.new(1200, 2200) })
		local RowsAboveFold = BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold
		Callback({ viewport = Vector2.new(1200, 3000) })
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule({
				getViewportSize = function(): Vector2
					return Vector2.new(1200, 2200)
				end,
				getViewportOrigin = function(): Vector2
					return Vector2.new(0, 150)
				end
			})
		}).rows_above_fold).toBe(RowsAboveFold)
	end)
	ItFunction("SHOULD ask the two-row minimum when the content frame is empty (a pane with no height)", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), BuildSduiCollectionInfoModule (upval), _UDim (upval), CreateChromeLayoutStoreModule (upval)
		Callback({ viewport = Vector2.new(1200, 3000) })
		local config = { min = Vector2.new(0, 3000), max = Vector2.new(0, 3000) }
		ExpectFunction(BuildSduiCollectionInfoModule("Small", _UDim, nil, {
			chromeLayout = CreateChromeLayoutStoreModule(),
			paneBounds = function()
				-- upvalues: config (copy)
				return config
			end
		}).rows_above_fold).toBe(2)
	end)
	ItFunction("SHOULD count the page's margins in the item width: 128 px items at a 1200 px region", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), BuildSduiCollectionInfoModule (upval), CreateChromeLayoutStoreModule (upval)
		Callback({ viewport = Vector2.new(1200, 558) })
		ExpectFunction(BuildSduiCollectionInfoModule("Small", UDim.new(1, 0), nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold).toBe(4)
	end)
	ItFunction("SHOULD cap the item width at the composition's max width: 177.6 px items on a 5000 px region", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), BuildSduiCollectionInfoModule (upval), CreateChromeLayoutStoreModule (upval)
		Callback({ viewport = Vector2.new(5000, 754) })
		ExpectFunction(BuildSduiCollectionInfoModule("Small", UDim.new(1, 0), nil, {
			paneBounds = nil,
			chromeLayout = CreateChromeLayoutStoreModule()
		}).rows_above_fold).toBe(4)
	end)
end)