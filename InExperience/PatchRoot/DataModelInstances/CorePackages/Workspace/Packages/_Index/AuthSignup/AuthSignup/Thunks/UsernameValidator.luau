-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local AuthSignup = script:FindFirstAncestor("AuthSignup")
local Parent = AuthSignup.Parent
local AuthCommonModule = require(Parent.AuthCommon)
local CryoModule = require(Parent.Cryo)
local ArgCheckModule = require(Parent.ArgCheck)
local PromiseModule = require(Parent.Promise)
local UsernameIssue = AuthCommonModule.Enums.UsernameIssue
local IssueCondition = AuthCommonModule.Enums.IssueCondition
local PostUsernameValidFunction = AuthCommonModule.Http.Requests.PostUsernameValid
local SharedFlagsModule = require(Parent.SharedFlags)
local LocalSignUpUsernameValidatorModule = require(AuthSignup.Util.LocalSignUpUsernameValidator)
local FFlagAllowCurrentUsernameOnSignup = SharedFlagsModule.FFlagAllowCurrentUsernameOnSignup
local GetFFlagFixUsernameValidationAlreadyInUseFunction = SharedFlagsModule.GetFFlagFixUsernameValidationAlreadyInUse
local GetFFlagFixUsernameValidationBackendCriteriaFunction = SharedFlagsModule.GetFFlagFixUsernameValidationBackendCriteria
local Map = {
	[0] = UsernameIssue.None,
	[1] = UsernameIssue.AlreadyInUse,
	[2] = UsernameIssue.Inappropriate,
	[3] = UsernameIssue.LengthTooShortOrTooLong,
	[4] = UsernameIssue.BoundingUnderscore,
	[5] = UsernameIssue.MultipleUnderscores,
	[6] = UsernameIssue.ContainsSpaces,
	[7] = UsernameIssue.ContainsInvalidCharacter,
	[10] = UsernameIssue.ContainsPII
}
local Map1 = {
	[UsernameIssue.ContainsInvalidCharacter] = "Authentication.SignUp.Label.UsernameError1",
	[UsernameIssue.LengthTooShortOrTooLong] = "Authentication.SignUp.Label.UsernameError2",
	[UsernameIssue.AlreadyInUse] = "Authentication.SignUp.Label.UsernameError3",
	[UsernameIssue.Inappropriate] = "Authentication.SignUp.Label.UsernameError4",
	[UsernameIssue.BoundingUnderscore] = "Authentication.SignUp.Label.UsernameError5",
	[UsernameIssue.MultipleUnderscores] = "Authentication.SignUp.Label.UsernameError6",
	[UsernameIssue.ContainsPII] = "Authentication.SignUp.Label.UsernameError7"
}

local function resetNonHiddenIssuesToProblematic(Hiddens)
	-- upvalues: CryoModule (copy), IssueCondition (copy)
	local JoinResult = CryoModule.Dictionary.join(Hiddens)
	
	for i, Value in pairs(JoinResult) do
		if Value ~= IssueCondition.Hidden then
			JoinResult[i] = IssueCondition.Problematic
		end
	end
	return JoinResult
end

