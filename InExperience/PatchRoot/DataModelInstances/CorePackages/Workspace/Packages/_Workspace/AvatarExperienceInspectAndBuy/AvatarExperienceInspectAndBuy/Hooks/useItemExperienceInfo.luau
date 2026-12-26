-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local TutilsModule = require(Parent.tutils)

return function(p1)
	-- upvalues: UseSelectorFunction (copy), TutilsModule (copy)
	return (UseSelectorFunction(function(p2)
		-- upvalues: p1 (copy)
		return if p1 then p2.creatingExperiences[tostring(p1)] else nil
	end, TutilsModule.deepEqual))
end