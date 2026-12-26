-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local CreationFlowContextModule = require(MomentsCreationFlow.Context.CreationFlowContext)

return function(p1)
	-- upvalues: ReactModule (copy), CreationFlowContextModule (copy), DashModule (copy)
	return ReactModule.createElement(CreationFlowContextModule.Provider, {
		value = DashModule.join(p1.value, {
			captures = p1.captures,
			exitCreationFlow = p1.exitCreationFlow
		})
	}, p1.children)
end