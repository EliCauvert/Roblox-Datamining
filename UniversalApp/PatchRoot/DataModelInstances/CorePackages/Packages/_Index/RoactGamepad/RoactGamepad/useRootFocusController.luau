-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script.Parent.Parent.React)
local FocusControllerModule = require(script.Parent.FocusController)

return function()
	-- upvalues: ReactModule (copy), FocusControllerModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		UseRefResult.current = FocusControllerModule.createPublicApiWrapper()
	end
	return UseRefResult.current
end