local function validateFunction(p1, Input, p2, p3, p4)
	-- upvalues: ArgCheckModule (copy), PromiseModule (copy), resetNonHiddenIssuesToProblematic (copy), CryoModule (copy), LocalSignUpUsernameValidatorModule (copy), IssueCondition (copy), GetFFlagFixUsernameValidationBackendCriteriaFunction (copy), GetFFlagFixUsernameValidationAlreadyInUseFunction (copy), PostUsernameValidFunction (copy), Map (copy), UsernameIssue (copy)
	return function(_)
		-- upvalues: ArgCheckModule (upval), Input (copy), p2 (copy), p3 (copy), PromiseModule (upval), resetNonHiddenIssuesToProblematic (upval), CryoModule (upval), LocalSignUpUsernameValidatorModule (upval), IssueCondition (upval), GetFFlagFixUsernameValidationBackendCriteriaFunction (upval), GetFFlagFixUsernameValidationAlreadyInUseFunction (upval), PostUsernameValidFunction (upval), p1 (copy), p4 (copy), Map (upval), UsernameIssue (upval)
		ArgCheckModule.isType(Input, "string", "username passed into UsernameValidator.validateFunction")
		ArgCheckModule.isType(p2, "string", "birthday passed into UsernameValidator.validateFunction")
		ArgCheckModule.isType(p3, "table", "previousIssues passed into UsernameValidator.validateFunction")
		
		if Input == "" then
			return PromiseModule.resolve({
				InputValid = false,
				Input = Input,
				IssueCondition = resetNonHiddenIssuesToProblematic(p3)
			})
		end
		local JoinResult = CryoModule.Dictionary.join(p3)
		local LocallyValidateUsernameResult = LocalSignUpUsernameValidatorModule:locallyValidateUsername(Input)
		local Flag = false
		
		for _, Value in pairs(LocallyValidateUsernameResult) do
			if Value then
				Flag = true
				break
			end
		end
		if Flag then
			for i, Hidden in pairs(p3) do
				local LocallyValidateUsernameResultEntry = LocallyValidateUsernameResult[i]
				
				if Hidden == IssueCondition.Hidden and LocallyValidateUsernameResultEntry then
					JoinResult[i] = IssueCondition.Problematic
				elseif Hidden ~= IssueCondition.Hidden then
					if GetFFlagFixUsernameValidationBackendCriteriaFunction() and LocallyValidateUsernameResultEntry == nil then
						JoinResult[i] = IssueCondition.Hidden
					elseif not GetFFlagFixUsernameValidationAlreadyInUseFunction() or LocallyValidateUsernameResultEntry ~= nil then
						JoinResult[i] = LocallyValidateUsernameResultEntry == false and IssueCondition.Resolved or IssueCondition.Problematic
					end
				end
			end
			return PromiseModule.resolve({
				InputValid = false,
				Input = Input,
				IssueCondition = JoinResult
			})
		else
			for i, Value1 in pairs(JoinResult) do
				JoinResult[i] = Value1 == IssueCondition.Hidden and IssueCondition.Hidden or IssueCondition.Resolved
			end
			return PostUsernameValidFunction(p1, Input, p2, p4):andThen(function(Result)
				-- upvalues: Map (upval), UsernameIssue (upval), JoinResult (copy), IssueCondition (upval), PromiseModule (upval), Input (upval)
				local Code = Result and (Result.responseBody and Result.responseBody.code)
				local None = Map[Code]
				
				if None then
					if None == UsernameIssue.ContainsSpaces then
						JoinResult[UsernameIssue.ContainsInvalidCharacter] = IssueCondition.Problematic
					elseif None ~= UsernameIssue.None then
						JoinResult[None] = IssueCondition.Problematic
					end
				else
					warn("UsernameValidator.validateFunction() Received unrecognized response code: ", Code)
				end
				return PromiseModule.resolve({
					Input = Input,
					InputValid = None == UsernameIssue.None,
					IssueCondition = JoinResult
				})
			end, function(_)
				-- upvalues: PromiseModule (upval), Input (upval), JoinResult (copy)
				return PromiseModule.resolve({
					InputValid = true,
					Input = Input,
					IssueCondition = JoinResult
				})
			end)
		end
	end
end

local function isKeptCurrentUsername(Text: string, Text1: string): boolean --[[ Line: 169 | Recovered 1 call inlined by the compiler ]]
	return Text1 ~= nil and (Text1 ~= "" and string.lower(Text) == string.lower(Text1))
end

local function resolveAlreadyInUseIfKeptCurrentUsername(Result)
	-- upvalues: UsernameIssue (copy), IssueCondition (copy), CryoModule (copy)
	if Result.IssueCondition[UsernameIssue.AlreadyInUse] ~= IssueCondition.Problematic then
		return Result
	end
	local JoinResult = CryoModule.Dictionary.join(Result.IssueCondition)
	JoinResult[UsernameIssue.AlreadyInUse] = IssueCondition.Resolved
	local InputValid = true
	
	for _, Value in pairs(JoinResult) do
		if Value == IssueCondition.Problematic then
			InputValid = false
			break
		end
	end
	return CryoModule.Dictionary.join(Result, { InputValid = InputValid, IssueCondition = JoinResult })
end

