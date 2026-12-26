-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local ContextModule = require(script.Parent.Context)

return function(p1)
	-- upvalues: ReactModule (copy), ContextModule (copy), CryoModule (copy)
	return ReactModule.createElement(ContextModule.Provider, {
		value = CryoModule.Dictionary.join({ top = 0, right = 12, bottom = 0, left = 12 }, p1.value)
	}, p1.children)
end