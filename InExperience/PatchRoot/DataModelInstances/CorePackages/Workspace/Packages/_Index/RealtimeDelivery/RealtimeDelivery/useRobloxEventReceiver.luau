-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("RealtimeDelivery").Parent.React)
local RealtimeContextModule = require(script.Parent.RealtimeContext)

return function()
	-- upvalues: ReactModule (copy), RealtimeContextModule (copy)
	return ReactModule.useContext(RealtimeContextModule)
end