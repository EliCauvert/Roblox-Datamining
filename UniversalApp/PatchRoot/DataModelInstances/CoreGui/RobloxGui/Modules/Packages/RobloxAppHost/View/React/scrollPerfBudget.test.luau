local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PageFrameMockFunction = require(Parent.Dev.PageRuntimeDev.View.React.pageFrameMock).pageFrameMock
JestGlobalsModule.jest.mock(Parent.PageRuntime.View.React.PageFrame, function()
	-- upvalues: PageFrameMockFunction (copy), JestGlobalsModule (copy), Parent (copy)
	return PageFrameMockFunction(JestGlobalsModule.jest.requireActual(Parent.PageRuntime.View.React.PageFrame))
end)
local ScrollPerfHarnessModule = require(script.Parent.scrollPerfHarness)
local SeeAllTileModule = require(Parent.CollectionViews.Components.SeeAllTile)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateScrollProbeModule = require(Parent.Dev.PageRuntimeDev.View.React.createScrollProbe)
local FormatProfileFunction = require(Parent.Dev.PageRuntimeDev.profileDepths).formatProfile
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local v1 = nil
AfterEachFunction(function()
	-- upvalues: v1 (ref)
	if v1 then
		v1.cleanup()
		v1 = nil
	end
end)

local function _(p1: number): number
	return math.ceil(p1 * 1.25) + 5
end

local _ = function(p1, p2, p3, p4, p5)
	if p5 < p4 then
		error(`{p1}, depth {p2}: {p3} {p4} is over its budget {p5}`)
	end
end

local function steadySteps(p1)
	local t = {}
	
	for i in p1.vertical do
		t[i] = 0
	end
	for i1, value in p1.perStep do
		if p1.rowCounts[i1 + 1] == p1.rowCounts[i1] then
			for i2, value1 in value do
				t[i2] += value1
			end
		end
	end
	return t
end

local _ = function(p2, p3)
	-- upvalues: steadySteps (copy)
	local SteadyStepsResult = steadySteps(p2)
	
	return SteadyStepsResult[p3] / math.max(SteadyStepsResult.mounts, 1)
end

local _ = function(List, Depth)
	for _, value in List do
		if value.depth == Depth then
			return value
		end
	end
	error(`no profile at depth {Depth}`)
end

local list = { "computedRuns", "effectRuns" }

local function checkHorizontal(p2, ProfileResult)
	-- upvalues: ExpectFunction (copy)
	local value1 = nil
	for _, value in ProfileResult do
		if value.depth == 10 then
			value1 = value
			local Horizontal = value1.horizontal
			assert(Horizontal ~= nil, `{p2}: no carousel in view at depth 10`)
			
			for _, value2 in ProfileResult do
				local Horizontal1 = value2.horizontal
				assert(Horizontal1 ~= nil, `{p2}: no carousel in view at depth {value2.depth}`)
				ExpectFunction(Horizontal1.counts.rowRenders).toBe(0)
				
				for _, value3 in { "computedRuns", "effectRuns", "inputSets" } do
					local HorizontalName: string = `{p2} horizontal`
					local Depth = value2.depth
					local Count = Horizontal1.counts[value3]
					local NewCeiled = math.ceil(Horizontal.counts[value3] * 1.25) + 5
					
					if NewCeiled < Count then
						error(`{HorizontalName}, depth {Depth}: {value3} {Count} is over its budget {NewCeiled}`)
					end
				end
			end
			return
		end
	end
	error(`no profile at depth {10}`)
	value1 = nil
end

local function checkPerBind(p3, ProfileResult, ProfileResult1, Callback)
	-- upvalues: steadySteps (copy), list (copy)
	for _, value in ProfileResult do
		local SteadyStepsResult = steadySteps(value)
		local NewMounts = SteadyStepsResult.mounts * 1 + (if Callback == nil then 0 else Callback(value.depth))
		local Depth = value.depth
		local RowRenders = SteadyStepsResult.rowRenders
		
		if NewMounts < RowRenders then
			error(`{p3}, depth {Depth}: row renders (one per bind) {RowRenders} is over its budget {NewMounts}`)
		end
		for _, value1 in list do
			local value3 = nil
			for _, value2 in ProfileResult1 do
				if value2.depth == 10 then
					value3 = value2
					local SteadyStepsResult1 = steadySteps(value3)
					local SteadyStepsResultEntryRatio = SteadyStepsResult1[value1] / math.max(SteadyStepsResult1.mounts, 1)
					local value5 = nil
					
					for _, value4 in ProfileResult1 do
						if value4.depth == 50 then
							value5 = value4
							local SteadyStepsResult2 = steadySteps(value5)
							local Largest = math.max(SteadyStepsResultEntryRatio, SteadyStepsResult2[value1] / math.max(SteadyStepsResult2.mounts, 1))
							local Depth1 = value.depth
							local BindName: string = `{value1} per bind`
							local SteadyStepsResult3 = steadySteps(value)
							local SteadyStepsResultEntryRatio1 = SteadyStepsResult3[value1] / math.max(SteadyStepsResult3.mounts, 1)
							local NewCeiled = math.ceil(Largest * 1.25) + 5
							
							if NewCeiled < SteadyStepsResultEntryRatio1 then
								error(`{p3}, depth {Depth1}: {BindName} {SteadyStepsResultEntryRatio1} is over its budget {NewCeiled}`)
							end
						else
							continue
						end
					end
					error(`no profile at depth {50}`)
					value5 = nil
				else
					continue
				end
			end
			error(`no profile at depth {10}`)
			value3 = nil
		end
	end
