local JestGlobalsModule = require(script:FindFirstAncestor("TimeToInteractiveTracker").Parent.Dev.JestGlobals)
local MilestoneUtilitiesModule = require(script.Parent.MilestoneUtilities)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("MilestoneUtilities known members", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), MilestoneUtilitiesModule (copy)
	ItFunction("lists every member of the Milestone constants type", function()
		-- upvalues: ExpectFunction (upval), MilestoneUtilitiesModule (upval)
		local List = {}
		
		for i in table.clone({
			RenderStarted = "RenderStarted",
			SurfaceMounted = "SurfaceMounted",
			FunctionallyReady = "FunctionallyReady",
			SurfaceReady = "SurfaceReady",
			NavigationCommitted = "NavigationCommitted",
			PrimaryDataStarted = { Name = "PrimaryDataStarted", Subphase = {} },
			PrimaryDataReady = { Name = "PrimaryDataReady", Subphase = {} },
			DataProcessingStarted = { Name = "DataProcessingStarted", Subphase = {} },
			DataProcessingCompleted = { Name = "DataProcessingCompleted", Subphase = {} }
		}) do
			table.insert(List, i)
		end
		table.sort(List)
		ExpectFunction(MilestoneUtilitiesModule.knownMilestoneMembers()).toEqual(List)
	end)
end)