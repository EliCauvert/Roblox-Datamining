-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script.Parent.Parent.React)
local CreateRefCacheModule = require(script.Parent.createRefCache)

return function()
	-- upvalues: ReactModule (copy), CreateRefCacheModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		UseRefResult.current = CreateRefCacheModule()
	end
	return UseRefResult.current
end