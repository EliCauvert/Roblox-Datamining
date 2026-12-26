-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script.Parent.Parent
local ReactModule = require(Parent.Parent.React)
local CapturesContextModule = require(Parent.Context.CapturesContext)

return function()
	-- upvalues: ReactModule (copy), CapturesContextModule (copy)
	return {
		fireEvent = ReactModule.useContext(CapturesContextModule).fireAnalyticsEvent
	}
end