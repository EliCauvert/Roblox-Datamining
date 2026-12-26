-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local TwoStepErrorCodesModule = require(script:FindFirstAncestor("AuthCommon").Enums.TwoStepErrorCodes)

return function(IllegalChildAccountLinking): string
	-- upvalues: TwoStepErrorCodesModule (copy)
	return if IllegalChildAccountLinking == TwoStepErrorCodesModule.IllegalChildAccountLinking then "Authentication.Login.LinkIllegalChildAccountLinking" else "Authentication.Login.Response.SomethingWentWrong"
end