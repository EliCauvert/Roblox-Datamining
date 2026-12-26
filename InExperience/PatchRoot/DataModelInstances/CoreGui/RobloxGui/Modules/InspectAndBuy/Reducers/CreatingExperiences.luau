-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CorePackages = game:GetService("CorePackages")
local CryoModule = require(CorePackages.Packages.Cryo)

return require(CorePackages.Packages.Rodux).createReducer({}, {
	[require(script.Parent.Parent.Actions.SetExperienceInfo).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		local ExperienceInfo = p2.experienceInfo
		local UniverseId = ExperienceInfo.universeId
		assert(UniverseId ~= nil, "Expected a universe id when setting an experiences's information.")
		
		return CryoModule.Dictionary.join(p1, {
			[UniverseId] = CryoModule.Dictionary.join(p1[UniverseId] or {}, ExperienceInfo)
		})
	end
})