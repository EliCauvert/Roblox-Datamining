-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local RoduxModule = require(MomentsCreationFlow.Parent.Rodux)
local CreationFlowModule = require(MomentsCreationFlow.Reducers.CreationFlow)
local MusicModule = require(MomentsCreationFlow.Reducers.Music)

return function()
	-- upvalues: RoduxModule (copy), CreationFlowModule (copy), MusicModule (copy)
	return RoduxModule.combineReducers({ CreationFlow = CreationFlowModule, Music = MusicModule })
end