local SignalsModule = require(script.Parent.Parent.Parent.Signals)
local CreateScene3DViewerStoreModule = require(script.createScene3DViewerStore)
local v1 = nil

return function(p1)
	-- upvalues: v1 (ref), SignalsModule (copy), CreateScene3DViewerStoreModule (copy)
	local Callback = v1
	
	if Callback then
		return Callback(p1)
	else
		local Computed = SignalsModule.createComputed(function(_)
			-- upvalues: CreateScene3DViewerStoreModule (upval)
			return CreateScene3DViewerStoreModule()
		end)
		v1 = Computed
		
		return Computed(p1)
	end
end