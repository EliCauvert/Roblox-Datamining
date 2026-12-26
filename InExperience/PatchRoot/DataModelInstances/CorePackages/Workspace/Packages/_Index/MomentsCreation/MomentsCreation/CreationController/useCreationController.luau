-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local ReactModule = require(MomentsCreation.Parent.React)
local CreationControllerContextModule = require(MomentsCreation.CreationController.CreationControllerContext)
local _ = require(MomentsCreation.Types.CreationFlowTypes)

return function()
	-- upvalues: ReactModule (copy), CreationControllerContextModule (copy)
	local UseContextResult = ReactModule.useContext(CreationControllerContextModule)
	assert(UseContextResult ~= nil, "useCreationController must be used within a CreationControllerProvider")
	
	return UseContextResult
end