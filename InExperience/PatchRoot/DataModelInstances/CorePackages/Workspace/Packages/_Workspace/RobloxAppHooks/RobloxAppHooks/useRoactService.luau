-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local ReactModule = require(Parent.React)
local RoactServicesContext = require(Parent.RoactServices).RoactServicesContext

return function(p1)
	-- upvalues: ReactModule (copy), RoactServicesContext (copy)
	return (p1.get((ReactModule.useContext(RoactServicesContext))))
end