return {
	validateFunction = function(p5, Input: string, Hiddens, p6)
		-- upvalues: ArgCheckModule (copy), PromiseModule (copy), resetNonHiddenIssuesToProblematic (copy), CryoModule (copy), LocalSignUpUsernameValidatorModule (copy), IssueCondition (copy), GetFFlagFixUsernameValidationBackendCriteriaFunction (copy), GetFFlagFixUsernameValidationAlreadyInUseFunction (copy), PostUsernameValidFunction (copy), Map (copy), UsernameIssue (copy), FFlagAllowCurrentUsernameOnSignup (copy), resolveAlreadyInUseIfKeptCurrentUsername (copy), isKeptCurrentUsername (copy)
		local p7 = p6 or {}
		local Birthday = p7.birthday
		local Context = p7.context
		
		local function v30(_)
			-- upvalues: ArgCheckModule (upval), Input (copy), Birthday (copy), Hiddens (copy), PromiseModule (upval), resetNonHiddenIssuesToProblematic (upval), CryoModule (upval), LocalSignUpUsernameValidatorModule (upval), IssueCondition (upval), GetFFlagFixUsernameValidationBackendCriteriaFunction (upval), GetFFlagFixUsernameValidationAlreadyInUseFunction (upval), PostUsernameValidFunction (upval), p5 (copy), Context (copy), Map (upval), UsernameIssue (upval)
			ArgCheckModule.isType(Input, "string", "username passed into UsernameValidator.validateFunction")
			ArgCheckModule.isType(Birthday, "string", "birthday passed into UsernameValidator.validateFunction")
			ArgCheckModule.isType(Hiddens, "table", "previousIssues passed into UsernameValidator.validateFunction")
			
			if Input == "" then
				return PromiseModule.resolve({
					InputValid = false,
					Input = Input,
					IssueCondition = resetNonHiddenIssuesToProblematic(Hiddens)
				})
			end
			local JoinResult = CryoModule.Dictionary.join(Hiddens)
			local LocallyValidateUsernameResult = LocalSignUpUsernameValidatorModule:locallyValidateUsername(Input)
			local Flag = false
			
			for _, Value in pairs(LocallyValidateUsernameResult) do
				if Value then
					Flag = true
					break
				end
			end
			if Flag then
				for i, Hidden in pairs(Hiddens) do
					local LocallyValidateUsernameResultEntry = LocallyValidateUsernameResult[i]
					
					if Hidden == IssueCondition.Hidden and LocallyValidateUsernameResultEntry then
						JoinResult[i] = IssueCondition.Problematic
					elseif Hidden ~= IssueCondition.Hidden then
						if GetFFlagFixUsernameValidationBackendCriteriaFunction() and LocallyValidateUsernameResultEntry == nil then
							JoinResult[i] = IssueCondition.Hidden
						elseif not GetFFlagFixUsernameValidationAlreadyInUseFunction() or LocallyValidateUsernameResultEntry ~= nil then
							JoinResult[i] = LocallyValidateUsernameResultEntry == false and IssueCondition.Resolved or IssueCondition.Problematic
						end
					end
				end
				return PromiseModule.resolve({
					InputValid = false,
					Input = Input,
					IssueCondition = JoinResult
				})
			else
				for i, Value1 in pairs(JoinResult) do
					JoinResult[i] = Value1 == IssueCondition.Hidden and IssueCondition.Hidden or IssueCondition.Resolved
				end
				return PostUsernameValidFunction(p5, Input, Birthday, Context):andThen(function(Result)
					-- upvalues: Map (upval), UsernameIssue (upval), JoinResult (copy), IssueCondition (upval), PromiseModule (upval), Input (upval)
					local Code = Result and (Result.responseBody and Result.responseBody.code)
					local None = Map[Code]
					
					if None then
						if None == UsernameIssue.ContainsSpaces then
							JoinResult[UsernameIssue.ContainsInvalidCharacter] = IssueCondition.Problematic
						elseif None ~= UsernameIssue.None then
							JoinResult[None] = IssueCondition.Problematic
						end
					else
						warn("UsernameValidator.validateFunction() Received unrecognized response code: ", Code)
					end
					return PromiseModule.resolve({
						Input = Input,
						InputValid = None == UsernameIssue.None,
						IssueCondition = JoinResult
					})
				end, function(_)
					-- upvalues: PromiseModule (upval), Input (upval), JoinResult (copy)
					return PromiseModule.resolve({
						InputValid = true,
						Input = Input,
						IssueCondition = JoinResult
					})
				end)
			end
		end
		
		if FFlagAllowCurrentUsernameOnSignup then
			local CurrentUsername: string = p7.currentUsername
			
			if isKeptCurrentUsername(Input, CurrentUsername) then
				return function(p8)
					-- upvalues: v30 (copy), resolveAlreadyInUseIfKeptCurrentUsername (upval)
					return v30(p8):andThen(resolveAlreadyInUseIfKeptCurrentUsername)
				end
			end
		end
		return v30
	end,
	getIssueMessageList = function()
		-- upvalues: Map1 (copy)
		return Map1
	end,
	getDefaultIssues = function()
		-- upvalues: Map1 (copy), UsernameIssue (copy), IssueCondition (copy)
		local Hiddens = {}
		
		for i in pairs(Map1) do
			if i == UsernameIssue.ContainsInvalidCharacter or i == UsernameIssue.LengthTooShortOrTooLong or i == UsernameIssue.AlreadyInUse then
				Hiddens[i] = IssueCondition.Problematic
			else
				Hiddens[i] = IssueCondition.Hidden
			end
		end
		return Hiddens
	end
}