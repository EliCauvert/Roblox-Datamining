-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local FormFactorModule = require(Parent.FormFactor)
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function()
	-- upvalues: UseSelectorFunction (copy), FormFactorModule (copy)
	return UseSelectorFunction(function(p1): boolean
		-- upvalues: FormFactorModule (upval)
		return p1.FormFactor == FormFactorModule.Enums.FormFactor.WIDE
	end)
end