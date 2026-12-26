-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local ReactModule = require(Parent.React)
local DashModule = require(Parent.Dash)
local UseIsGamepadModule = require(script.Parent.Hooks.useIsGamepad)

return function(p1)
	-- upvalues: UseIsGamepadModule (copy), ReactModule (copy), DashModule (copy)
	return function(p2)
		-- upvalues: UseIsGamepadModule (upval), ReactModule (upval), p1 (copy), DashModule (upval)
		return ReactModule.createElement(p1, DashModule.join(p2, { isGamepadInput = UseIsGamepadModule() }))
	end
end