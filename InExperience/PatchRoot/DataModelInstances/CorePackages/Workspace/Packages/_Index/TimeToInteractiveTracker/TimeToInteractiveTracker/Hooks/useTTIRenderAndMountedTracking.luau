-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local ReactModule = require(TimeToInteractiveTracker.Parent.React)
local ConstantsModule = require(TimeToInteractiveTracker.Milestones.constants)
local _ = require(TimeToInteractiveTracker.Milestones.types)

return function(Callback)
	-- upvalues: ReactModule (copy), ConstantsModule (copy)
	return function(p1)
		-- upvalues: ReactModule (upval), Callback (copy), ConstantsModule (upval)
		local UseRefResult = ReactModule.useRef(false)
		
		if not UseRefResult.current then
			UseRefResult.current = true
			Callback(p1, ConstantsModule.RenderStarted)
		end
		ReactModule.useEffect(function()
			-- upvalues: Callback (upval), p1 (copy), ConstantsModule (upval)
			Callback(p1, ConstantsModule.SurfaceMounted)
		end, {})
	end
end