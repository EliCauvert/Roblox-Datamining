-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local IXPService = game:GetService("IXPService")
local ReactModule = require(script:FindFirstAncestor("RoactAppExperiment").Parent.React)
local ExperimentContextModule = require(script.Parent.ExperimentContext)

return function()
	-- upvalues: ReactModule (copy), ExperimentContextModule (copy), IXPService (copy)
	local UseContextResult = ReactModule.useContext(ExperimentContextModule)
	
	return if UseContextResult then UseContextResult else IXPService
end