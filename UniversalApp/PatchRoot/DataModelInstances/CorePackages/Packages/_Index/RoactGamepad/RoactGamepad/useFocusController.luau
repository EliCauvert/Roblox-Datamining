-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script.Parent.Parent.React)
local FocusContextModule = require(script.Parent.FocusContext)

return function()
	-- upvalues: ReactModule (copy), FocusContextModule (copy)
	local UseContextResult = ReactModule.useContext(FocusContextModule)
	
	return if UseContextResult then UseContextResult.focusNode.focusController else nil
end