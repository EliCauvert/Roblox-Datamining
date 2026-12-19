local Parent = script:FindFirstAncestor("CollectionLayout").Parent
local ExpandGridRowsModule = require(Parent.CollectionLayout.expandGridRows)
local ProcessOneGridFunction = require(Parent.CollectionLayout.calculateSpanAwareGrids).processOneGrid
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function layoutOf(p1, p2, p3)
	-- upvalues: ProcessOneGridFunction (copy)
	local t = {}
	
	for i = 1, p1 do
		t[i] = { id = i }
	end
	return ProcessOneGridFunction(t, 1, {}, p2, 100, function(_, p4)
		-- upvalues: p3 (copy)
		local RowSpan = p3[p4]
		
		return if RowSpan then { colSpan = 1, minRowPadding = 0, rowSpan = RowSpan } else nil
	end).layout
end

local function expand(Layout, p4, DisplayedRowCount)
	-- upvalues: ExpandGridRowsModule (copy)
	return ExpandGridRowsModule({
		key = "grid",
		rowHeight = 100,
		verticalGap = 10,
		headerHeight = 30,
		showMoreHeight = 40,
		headerGap = 7,
		showMoreGap = 9,
		layout = Layout,
		getRowSpan = function(p5)
			-- upvalues: p4 (copy)
			return p4[p5] or 1
		end,
		displayedRowCount = DisplayedRowCount
	})
end

local Callback = FakeRuntimeHostsModule(AfterEach)
DescribeFunction("expandGridRows", function()
	-- upvalues: BeforeEachFunction (copy), Callback (copy), ItFunction (copy), expand (copy), layoutOf (copy), ExpectFunction (copy), CountNodesModule (copy)
	BeforeEachFunction(function()
		-- upvalues: Callback (upval)
		Callback({})
	end)
	ItFunction("gives a header, one band per row, and a show-more row while rows remain", function()
		-- upvalues: expand (upval), layoutOf (upval), ExpectFunction (upval)
		local ExpandResult = expand(layoutOf(6, 2, {}), {}, 2)
		ExpectFunction(#ExpandResult).toBe(4)
		ExpectFunction(ExpandResult[1]).toEqual({
			kind = "header",
			key = "grid:header",
			estimatedHeight = 30
		})
		ExpectFunction(ExpandResult[2]).toEqual({
			kind = "band",
			key = "grid:band1",
			firstIndex = 1,
			lastIndex = 1,
			estimatedHeight = 100,
			gapBefore = 7
		})
		ExpectFunction(ExpandResult[3].key).toBe("grid:band2")
		ExpectFunction(ExpandResult[3].gapBefore).toBe(10)
		ExpectFunction(ExpandResult[4]).toEqual({
			kind = "showMore",
			key = "grid:showMore",
			estimatedHeight = 40,
			gapBefore = 9
		})
	end)
	ItFunction("keeps a spanning tile's rows in one band, with the gaps between them", function()
		-- upvalues: expand (upval), layoutOf (upval), ExpectFunction (upval)
		local config = { [1] = 3 }
		local ExpandResult = expand(layoutOf(8, 2, config), config, 3)
		ExpectFunction(ExpandResult[2].firstIndex).toBe(1)
		ExpectFunction(ExpandResult[2].lastIndex).toBe(3)
		ExpectFunction(ExpandResult[2].estimatedHeight).toBe(320)
	end)
	ItFunction("stops a band at the revealed rows when a spanning tile crosses them", function()
		-- upvalues: expand (upval), layoutOf (upval), ExpectFunction (upval)
		local config = { [1] = 3 }
		local ExpandResult = expand(layoutOf(8, 2, config), config, 1)
		ExpectFunction(ExpandResult[2].firstIndex).toBe(1)
		ExpectFunction(ExpandResult[2].lastIndex).toBe(1)
		ExpectFunction(ExpandResult[2].estimatedHeight).toBe(100)
		ExpectFunction(ExpandResult[3].kind).toBe("showMore")
	end)
	ItFunction("appends bands on a reveal and drops the show-more row when nothing remains", function()
		-- upvalues: layoutOf (upval), expand (upval), ExpectFunction (upval)
		local LayoutOfResult = layoutOf(6, 2, {})
		local ExpandResult = expand(LayoutOfResult, {}, 2)
		local ExpandResult1 = expand(LayoutOfResult, {}, 3)
		
		for i, value in ExpandResult do
			if value.kind ~= "showMore" then
				ExpectFunction(ExpandResult1[i]).toEqual(value)
			end
		end
		ExpectFunction(ExpandResult1[#ExpandResult1].kind).toBe("band")
	end)
	ItFunction("SHOULD hold no more scroll subscriptions than lua-apps' grid (3) and make no effect to expand the rows", function()
		-- upvalues: layoutOf (upval), CountNodesModule (upval), expand (upval), ExpectFunction (upval)
		local LayoutOfResult = layoutOf(12, 3, {})
		ExpectFunction(CountNodesModule(function()
			-- upvalues: expand (upval), LayoutOfResult (copy)
			expand(LayoutOfResult, {}, 2)
			expand(LayoutOfResult, {}, 3)
		end).effects).toBeLessThanOrEqual(3)
	end)
end)