-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local LoginErrorCodesModule = require(script:FindFirstAncestor("AuthCommon").Enums.LoginErrorCodes)

return function(p1, p2): boolean
	-- upvalues: LoginErrorCodesModule (copy)
	if typeof(p1) == "table" then
		local p3 = p2 or {}
		local ErrorCode = p1.errorCode
		
		return ErrorCode == LoginErrorCodesModule.Captcha or (if ErrorCode == LoginErrorCodesModule.SecurityQuestions then p3.securityQuestionsEnabled ~= false and (p1.securityQuestionsData ~= nil and p1.securityQuestionsCallback ~= nil) elseif ErrorCode == LoginErrorCodesModule.MultipleUsersPerCredential then p3.accountSelectorEnabled ~= false and p1.usersData ~= nil and (not p3.accountSelectorRequiresCredentials or p3.credentialValue ~= nil and p3.password ~= nil) else (ErrorCode == LoginErrorCodesModule.EmptyAccountSwitchBlobRequired or ErrorCode == LoginErrorCodesModule.ParentEmptyAccountSwitchBlobRequired) and p3.accountSwitchEnabled == true)
	else
		return false
	end
end