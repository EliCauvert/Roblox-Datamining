-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local _ = require(script.ReactInternalTypes)
local _ = require(script.ReactRootTags)
local _ = require(script.ReactFiberHostConfig)
local _ = require(script["ReactFiberHotReloading.new"])

return function(List)
	local ReactFiberHostConfigModule = require(script.ReactFiberHostConfig)
	
	for i, Value in List do
		ReactFiberHostConfigModule[i] = Value
	end
	return require(script.ReactFiberReconciler)
end