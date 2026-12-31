local SignalsModule = require(script.Parent.Parent.Parent.Signals)
local CreateScene3DSnapshotStoreModule = require(script.createScene3DSnapshotStore)
local v1 = nil

return function(p1)
	-- upvalues: v1 (ref), SignalsModule (copy), CreateScene3DSnapshotStoreModule (copy)
	local Callback = v1
	
	if Callback then
		return Callback(p1)
	else
		local Computed = SignalsModule.createComputed(function(_)
			-- upvalues: CreateScene3DSnapshotStoreModule (upval)
			return CreateScene3DSnapshotStoreModule()
		end)
		v1 = Computed
		
		return Computed(p1)
	end
end