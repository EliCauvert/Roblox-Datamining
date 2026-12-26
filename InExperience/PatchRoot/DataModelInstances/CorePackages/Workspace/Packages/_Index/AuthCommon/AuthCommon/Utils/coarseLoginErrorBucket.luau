-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local LoginErrorCodesModule = require(AuthCommon.Enums.LoginErrorCodes)
local StatusCodes = require(Parent.Http).StatusCodes
local Map = {
	[LoginErrorCodesModule.IncorrectCValueOrPassword] = "invalidCredentials",
	[LoginErrorCodesModule.MultipleUsersPerCredential] = "invalidCredentials",
	[LoginErrorCodesModule.AccountLocked] = "passwordReset",
	[LoginErrorCodesModule.CTypeNotSupported] = "badRequest",
	[LoginErrorCodesModule.CValueAndPasswordRequired] = "badRequest",
	[LoginErrorCodesModule.SecurityQuestions] = "securityQuestions"
}
local Map1 = {
	[StatusCodes.TOO_MANY_REQUESTS] = "throttled",
	[StatusCodes.REQUEST_TIMEOUT] = "timeout",
	[StatusCodes.BAD_REQUEST] = "badRequest",
	[StatusCodes.NOT_FOUND] = "notFound",
	[StatusCodes.INTERNAL_SERVER_ERROR] = "serverError"
}

return function(p1)
	-- upvalues: Map (copy), Map1 (copy)
	if typeof(p1) == "table" then
		local Entry = Map[p1.errorCode]
		
		return if Entry then Entry else p1.HttpError == Enum.HttpError.OK and Map1[p1.StatusCode] or "unknown"
	else
		return "unknown"
	end
end