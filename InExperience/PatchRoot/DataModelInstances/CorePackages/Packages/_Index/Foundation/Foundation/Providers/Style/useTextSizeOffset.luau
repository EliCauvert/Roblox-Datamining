-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Parent = script:FindFirstAncestor("Foundation").Parent
local TextSizeOffsetContextModule = require(script.Parent.TextSizeOffsetContext)
local ReactModule = require(Parent.React)

return function()
	-- upvalues: ReactModule (copy), TextSizeOffsetContextModule (copy)
	return ReactModule.useContext(TextSizeOffsetContextModule)
end