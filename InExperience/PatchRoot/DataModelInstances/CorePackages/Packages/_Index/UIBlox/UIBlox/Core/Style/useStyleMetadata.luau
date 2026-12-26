-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent.Parent.Parent
local StyleContextModule = require(Parent.StyleContext)
local ReactModule = require(Parent1.React)

return function()
	-- upvalues: ReactModule (copy), StyleContextModule (copy)
	local UseContextResult = ReactModule.useContext(StyleContextModule)
	
	return if UseContextResult then UseContextResult.styleMetadata else nil
end