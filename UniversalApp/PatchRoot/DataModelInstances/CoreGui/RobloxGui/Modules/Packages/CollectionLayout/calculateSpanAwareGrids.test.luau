local Parent = script:FindFirstAncestor("CollectionLayout").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ProcessOneGridFunction = require(script.Parent.calculateSpanAwareGrids).processOneGrid
local SetGridDiagnosticsFunction = require(script.Parent.gridDiagnostics).setGridDiagnostics
local Callback = FakeRuntimeHostsModule(AfterEach)
BeforeEachFunction(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local config = {
	TwoByOneTile = { colSpan = 2, rowSpan = 1 },
	EmphasisTile = { colSpan = 2, rowSpan = 2 }
}

local function testGetSpanConfig(p1)
	-- upvalues: config (copy)
	local Entry = if p1 and p1.componentType then config[p1.componentType] else nil
	
	return if p1 and Entry then {
		colSpan = Entry.colSpan,
		rowSpan = Entry.rowSpan,
		minRowPadding = tonumber(p1.minRowPadding) or 0,
		alignmentType = p1.alignmentType
	} else nil
end

local function _(p1, p2, p3, p4)
	-- upvalues: ProcessOneGridFunction (copy), testGetSpanConfig (copy)
	return ProcessOneGridFunction(p1, 1, {}, p3, p2, testGetSpanConfig, p4)
end

local _ = function(Text: number, List)
	local config = { universeId = Text * 100, name = "Game " .. Text }
	
	if List then
		for i, value in List do
			config[i] = value
		end
	end
	return config
end

local _ = function(Text: number, AlignmentType, p1)
	local config = {
		componentType = "TwoByOneTile",
		alignmentType = AlignmentType,
		minRowPadding = p1 or 0
	}
	local config1 = { universeId = Text * 100, name = "Game " .. Text }
	
	if config then
		for i, value in config do
			config1[i] = value
		end
	end
	return config1
end

local _ = function(Text: number, p2)
	local config = { componentType = "EmphasisTile", minRowPadding = p2 or 0 }
	local config1 = { universeId = Text * 100, name = "Game " .. Text }
	
	if config then
		for i, value in config do
			config1[i] = value
		end
	end
	return config1
end

DescribeFunction("processOneGrid", function()
	-- upvalues: DescribeFunction (copy), ItFunction (copy), ProcessOneGridFunction (copy), testGetSpanConfig (copy), ExpectFunction (copy), Jest (copy), SetGridDiagnosticsFunction (copy)
	DescribeFunction("layout output", function()
		-- upvalues: ItFunction (upval), ProcessOneGridFunction (upval), testGetSpanConfig (upval), ExpectFunction (upval)
		ItFunction("SHOULD mark shadow cells as -1 for a 2x1 tile placed at row start", function()
			-- upvalues: ProcessOneGridFunction (upval), testGetSpanConfig (upval), ExpectFunction (upval)
			local t = {}
			local config = {
				componentType = "TwoByOneTile",
				alignmentType = nil,
				minRowPadding = 0
			}
			local config1 = { universeId = 100, name = "Game " .. 1 }
			
			if config then
				for i, value in config do
					config1[i] = value
				end
			end
			t[1] = config1
			t[2] = { universeId = 200, name = "Game " .. 2 }
			t[3] = { universeId = 300, name = "Game " .. 3 }
			local ProcessOneGridResult = ProcessOneGridFunction(t, 1, {}, 3, 2, testGetSpanConfig, nil)
			ExpectFunction(ProcessOneGridResult.layout).toEqual({ [1] = { [1] = 1, [2] = -1, [3] = 2 }, [2] = { [1] = 3 } })
			ExpectFunction(#ProcessOneGridResult.layout).toBe(2)
		end)
		ItFunction("SHOULD reflect hole-filling in layout when 2x1 defers and 1x1s fill the gap", function()
			-- upvalues: ProcessOneGridFunction (upval), testGetSpanConfig (upval), ExpectFunction (upval)
			local t = {}
			local config = { universeId = 100, name = "Game " .. 1 }
			local config1 = { universeId = 200, name = "Game " .. 2 }
			local config2 = {
				componentType = "TwoByOneTile",
				alignmentType = nil,
				minRowPadding = 0
			}
			local config3 = { universeId = 300, name = "Game " .. 3 }
			
			if config2 then
				for i, value in config2 do
					config3[i] = value
				end
			end
			t[1] = config
			t[2] = config1
			t[3] = config3
			t[4] = { universeId = 400, name = "Game " .. 4 }
			t[5] = { universeId = 500, name = "Game " .. 5 }
			local ProcessOneGridResult = ProcessOneGridFunction(t, 1, {}, 3, 2, testGetSpanConfig, nil)
			ExpectFunction(ProcessOneGridResult.layout).toEqual({
				[1] = { [1] = 1, [2] = 2, [3] = 4 },
				[2] = { [1] = 3, [2] = -1, [3] = 5 }
			})
			ExpectFunction(#ProcessOneGridResult.layout).toBe(2)
		end)
		ItFunction("SHOULD reject span tile when its rowSpan would exceed maxRows and carry it over", function()
			-- upvalues: ProcessOneGridFunction (upval), testGetSpanConfig (upval), ExpectFunction (upval)
			local t = {}
			local config = { componentType = "EmphasisTile", minRowPadding = 0 }
			local config1 = { universeId = 100, name = "Game " .. 1 }
			
			if config then
				for i, value in config do
					config1[i] = value
				end
			end
			t[1] = config1
			t[2] = { universeId = 200, name = "Game " .. 2 }
			t[3] = { universeId = 300, name = "Game " .. 3 }
			t[4] = { universeId = 400, name = "Game " .. 4 }
			t[5] = { universeId = 500, name = "Game " .. 5 }
			local ProcessOneGridResult = ProcessOneGridFunction(t, 1, {}, 3, 1, testGetSpanConfig, nil)
			local ProcessOneGridResult1 = ProcessOneGridFunction(t, ProcessOneGridResult.nextStartIndex, ProcessOneGridResult.pendingSpanTiles, 3, 2, testGetSpanConfig)
			ExpectFunction(ProcessOneGridResult.layout).toEqual({ [1] = { [1] = 2, [2] = 3, [3] = 4 } })
			ExpectFunction(#ProcessOneGridResult.layout).toBe(1)
			ExpectFunction(ProcessOneGridResult1.layout).toEqual({
				[1] = { [1] = 1, [2] = -1, [3] = 5 },
				[2] = { [1] = -1, [2] = -1 }
			})
			ExpectFunction(#ProcessOneGridResult1.layout).toBe(2)
		end)
		ItFunction("SHOULD drop a span tile wider than the grid and keep filling with 1x1s", function()
			-- upvalues: ProcessOneGridFunction (upval), testGetSpanConfig (upval), ExpectFunction (upval)
			local t = {}
			local config = { universeId = 100, name = "Game " .. 1 }
			local config1 = {
				componentType = "TwoByOneTile",
				alignmentType = nil,
				minRowPadding = 0
			}
			local config2 = { universeId = 200, name = "Game " .. 2 }
			
			if config1 then
				for i, value in config1 do
					config2[i] = value
				end
			end
			t[1] = config
			t[2] = config2
			t[3] = { universeId = 300, name = "Game " .. 3 }
			local ProcessOneGridResult = ProcessOneGridFunction(t, 1, {}, 1, 3, testGetSpanConfig, nil)
			ExpectFunction(ProcessOneGridResult.layout).toEqual({ [1] = { [1] = 1 }, [2] = { [1] = 3 } })
			ExpectFunction(#ProcessOneGridResult.layout).toBe(2)
		end)
		ItFunction("SHOULD place many deferred span tiles in FIFO order across a wide grid", function()
			-- upvalues: ProcessOneGridFunction (upval), testGetSpanConfig (upval), ExpectFunction (upval)
			local t = {}
			local config = {
				componentType = "TwoByOneTile",
				alignmentType = "RightPin",
				minRowPadding = 0
			}
			local config1 = { universeId = 100, name = "Game " .. 1 }
			
			if config then
				for i, value in config do
					config1[i] = value
				end
			end
			local config2 = {
				componentType = "TwoByOneTile",
				alignmentType = "RightPin",
				minRowPadding = 0
			}
			local config21 = { universeId = 200, name = "Game " .. 2 }
			
			if config2 then
				for i1, value1 in config2 do
					config21[i1] = value1
				end
			end
			t[1] = config1
			t[2] = config21
			t[3] = { universeId = 300, name = "Game " .. 3 }
			t[4] = { universeId = 400, name = "Game " .. 4 }
			t[5] = { universeId = 500, name = "Game " .. 5 }
			t[6] = { universeId = 600, name = "Game " .. 6 }
			local ProcessOneGridResult = ProcessOneGridFunction(t, 1, {}, 3, 4, testGetSpanConfig, nil)
			ExpectFunction(ProcessOneGridResult.layout).toEqual({
				[1] = { [1] = 3, [2] = 1, [3] = -1 },
				[2] = { [1] = 4, [2] = 2, [3] = -1 },
				[3] = { [1] = 5, [2] = 6 }
			})
			ExpectFunction(#ProcessOneGridResult.layout).toBe(3)
		end)
	end)
	DescribeFunction("diagnostics", function()
		-- upvalues: ExpectFunction (upval), ItFunction (upval), Jest (upval), ProcessOneGridFunction (upval), testGetSpanConfig (upval), SetGridDiagnosticsFunction (upval)
		local function _()
			return {
				{ universeId = 100, name = "Game " .. 1 },
				false,
				{ universeId = 300, name = "Game " .. 3 }
			}
		end
		
		local function expectInvalidEntryReported(FnResult)
			-- upvalues: ExpectFunction (upval)
			ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
			ExpectFunction(FnResult).toHaveBeenCalledWith("CalculateSpanAwareGrids_InvalidEntry", "calculateSpanAwareGrids called with an invalid entry", {
				allEntriesCount = 3,
				indexInAllEntries = 2,
				itemsPerRow = 3
			})
		end
		
		ItFunction("SHOULD report an invalid entry through the diagnostics argument", function()
			-- upvalues: Jest (upval), ProcessOneGridFunction (upval), testGetSpanConfig (upval), expectInvalidEntryReported (copy), ExpectFunction (upval)
			local FnResult = Jest.fn()
			local ProcessOneGridResult = ProcessOneGridFunction({
				{ universeId = 100, name = "Game " .. 1 },
				false,
				{ universeId = 300, name = "Game " .. 3 }
			}, 1, {}, 3, 2, testGetSpanConfig, { reportDiagnostic = Jest.fn(), reportError = FnResult })
			expectInvalidEntryReported(FnResult)
			ExpectFunction(ProcessOneGridResult.layout).toEqual({ [1] = { [1] = 1, [2] = 3 } })
		end)
		ItFunction("SHOULD report an invalid entry through the host slot when no argument is passed", function()
			-- upvalues: Jest (upval), SetGridDiagnosticsFunction (upval), ProcessOneGridFunction (upval), testGetSpanConfig (upval), expectInvalidEntryReported (copy)
			local FnResult = Jest.fn()
			SetGridDiagnosticsFunction({ reportDiagnostic = Jest.fn(), reportError = FnResult })
			local _ = ProcessOneGridFunction({
				{ universeId = 100, name = "Game " .. 1 },
				false,
				{ universeId = 300, name = "Game " .. 3 }
			}, 1, {}, 3, 2, testGetSpanConfig, nil)
			expectInvalidEntryReported(FnResult)
		end)
	end)
end)