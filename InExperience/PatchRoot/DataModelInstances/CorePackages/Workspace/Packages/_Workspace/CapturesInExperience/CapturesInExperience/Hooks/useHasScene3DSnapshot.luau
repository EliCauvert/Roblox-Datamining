local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local SignalsModule = require(Parent1.Signals)
local GetScene3DSnapshotStoreModule = require(Parent.Stores.GetScene3DSnapshotStore)
local HasScene3DSnapshotModule = require(Parent.Scene3DSnapshot.hasScene3DSnapshot)
local _ = require(Parent.Types)

return function(p1, Enabled)
	-- upvalues: ReactModule (copy), GetScene3DSnapshotStoreModule (copy), SignalsModule (copy), HasScene3DSnapshotModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: GetScene3DSnapshotStoreModule (upval)
		return GetScene3DSnapshotStoreModule(false).getAttachedSnapshotCount(false)
	end)
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), UseStateResult2 (copy), GetScene3DSnapshotStoreModule (upval)
		return SignalsModule.createEffect(function(p2)
			-- upvalues: UseStateResult2 (upval), GetScene3DSnapshotStoreModule (upval)
			UseStateResult2(GetScene3DSnapshotStoreModule(p2).getAttachedSnapshotCount(p2))
		end)
	end, {})
	
	return ReactModule.useMemo(function()
		-- upvalues: Enabled (copy), HasScene3DSnapshotModule (upval), p1 (copy)
		return Enabled ~= false and HasScene3DSnapshotModule(p1)
	end, { p1, Enabled, UseStateResult })
end