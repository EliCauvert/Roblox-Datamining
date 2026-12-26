-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local Actions = script.Parent.Parent.Actions
local SetLuauHeapStateModule = require(Actions.SetLuauHeapState)
local SetLuauHeapProfileTargetModule = require(Actions.SetLuauHeapProfileTarget)
local SetLuauHeapActiveSnapshotModule = require(Actions.SetLuauHeapActiveSnapshot)
local SetLuauHeapCompareSnapshotModule = require(Actions.SetLuauHeapCompareSnapshot)
local _ = require(script.Parent.Parent.Components.LuauHeap.LuauHeapTypes)
local Config = {
	isClientView = true,
	client = { active = 0, compare = 0, snapshots = {} },
	server = { active = 0, compare = 0, snapshots = {} }
}

return function(p1, p2)
	-- upvalues: Config (copy), SetLuauHeapStateModule (copy), ImmutableModule (copy), SetLuauHeapProfileTargetModule (copy), SetLuauHeapActiveSnapshotModule (copy), SetLuauHeapCompareSnapshotModule (copy)
	local p3 = p1 or Config
	
	if p2.type == SetLuauHeapStateModule.name then
		return (ImmutableModule.JoinDictionaries(p3, if p2.isClientState then { client = p2.sessionState } else { server = p2.sessionState }))
	elseif p2.type == SetLuauHeapProfileTargetModule.name then
		return ImmutableModule.JoinDictionaries(p3, { isClientView = p2.isClientView })
	elseif p2.type == SetLuauHeapActiveSnapshotModule.name then
		if p3.isClientView then
			local Copy = table.clone(p3.client)
			Copy.active = p2.active
			
			return ImmutableModule.JoinDictionaries(p3, { client = Copy })
		else
			local Copy = table.clone(p3.server)
			Copy.active = p2.active
			
			return ImmutableModule.JoinDictionaries(p3, { server = Copy })
		end
	elseif p2.type ~= SetLuauHeapCompareSnapshotModule.name then
		return p3
	elseif p3.isClientView then
		local Copy = table.clone(p3.client)
		Copy.compare = p2.compare
		
		return ImmutableModule.JoinDictionaries(p3, { client = Copy })
	else
		local Copy = table.clone(p3.server)
		Copy.compare = p2.compare
		
		return ImmutableModule.JoinDictionaries(p3, { server = Copy })
	end
end