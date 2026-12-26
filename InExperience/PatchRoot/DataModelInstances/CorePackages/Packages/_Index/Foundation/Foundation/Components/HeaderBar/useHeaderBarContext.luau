-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local HeaderBarContextModule = require(Foundation.Components.HeaderBar.HeaderBarContext)

return function()
	-- upvalues: ReactModule (copy), HeaderBarContextModule (copy)
	return ReactModule.useContext(HeaderBarContextModule.Context)
end