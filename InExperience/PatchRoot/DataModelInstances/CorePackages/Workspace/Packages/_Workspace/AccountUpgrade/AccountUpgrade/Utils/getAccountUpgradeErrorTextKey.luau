-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AccountUpgradeErrorModule = require(script:FindFirstAncestor("AccountUpgrade").AccountUpgradeError)
local Map = {
	[AccountUpgradeErrorModule.InvalidBirthday] = "Authentication.SignUp.Response.InvalidBirthday",
	[AccountUpgradeErrorModule.InvalidUsername] = "Authentication.SignUp.Label.ErrorsWithUsername",
	[AccountUpgradeErrorModule.InvalidPassword] = "Authentication.SignUp.Response.PasswordComplexity",
	[AccountUpgradeErrorModule.InvalidEmailAddress] = "Authentication.SignUp.Response.InvalidEmail"
}

return function(p1)
	-- upvalues: Map (copy)
	return if p1 == nil then "Authentication.SignUp.Response.ErrorTryAgain2" else Map[p1] or "Authentication.SignUp.Response.ErrorTryAgain2"
end