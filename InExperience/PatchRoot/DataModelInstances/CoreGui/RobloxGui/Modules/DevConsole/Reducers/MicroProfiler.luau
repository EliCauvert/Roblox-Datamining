-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local AppendRecentDumpPathModule = require(script.Parent.Parent.Actions.AppendRecentDumpPath)
local SetRCCProfilerStateModule = require(script.Parent.Parent.Actions.SetRCCProfilerState)

return function(p1, p2)
	-- upvalues: SetRCCProfilerStateModule (copy), ImmutableModule (copy), AppendRecentDumpPathModule (copy)
	local p3 = p1 or {
		waitingForRecording = false,
		lastFileOutputLocation = "",
		recentDumpPaths = {}
	}
	
	return if p2.type == SetRCCProfilerStateModule.name then ImmutableModule.JoinDictionaries(p3, {
		waitingForRecording = p2.waitingForRecording,
		lastFileOutputLocation = p2.lastFileOutputLocation,
		recentDumpPaths = p3.recentDumpPaths
	}) elseif p2.type == AppendRecentDumpPathModule.name then ImmutableModule.JoinDictionaries(p3, {
		waitingForRecording = p3.waitingForRecording,
		lastFileOutputLocation = p3.lastFileOutputLocation,
		recentDumpPaths = ImmutableModule.Append(p3.recentDumpPaths, p2.dumpPath)
	}) else p3
end