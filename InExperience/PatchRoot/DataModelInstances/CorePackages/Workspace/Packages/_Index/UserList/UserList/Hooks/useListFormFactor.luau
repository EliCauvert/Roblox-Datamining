-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local UserList = script:FindFirstAncestor("UserList")
local UseSelectorFunction = require(UserList.Parent.RoactUtils).Hooks.RoactRodux.useSelector
local _ = require(UserList.Common.Enums)

return function()
	-- upvalues: UseSelectorFunction (copy)
	return {
		formFactor = UseSelectorFunction(function(p1)
			return p1.FormFactor
		end)
	}
end