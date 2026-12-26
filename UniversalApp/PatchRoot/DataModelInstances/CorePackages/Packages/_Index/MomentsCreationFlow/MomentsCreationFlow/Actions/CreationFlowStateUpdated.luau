-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local RoduxModule = require(MomentsCreationFlow.Parent.Rodux)
local _ = require(MomentsCreationFlow.Enums.CreationFlowState)

return RoduxModule.makeActionCreator(script.Name, function(CurrentState)
	return { currentState = CurrentState }
end)