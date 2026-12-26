-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)

return function(Callback)
	-- upvalues: ReactModule (copy), CryoModule (copy)
	return ReactModule.forwardRef(function(p1, Ref)
		-- upvalues: ReactModule (upval), Callback (copy), CryoModule (upval)
		return ReactModule.createElement(Callback(), CryoModule.Dictionary.join(p1, { ref = Ref }))
	end)
end