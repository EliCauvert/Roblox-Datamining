-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local CursorContextModule = require(script.Parent.CursorContext)

return function(Render)
	-- upvalues: ReactModule (copy), CursorContextModule (copy)
	return ReactModule.createElement(CursorContextModule.Consumer, { render = Render })
end