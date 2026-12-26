-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local CompositionPlacementModule = require(ViewRecyclerReact.ReactAdapter.Private.CompositionPlacement)
local _ = require(ViewRecyclerReact.Parent.ViewRecycler)
local ReactModule = require(ViewRecyclerReact.Parent.React)
local _ = require(script.Parent.RecyclingRoot)

return function(p1, MaxPoolSize, Diagnostics)
	-- upvalues: ReactModule (copy), CompositionPlacementModule (copy)
	local UseStateResult = ReactModule.useState(function()
		-- upvalues: p1 (copy), MaxPoolSize (copy), Diagnostics (copy), CompositionPlacementModule (upval)
		local Scope = p1.getScope({ maxPoolSize = MaxPoolSize, diagnostics = Diagnostics })
		
		return CompositionPlacementModule.new(Scope)
	end)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseStateResult (copy)
		return function()
			-- upvalues: UseStateResult (upval)
			UseStateResult.destroy()
		end
	end, { UseStateResult })
	
	return UseStateResult
end