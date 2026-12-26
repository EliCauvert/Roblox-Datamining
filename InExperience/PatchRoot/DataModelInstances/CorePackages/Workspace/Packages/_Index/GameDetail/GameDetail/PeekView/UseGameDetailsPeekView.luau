-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local IsSubjectToDesktopPoliciesFunction = require(script:FindFirstAncestor("GameDetail").Parent.SharedFlags).isSubjectToDesktopPolicies
local Players = game:GetService("Players")

return function(): boolean
	-- upvalues: Players (copy), IsSubjectToDesktopPoliciesFunction (copy)
	return if Players.LocalPlayer then not IsSubjectToDesktopPoliciesFunction() else false
end