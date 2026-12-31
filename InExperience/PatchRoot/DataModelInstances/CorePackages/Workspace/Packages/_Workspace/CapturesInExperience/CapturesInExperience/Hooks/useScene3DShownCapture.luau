local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local SignalsModule = require(Parent1.Signals)
local GetScene3DViewerStoreModule = require(Parent.Stores.GetScene3DViewerStore)
local _ = require(Parent.Types)

return function()
	-- upvalues: ReactModule (copy), GetScene3DViewerStoreModule (copy), SignalsModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: GetScene3DViewerStoreModule (upval)
		return GetScene3DViewerStoreModule(false).getShownCapture(false)
	end)
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), UseStateResult2 (copy), GetScene3DViewerStoreModule (upval)
		return SignalsModule.createEffect(function(p1)
			-- upvalues: UseStateResult2 (upval), GetScene3DViewerStoreModule (upval)
			UseStateResult2(GetScene3DViewerStoreModule(p1).getShownCapture(p1))
		end)
	end, {})
	
	return UseStateResult
end