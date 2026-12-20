local CreateFakeInputStoreModule = require(script.Parent.createFakeInputStore)

return function(Callback: (any) -> ())
	-- upvalues: CreateFakeInputStoreModule (copy)
	local v1 = nil
	Callback(function()
		-- upvalues: v1 (ref)
		v1 = nil
	end)
	
	return {
		getInputStore = function()
			-- upvalues: v1 (ref), CreateFakeInputStoreModule (upval)
			local V1 = v1 or CreateFakeInputStoreModule()
			v1 = V1
			
			return V1
		end,
		install = function(p1)
			-- upvalues: CreateFakeInputStoreModule (upval), v1 (ref)
			local P0 = p1 or CreateFakeInputStoreModule()
			v1 = P0
			
			return P0
		end
	}
end