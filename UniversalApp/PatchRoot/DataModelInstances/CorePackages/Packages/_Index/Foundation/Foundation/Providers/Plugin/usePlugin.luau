-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local UseContextFunction = ReactModule.useContext
local PluginContextModule = require(script.Parent.PluginContext)
local IsPluginElevatedModule = require(script.Parent.isPluginElevated)

return function()
	-- upvalues: UseContextFunction (copy), PluginContextModule (copy), ReactModule (copy), IsPluginElevatedModule (copy)
	local UseContextResult = UseContextFunction(PluginContextModule)
	
	if UseContextResult and UseContextResult ~= ReactModule.None then
		return UseContextResult, IsPluginElevatedModule(UseContextResult)
	else
		return nil, false
	end
end