end

local _ = function(p4): number
	-- upvalues: steadySteps (copy)
	local SteadyStepsResult = steadySteps(p4)
	
	return (math.max(SteadyStepsResult.rowRenders - SteadyStepsResult.mounts * 1, 0))
end

local Callback = FakeRuntimeHostsModule(AfterEachFunction)
DescribeFunction("scroll budget", function()
	-- upvalues: ItFunction (copy), ScrollPerfHarnessModule (copy), v1 (ref), ExpectFunction (copy), FormatProfileFunction (copy), checkPerBind (copy), checkHorizontal (copy), Callback (copy), CreateScrollProbeModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy), FoundationModule (copy), SeeAllTileModule (copy), steadySteps (copy)
	ItFunction("Charts List: per bind, flat in depth and in total rows; horizontal renders no row", function()
		-- upvalues: ScrollPerfHarnessModule (upval), v1 (upval), ExpectFunction (upval), FormatProfileFunction (upval), checkPerBind (upval), checkHorizontal (upval)
		local OpenChartsListResult = ScrollPerfHarnessModule.openChartsList(60, 40)
		v1 = OpenChartsListResult
		local ProfileResult = OpenChartsListResult.profile({ 10, 50 })
		OpenChartsListResult.cleanup()
		v1 = nil
		local OpenChartsListResult1 = ScrollPerfHarnessModule.openChartsList(300, 40)
		v1 = OpenChartsListResult1
		local ProfileResult1 = OpenChartsListResult1.profile({ 10, 50, 200 })
		local value1 = nil
		
		for _, value in ProfileResult1 do
			if value.depth == 200 then
				value1 = value
				ExpectFunction(value1.visitedAfter >= 200).toBe(true)
				print("BUDGET Charts", OpenChartsListResult.rows(), OpenChartsListResult1.rows())
				
				for _, value2 in FormatProfileFunction("Charts-40tiles-60rows", ProfileResult) do
					if string.find(value2, "-src", 1, true) == nil then
						print(value2)
					end
				end
				checkPerBind("Charts 60 -> 300 rows", ProfileResult1, ProfileResult)
				checkHorizontal("Charts", ProfileResult1)
				
				return
			end
		end
		error(`no profile at depth {200}`)
		value1 = nil
	end, 400000)
	ItFunction("a tile's text costs what a bare Foundation Text costs per label", function()
		-- upvalues: Callback (upval), CreateScrollProbeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval), SeeAllTileModule (upval)
		Callback({
			localeTables = {
				["en-us"] = { ["Feature.Home.ActionSeeAll"] = "See all" }
			}
		})
		
		local function counted(Callback)
			-- upvalues: CreateScrollProbeModule (upval), ReactTestingLibraryModule (upval), TypedReactModule (upval), FoundationModule (upval)
			local t = {}
			
			for i = 1, 20 do
				t[`Item{i}`] = Callback(i)
			end
			local ScrollProbeModule = CreateScrollProbeModule(ReactTestingLibraryModule.act)
			ScrollProbeModule.install()
			local SnapshotResult = ScrollProbeModule.snapshot()
			ReactTestingLibraryModule.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, {}, {
				Frame = TypedReactModule.createElement("Frame", { Size = UDim2.fromOffset(700, 500) }, t)
			}))
			local SinceResult = ScrollProbeModule.since(SnapshotResult)
			ScrollProbeModule.uninstall()
			ReactTestingLibraryModule.cleanup()
			
			return SinceResult
		end
		
		local CountedResult = counted(function(LayoutOrder)
			-- upvalues: TypedReactModule (upval), FoundationModule (upval)
			return TypedReactModule.createElement(FoundationModule.Text, {
				Text = "See all",
				tag = "text-body-medium",
				LayoutOrder = LayoutOrder
			})
		end)
		local ReactResult = SeeAllTileModule.react()
		local CountedResult1 = counted(function(LayoutOrder)
			-- upvalues: TypedReactModule (upval), ReactResult (copy)
			return TypedReactModule.createElement(ReactResult, {
				title = "See all",
				onActivated = function() end,
				layoutOrder = LayoutOrder
			})
		end)
		
		for _, value in { "computedRuns", "effectRuns", "inputSets" } do
			local LabelName: string = `{value} per label`
			local CountedResultEntryRatio = CountedResult1[value] / 20
			local NewCeiled = math.ceil(CountedResult[value] / 20 * 1.25) + 5
			
			if NewCeiled < CountedResultEntryRatio then
				error(`tile text, depth {20}: {LabelName} {CountedResultEntryRatio} is over its budget {NewCeiled}`)
			end
		end
	end, 60000)
	ItFunction("MockListPage: per bind flat in depth; a load-more sets no carousel's inputs to a new value", function()
		-- upvalues: ScrollPerfHarnessModule (upval), v1 (upval), ExpectFunction (upval), steadySteps (upval), checkPerBind (upval), checkHorizontal (upval)
		local OpenMockListPageResult = ScrollPerfHarnessModule.openMockListPage(480)
		v1 = OpenMockListPageResult
		local ProfileResult = OpenMockListPageResult.profile({ 10, 50, 200 })
		OpenMockListPageResult.cleanup()
		v1 = nil
		local OpenMockListPageResult1 = ScrollPerfHarnessModule.openMockListPage()
		v1 = OpenMockListPageResult1
		local ProfileResult1 = OpenMockListPageResult1.profile({ 10, 50, 200 })
		local value1 = nil
		
		for _, value in ProfileResult1 do
			if value.depth == 200 then
				value1 = value
				ExpectFunction(value1.visitedAfter >= 200).toBe(true)
				
				for _, value2 in ProfileResult do
					local Depth = value2.depth
					local RowRenders = steadySteps(value2).rowRenders
					local NewMounts = steadySteps(value2).mounts * 1 + 3
					
					if NewMounts < RowRenders then
						error(`MockListPage baseline, depth {Depth}: row renders (one per bind plus E50) {RowRenders} is over its budget {NewMounts}`)
					end
				end
				checkPerBind("MockListPage", ProfileResult1, ProfileResult1, function(Depth): number
					-- upvalues: ProfileResult (copy), steadySteps (upval)
					local value1 = nil
					for _, value in ProfileResult do
						if value.depth == Depth then
							value1 = value
							local SteadyStepsResult = steadySteps(value1)
							
							return (math.max(SteadyStepsResult.rowRenders - SteadyStepsResult.mounts * 1, 0))
						end
					end
					error(`no profile at depth {Depth}`)
					value1 = nil
				end)
				checkHorizontal("MockListPage", ProfileResult1)
				local v2 = false
				
				for _, value3 in ProfileResult1 do
					local Depth = value3.depth
					local InputChanges: number = value3.vertical.inputChanges
					
					if InputChanges > 0 then
						error(`MockListPage, depth {Depth}: inputs set to a new value (load-more included) {InputChanges} is over its budget {0}`)
					end
					v2 = v2 or value3.rowCounts[1] < value3.rowCounts[#value3.rowCounts]
				end
				ExpectFunction(v2).toBe(true)
				
				return
			end
		end
		error(`no profile at depth {200}`)
		value1 = nil
	end, 400000)
	ItFunction("Charts List: a load-more's work does not grow with the rows the list already holds", function()
		-- upvalues: ScrollPerfHarnessModule (upval), v1 (upval), ExpectFunction (upval)
		local List = {}
		
		for _, value in { { rows = 60, depth = 20 }, { rows = 150, depth = 50 } } do
			local OpenChartsListResult = ScrollPerfHarnessModule.openChartsList(value.rows, nil)
			v1 = OpenChartsListResult
			OpenChartsListResult.profile({ value.depth })
			local DataUpdatedTimestampResult = OpenChartsListResult.dataUpdatedTimestamp()
			local SduiContextResult = OpenChartsListResult.sduiContext()
			local More = OpenChartsListResult.loadMore(20)
			local Message: string = `Charts load-more at {value.rows} rows`
			local Depth = value.depth
			local InputChanges: number = More.inputChanges
			
			if InputChanges > 22 then
				error(`{Message}, depth {Depth}: inputs set to a new value {InputChanges} is over its budget {22}`)
			end
			ExpectFunction(OpenChartsListResult.dataUpdatedTimestamp()).toBe(DataUpdatedTimestampResult)
			ExpectFunction(OpenChartsListResult.sduiContext()).toBe(SduiContextResult)
			table.insert(List, More.computedRuns)
			OpenChartsListResult.cleanup()
			v1 = nil
		end
		local Entry = List[2]
		local NewEntry = List[1] + 568
		
		if NewEntry < Entry then
			error(`Charts load-more, 150 rows against 60, depth {50}: computed runs {Entry} is over its budget {NewEntry}`)
		end
	end, 400000)
end)