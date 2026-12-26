-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local IsSubjectToDesktopPoliciesFunction = require(script:FindFirstAncestor("SocialCards").Parent.SharedFlags).isSubjectToDesktopPolicies

return function(): boolean
	-- upvalues: IsSubjectToDesktopPoliciesFunction (copy)
	return game.GameId > 0 and not IsSubjectToDesktopPoliciesFunction()
end