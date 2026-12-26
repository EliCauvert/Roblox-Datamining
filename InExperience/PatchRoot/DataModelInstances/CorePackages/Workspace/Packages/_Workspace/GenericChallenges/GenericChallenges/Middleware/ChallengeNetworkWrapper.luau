-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.HttpClient)
local IsChallengeHttpResponseModule = require(script.Parent.IsChallengeHttpResponse)
local InterceptChallengeModule = require(script.Parent.InterceptChallenge)
local ChallengeErrorModule = require(script.Parent.ChallengeError)
local ErrorKindModule = require(GenericChallenges.Types.ErrorKind)
local FFlagExternalIdentityAccessChallengeSupportModule = require(script.Parent.Flags.FFlagExternalIdentityAccessChallengeSupport)

local function markChallengeNotCompleted(Tbl, p1) --[[ Line: 22 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: FFlagExternalIdentityAccessChallengeSupportModule (copy), ChallengeErrorModule (copy), ErrorKindModule (copy)
	if FFlagExternalIdentityAccessChallengeSupportModule then
		local Kind = if ChallengeErrorModule.match(p1) then p1.kind else ErrorKindModule.Unknown
		local Copy = table.clone(Tbl)
		Copy.challengeErrorKind = ErrorKindModule.toRawValue(Kind)
		
		return Copy
	else
		return Tbl
	end
end

return function(p1, p2)
	-- upvalues: InterceptChallengeModule (copy), PromiseModule (copy), IsChallengeHttpResponseModule (copy), FFlagExternalIdentityAccessChallengeSupportModule (copy), ChallengeErrorModule (copy), ErrorKindModule (copy), markChallengeNotCompleted (copy)
	local p3 = p2 or InterceptChallengeModule
	
	return {
		request = function(Tbl, Callback)
			-- upvalues: PromiseModule (upval), p1 (copy), IsChallengeHttpResponseModule (upval), p3 (copy), FFlagExternalIdentityAccessChallengeSupportModule (upval), ChallengeErrorModule (upval), ErrorKindModule (upval), markChallengeNotCompleted (upval)
			local Flag = false
			local Flag1 = false
			local RequestResult = nil
			
			local function settle(p4, p5)
				-- upvalues: Flag (ref), Flag1 (ref), Callback (copy)
				if not Flag and not Flag1 then
					Flag1 = true
					Callback(p4, p5)
				end
			end
			
			local function retryWithChallengeHeaders(p4)
				-- upvalues: Flag (ref), PromiseModule (upval), Tbl (copy), RequestResult (ref), p1 (upval)
				if Flag then
					return PromiseModule.reject()
				else
					return PromiseModule.new(function(Callback)
						-- upvalues: Tbl (upval), p4 (copy), RequestResult (upval), p1 (upval)
						local Copy = if Tbl.headers then table.clone(Tbl.headers) else {}
						
						for i, Value in p4 do
							Copy[i] = Value
						end
						local Copy1 = table.clone(Tbl)
						Copy1.headers = Copy
						RequestResult = p1.request(Copy1, function(Success, Response)
							-- upvalues: Callback (copy)
							Callback({ success = Success, response = Response })
						end)
					end)
				end
			end
			
			RequestResult = p1.request(Tbl, function(p5, p6)
				-- upvalues: RequestResult (ref), Flag (ref), Flag1 (ref), Callback (copy), IsChallengeHttpResponseModule (upval), p3 (upval), retryWithChallengeHeaders (copy), FFlagExternalIdentityAccessChallengeSupportModule (upval), ChallengeErrorModule (upval), ErrorKindModule (upval), markChallengeNotCompleted (upval)
				RequestResult = nil
				
				if Flag then return end
				if p5 then
					local Headers = p6.headers
					
					if Headers and IsChallengeHttpResponseModule(p6.statusCode, Headers) then
						local Success, Result = pcall(p3, {
							rawResponseHeaders = Headers,
							retryRequestCallback = retryWithChallengeHeaders
						})
						
						if Success then
							Result:andThen(function(Result)
								-- upvalues: Flag (upval), Flag1 (upval), Callback (upval)
								local Success = Result.success
								local Response = Result.response
								
								if not Flag then
									if Flag1 then return end
									Flag1 = true
									Callback(Success, Response)
								end
							end):catch(function(Err)
								-- upvalues: p5 (copy), p6 (copy), FFlagExternalIdentityAccessChallengeSupportModule (upval), ChallengeErrorModule (upval), ErrorKindModule (upval), Flag (upval), Flag1 (upval), Callback (upval), markChallengeNotCompleted (upval)
								local MarkChallengeNotCompletedResult = markChallengeNotCompleted(p6, Err)
								if not Flag then
									if Flag1 then return end
									Flag1 = true
									Callback(p5, MarkChallengeNotCompletedResult)
								end
							end)
							
							return
						end
						local MarkChallengeNotCompletedResult = markChallengeNotCompleted(p6, nil)
						if not Flag then
							if Flag1 then return end
							Flag1 = true
							Callback(p5, MarkChallengeNotCompletedResult)
						end
						return
					elseif not Flag then
						if Flag1 then return end
						Flag1 = true
						Callback(p5, p6)
					end
				elseif not Flag then
					if Flag1 then return end
					Flag1 = true
					Callback(p5, p6)
				end
			end)
			
			return function()
				-- upvalues: Flag (ref), RequestResult (ref)
				Flag = true
				
				if RequestResult ~= nil then
					RequestResult()
					RequestResult = nil
				end
			end
		end
	}
end