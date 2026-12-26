-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local RadioGroupContextModule = require(script.Parent.RadioGroupContext)

return function()
	-- upvalues: ReactModule (copy), RadioGroupContextModule (copy)
	return ReactModule.useContext(RadioGroupContextModule)
end