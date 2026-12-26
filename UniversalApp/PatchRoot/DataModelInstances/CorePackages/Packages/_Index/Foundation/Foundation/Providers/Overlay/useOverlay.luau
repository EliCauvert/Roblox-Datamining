-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local OverlayContextModule = require(script.Parent.OverlayContext)

return function()
	-- upvalues: ReactModule (copy), OverlayContextModule (copy)
	local UseContextResult = ReactModule.useContext(OverlayContextModule)
	ReactModule.useLayoutEffect(function()
		-- upvalues: UseContextResult (copy)
		UseContextResult.requestOverlay()
	end, { UseContextResult.requestOverlay })
	
	return UseContextResult.instance
end