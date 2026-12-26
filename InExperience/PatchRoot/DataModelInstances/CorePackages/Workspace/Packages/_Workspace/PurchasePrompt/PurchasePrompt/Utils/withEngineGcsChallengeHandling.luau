-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local CryoModule = require(Parent.Cryo)
local PromiseModule = require(Parent.Promise)
local GenericChallengesModule = require(Parent.GenericChallenges)
local Middleware = GenericChallengesModule.Middleware
local ChallengeRequestWrapperFunction = Middleware.ChallengeRequestWrapper
local ChallengeError = Middleware.ChallengeError
local ErrorKind = GenericChallengesModule.Types.ErrorKind
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local PromiseModule1 = require(PurchasePrompt.Promise)
local ReportEngineGcsChallengeModule = require(PurchasePrompt.Telemetry.reportEngineGcsChallenge)

return function(p1, p2, p3)
	-- upvalues: ReportEngineGcsChallengeModule (copy), CryoModule (copy), PromiseModule (copy), ChallengeRequestWrapperFunction (copy), PromiseModule1 (copy), ChallengeError (copy), ErrorKind (copy), PurchaseErrorModule (copy)
	local ChallengeRequestWrapperResult = ChallengeRequestWrapperFunction(function(_, _, p4)
		-- upvalues: ReportEngineGcsChallengeModule (upval), CryoModule (upval), p1 (copy), PromiseModule (upval), p2 (copy)
		local Headers = p4 and p4.headers
		
		if Headers then
			ReportEngineGcsChallengeModule("Solved", Headers["rblx-challenge-type"])
		end
		local JoinResult = CryoModule.Dictionary.join(p1 or {}, { ReturnGcsChallenge = true, GcsChallengeHeaders = Headers })
		
		return (PromiseModule.new(function(Callback1, Callback)
			-- upvalues: p2 (upval), JoinResult (copy), ReportEngineGcsChallengeModule (upval), Headers (copy)
			task.spawn(function()
				-- upvalues: p2 (upval), JoinResult (upval), Callback (copy), ReportEngineGcsChallengeModule (upval), Headers (upval), Callback1 (copy)
				local Success, Result = pcall(p2, JoinResult)
				
				if not Success then
					Callback(Result)
					
					return
				end
				if type(Result) == "table" and Result.gcsChallenge ~= nil then
					local Headers1 = Result.gcsChallenge.Headers
					ReportEngineGcsChallengeModule(if Headers then "ChallengedAgain" else "Shown", Headers1 and Headers1["rblx-challenge-type"])
					Callback(Result.gcsChallenge)
				else
					Callback1(Result)
				end
			end)
		end))
	end, p3)
	
	return PromiseModule1.new(function(p4, Callback)
		-- upvalues: ChallengeRequestWrapperResult (copy), ChallengeError (upval), ErrorKind (upval), ReportEngineGcsChallengeModule (upval), PurchaseErrorModule (upval)
		ChallengeRequestWrapperResult("", "POST", {}):andThen(p4, function(p5)
			-- upvalues: ChallengeError (upval), Callback (copy), ErrorKind (upval), ReportEngineGcsChallengeModule (upval), PurchaseErrorModule (upval)
			if ChallengeError.match(p5) then
				local Inverted: boolean = p5.kind == ErrorKind.Invalidated and not (p5.data and p5.data.errorCode)
				ReportEngineGcsChallengeModule(if Inverted then "Cancelled" else "Failed", p5.data and p5.data.challengeType)
				Callback(if Inverted then PurchaseErrorModule.ChallengeCancelled else p5)
			else
				Callback(p5)
			end
		end)
	end)
end