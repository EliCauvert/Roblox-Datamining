-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CryoModule = require(script:FindFirstAncestor("SocialUpsell").Parent.Cryo)
local T = {}

return function(p1, p2)
	-- upvalues: CryoModule (copy), T (copy)
	return CryoModule.Dictionary.join(p1 or T, { isInExperience = if p2 then p2.isInExperience else false })
end