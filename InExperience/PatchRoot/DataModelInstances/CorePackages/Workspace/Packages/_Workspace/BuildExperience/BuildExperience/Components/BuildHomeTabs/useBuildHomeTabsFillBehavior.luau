-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local RoactUtilsModule = require(Parent.RoactUtils)
local FillBehavior = FoundationModule.Enums.FillBehavior
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector

local function selectFormFactor(p1)
	return p1.FormFactor
end

return function()
	-- upvalues: UseSelectorFunction (copy), selectFormFactor (copy), FormFactor (copy), FillBehavior (copy)
	return if UseSelectorFunction(selectFormFactor) == FormFactor.COMPACT then FillBehavior.Fill else FillBehavior.Fit
end