-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local AuthCommonModule = require(Parent.AuthCommon)
local PostPasswordValidFunction = AuthCommonModule.Http.Requests.PostPasswordValid
local PromiseModule = require(Parent.Promise)
local PasswordIssue = AuthCommonModule.Enums.PasswordIssue
local IssueCondition = AuthCommonModule.Enums.IssueCondition
local SharedFlagsModule = require(Parent.SharedFlags)
local GetFFlagPasswordErrorLengthFunction = SharedFlagsModule.GetFFlagPasswordErrorLength
local Map = if SharedFlagsModule.FFlagSignUpPasswordCopyV2 then {
	[PasswordIssue.Length] = "Authentication.SignUp.Label.PasswordPlaceholder",
	[PasswordIssue.UsernameMatch] = "Authentication.SignUp.Label.PasswordError2.V2",
	[PasswordIssue.Simple] = "Authentication.SignUp.Label.PasswordError3.V2"
} else {
	[PasswordIssue.Length] = if GetFFlagPasswordErrorLengthFunction() then "Authentication.SignUp.PasswordErrorLength" else "Authentication.SignUp.Label.PasswordError1",
	[PasswordIssue.UsernameMatch] = "Authentication.SignUp.Label.PasswordError2",
	[PasswordIssue.Simple] = "Authentication.SignUp.Label.PasswordError3"
}

local function validateFunction(p1, p2, Input, p3)
	-- upvalues: PasswordIssue (copy), IssueCondition (copy), PromiseModule (copy), PostPasswordValidFunction (copy)
	return function(_)
		-- upvalues: PasswordIssue (upval), IssueCondition (upval), p3 (copy), p2 (copy), Input (copy), PromiseModule (upval), PostPasswordValidFunction (upval), p1 (copy)
		local Map = {
			[PasswordIssue.Length] = IssueCondition.Resolved,
			[PasswordIssue.UsernameMatch] = IssueCondition.Resolved,
			[PasswordIssue.Simple] = if p3[PasswordIssue.Simple] == IssueCondition.Hidden then IssueCondition.Hidden else IssueCondition.Resolved or IssueCondition.Hidden
		}
		
		if p2 ~= nil and Input ~= nil and p2 ~= "" and Input ~= "" and string.match(Input, "%S") ~= nil then
			return PostPasswordValidFunction(p1, p2, Input):andThen(function(Result)
				-- upvalues: Map (copy), PasswordIssue (upval), IssueCondition (upval), Input (upval), PromiseModule (upval)
				local T = {}
				local Code = Result and (Result.responseBody and Result.responseBody.code)
				
				if type(Code) == "number" then
					if Code == 2 then
						Map[PasswordIssue.Length] = IssueCondition.Problematic
					elseif Code == 3 then
						Map[PasswordIssue.UsernameMatch] = IssueCondition.Problematic
					elseif Code == 4 or Code == 5 then
						Map[PasswordIssue.Simple] = IssueCondition.Problematic
					end
				else
					warn("JSON failure")
				end
				T.Input = Input
				T.InputValid = Code == 0
				T.IssueCondition = Map
				
				return PromiseModule.resolve(T)
			end, function(_)
				-- upvalues: PromiseModule (upval), Input (upval), Map (copy)
				return PromiseModule.resolve({ InputValid = true, Input = Input, IssueCondition = Map })
			end)
		end
		for i in pairs(Map) do
			if Map[i] == IssueCondition.Resolved then
				Map[i] = IssueCondition.Problematic
			end
		end
		return PromiseModule.resolve({ InputValid = false, Input = Input, IssueCondition = Map })
	end
end

return {
	validateFunction = function(p4, Text, p5, p6)
		-- upvalues: PasswordIssue (copy), IssueCondition (copy), PromiseModule (copy), PostPasswordValidFunction (copy)
		local Username = (p6 or {}).username
		
		return function(_)
			-- upvalues: PasswordIssue (upval), IssueCondition (upval), p5 (copy), Username (copy), Text (copy), PromiseModule (upval), PostPasswordValidFunction (upval), p4 (copy)
			local Map = {
				[PasswordIssue.Length] = IssueCondition.Resolved,
				[PasswordIssue.UsernameMatch] = IssueCondition.Resolved,
				[PasswordIssue.Simple] = if p5[PasswordIssue.Simple] == IssueCondition.Hidden then IssueCondition.Hidden else IssueCondition.Resolved or IssueCondition.Hidden
			}
			
			if Username ~= nil and Text ~= nil and Username ~= "" and Text ~= "" and string.match(Text, "%S") ~= nil then
				return PostPasswordValidFunction(p4, Username, Text):andThen(function(Result)
					-- upvalues: Map (copy), PasswordIssue (upval), IssueCondition (upval), Text (upval), PromiseModule (upval)
					local T = {}
					local Code = Result and (Result.responseBody and Result.responseBody.code)
					
					if type(Code) == "number" then
						if Code == 2 then
							Map[PasswordIssue.Length] = IssueCondition.Problematic
						elseif Code == 3 then
							Map[PasswordIssue.UsernameMatch] = IssueCondition.Problematic
						elseif Code == 4 or Code == 5 then
							Map[PasswordIssue.Simple] = IssueCondition.Problematic
						end
					else
						warn("JSON failure")
					end
					T.Input = Text
					T.InputValid = Code == 0
					T.IssueCondition = Map
					
					return PromiseModule.resolve(T)
				end, function(_)
					-- upvalues: PromiseModule (upval), Text (upval), Map (copy)
					return PromiseModule.resolve({ InputValid = true, Input = Text, IssueCondition = Map })
				end)
			end
			for i in pairs(Map) do
				if Map[i] == IssueCondition.Resolved then
					Map[i] = IssueCondition.Problematic
				end
			end
			return PromiseModule.resolve({ InputValid = false, Input = Text, IssueCondition = Map })
		end
	end,
	getIssueMessageList = function()
		-- upvalues: Map (copy)
		return Map
	end,
	getDefaultIssues = function()
		-- upvalues: Map (copy), IssueCondition (copy)
		local Problematics = {}
		
		for i in pairs(Map) do
			Problematics[i] = IssueCondition.Problematic
		end
		return Problematics
	end
}