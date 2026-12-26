-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script.Parent.Parent
local GetDeepValueFunction = require(Parent.dependencies).SocialLibraries.Dictionary.getDeepValue
local RoduxKey = require(Parent.Common.Constants).RODUX_KEY

return function(p1)
	-- upvalues: GetDeepValueFunction (copy), RoduxKey (copy)
	return GetDeepValueFunction(p1, RoduxKey .. "." .. "ShowContactImporterParams") or {}
end