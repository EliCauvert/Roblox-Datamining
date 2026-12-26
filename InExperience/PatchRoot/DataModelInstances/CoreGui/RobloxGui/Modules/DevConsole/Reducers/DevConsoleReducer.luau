-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent
local DevConsoleDisplayOptionsModule = require(Parent.DevConsoleDisplayOptions)
local MainViewModule = require(Parent.MainView)
local MemoryDataModule = require(Parent.MemoryData)
local NetworkDataModule = require(Parent.NetworkData)
local ScriptsDataModule = require(Parent.ScriptsData)
local DataStoresDataModule = require(Parent.DataStoresData)
local ServerStatsDataModule = require(Parent.ServerStatsData)
local ServerJobsDataModule = require(Parent.ServerJobsData)
local ActionBindingsDataModule = require(Parent.ActionBindingsData)
local MicroProfilerModule = require(Parent.MicroProfiler)
local DebugVisualizationsDataModule = require(Parent.DebugVisualizationsData)
local ScriptProfilerModule = require(Parent.ScriptProfiler)
local LuauHeapModule = require(Parent.LuauHeap)

return function(p1, p2)
	-- upvalues: DevConsoleDisplayOptionsModule (copy), MainViewModule (copy), MemoryDataModule (copy), NetworkDataModule (copy), ScriptsDataModule (copy), DataStoresDataModule (copy), ServerStatsDataModule (copy), ServerJobsDataModule (copy), ActionBindingsDataModule (copy), MicroProfilerModule (copy), DebugVisualizationsDataModule (copy), ScriptProfilerModule (copy), LuauHeapModule (copy)
	local p3 = p1 or {}
	
	return {
		DisplayOptions = DevConsoleDisplayOptionsModule(p3.DisplayOptions, p2),
		MainView = MainViewModule(p3.MainView, p2),
		MemoryData = MemoryDataModule(p3.MemoryData, p2),
		NetworkData = NetworkDataModule(p3.NetworkData, p2),
		ScriptsData = ScriptsDataModule(p3.ScriptsData, p2),
		DataStoresData = DataStoresDataModule(p3.DataStoresData, p2),
		ServerStatsData = ServerStatsDataModule(p3.ServerStatsData, p2),
		ServerJobsData = ServerJobsDataModule(p3.ServerJobsData, p2),
		ActionBindingsData = ActionBindingsDataModule(p3.ActionBindingsData, p2),
		MicroProfiler = MicroProfilerModule(p3.MicroProfiler, p2),
		DebugVisualizationsData = DebugVisualizationsDataModule(p3.DebugVisualizationsData, p2),
		ScriptProfiler = ScriptProfilerModule(p3.ScriptProfiler, p2),
		LuauHeap = LuauHeapModule(p3.LuauHeap, p2)
	}
end