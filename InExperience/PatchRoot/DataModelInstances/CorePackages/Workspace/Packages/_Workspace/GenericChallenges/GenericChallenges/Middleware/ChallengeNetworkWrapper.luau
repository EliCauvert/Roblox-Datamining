local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local PromiseModule = require(Parent.Promise)
local _ = require(Parent.HttpClient)
local IsChallengeHttpResponseModule = require(script.Parent.IsChallengeHttpResponse)
local InterceptChallengeModule = require(script.Parent.InterceptChallenge)
local ChallengeErrorModule = require(script.Parent.ChallengeError)
local ErrorKindModule = require(GenericChallenges.Types.ErrorKind)
local FFlagExternalIdentityAccessChallengeSupportModule = require(script.Parent.Flags.FFlagExternalIdentityAccessChallengeSupport)

local function _(Tbl, p1)
	-- upvalues: FFlagExternalIdentityAccessChallengeSupportModule (copy), ChallengeErrorModule (copy), ErrorKindModule (copy)
	if FFlagExternalIdentityAccessChallengeSupportModule then
		local Copy = table.clone(Tbl)
		Copy.challengeErrorKind = ErrorKindModule.toRawValue(if ChallengeErrorModule.match(p1) then p1.kind else ErrorKindModule.Unknown)
		
		return Copy
	else
		return Tbl
	end
end

return function(p1, p2)
	-- upvalues: InterceptChallengeModule (copy), PromiseModule (copy), IsChallengeHttpResponseModule (copy), FFlagExternalIdentityAccessChallengeSupportModule (copy), ChallengeErrorModule (copy), ErrorKindModule (copy)
	local P2 = p2 or InterceptChallengeModule
	
	return {
		request = function(Tbl, Callback)
			-- upvalues: PromiseModule (upval), p1 (copy), IsChallengeHttpResponseModule (upval), P2 (copy), FFlagExternalIdentityAccessChallengeSupportModule (upval), ChallengeErrorModule (upval), ErrorKindModule (upval)
			local Flag = false
			local Flag1 = false
			local RequestResult = nil
			
			local function _(p3, p4)
				-- upvalues: Flag (ref), Flag1 (ref), Callback (copy)
				if not Flag and not Flag1 then
					Flag1 = true
					Callback(p3, p4)
					
					return
				end
			end
			
			local function retryWithChallengeHeaders(p3)
				-- upvalues: Flag (ref), PromiseModule (upval), Tbl (copy), RequestResult (ref), p1 (upval)
				return if Flag then PromiseModule.reject() else PromiseModule.new(function(Callback)
					-- upvalues: Tbl (upval), p3 (copy), RequestResult (upval), p1 (upval)
					local Copy = if Tbl.headers then table.clone(Tbl.headers) else {}
					for i, value in p3 do
						Copy[i] = value
					end
					local Copy1 = table.clone(Tbl)
					Copy1.headers = Copy
					RequestResult = p1.request(Copy1, function(Success, Response)
						-- upvalues: Callback (copy)
						Callback({ success = Success, response = Response })
					end)
				end)
			end
			
			RequestResult = p1.request(Tbl, function(p4, Tbl)
				-- upvalues: RequestResult (ref), Flag (ref), Flag1 (ref), Callback (copy), IsChallengeHttpResponseModule (upval), P2 (upval), retryWithChallengeHeaders (copy), FFlagExternalIdentityAccessChallengeSupportModule (upval), ChallengeErrorModule (upval), ErrorKindModule (upval)
				RequestResult = nil
				
				if Flag then return end
				if p4 then
					local Headers = Tbl.headers
					
					if Headers and IsChallengeHttpResponseModule(Tbl.statusCode, Headers) then
						local Success, Result = pcall(P2, {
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
								-- upvalues: p4 (copy), Tbl (copy), FFlagExternalIdentityAccessChallengeSupportModule (upval), ChallengeErrorModule (upval), ErrorKindModule (upval), Flag (upval), Flag1 (upval), Callback (upval)
								local Tbl1 = nil
								if FFlagExternalIdentityAccessChallengeSupportModule then
									local Copy = table.clone(Tbl)
									Copy.challengeErrorKind = ErrorKindModule.toRawValue(if ChallengeErrorModule.match(Err) then Err.kind else ErrorKindModule.Unknown)
									Tbl1 = Copy
								else
									Tbl1 = Tbl
								end
								if not Flag then
									if Flag1 then return end
									Flag1 = true
									Callback(p4, Tbl1)
								end
							end)
							
							return
						end
						local Tbl1 = nil
						if FFlagExternalIdentityAccessChallengeSupportModule then
							local Copy = table.clone(Tbl)
							Copy.challengeErrorKind = ErrorKindModule.toRawValue(if ChallengeErrorModule.match(nil) then (nil).kind else ErrorKindModule.Unknown)
							Tbl1 = Copy
						else
							Tbl1 = Tbl
						end
						if not Flag then
							if Flag1 then return end
							Flag1 = true
							Callback(p4, Tbl1)
						end
						return
					elseif not Flag then
						if Flag1 then return end
						Flag1 = true
						Callback(p4, Tbl)
					end
					return
				elseif not Flag then
					if Flag1 then return end
					Flag1 = true
					Callback(p4, Tbl)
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