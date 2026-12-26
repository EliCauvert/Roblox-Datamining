-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local CryoModule = require(Parent.Cryo)
local _ = require(Parent.MomentsCommon)

return require(Parent.Rodux).createReducer({}, {
	[require(MomentsCreationFlow.Actions.CreationFlowMusicInfoRetrieved).name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return CryoModule.Dictionary.union(p1, p2.musicInfos)
	end
})