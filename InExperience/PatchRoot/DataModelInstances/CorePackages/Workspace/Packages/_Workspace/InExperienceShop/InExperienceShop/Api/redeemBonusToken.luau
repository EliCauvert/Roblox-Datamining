-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.2ms ]]

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local ErrorsModule = require(script.Parent.Errors)
local ShopDebugLoggerModule = require(InExperienceShop.Internal.ShopDebugLogger)
local FIntRedeemBonusTokenTimeoutMsModule = require(InExperienceShop.Flags.FIntRedeemBonusTokenTimeoutMs)
local Text = Url.APIS_URL .. "payments-bonus-service/v1/redeem-bonus-token"

local function httpStatusCodeFromError(Input): number --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	return (tonumber(string.match(tostring(Input), "HTTP (%d%d%d)")))
end

return function(BonusJwt, UniverseId)
	-- upvalues: PromiseModule (copy), FIntRedeemBonusTokenTimeoutMsModule (copy), ShopDebugLoggerModule (copy), ErrorsModule (copy), HttpRbxApiService (copy), Text (copy), HttpService (copy), httpStatusCodeFromError (copy)
	return PromiseModule.new(function(Callback, Callback1)
		-- upvalues: FIntRedeemBonusTokenTimeoutMsModule (upval), ShopDebugLoggerModule (upval), ErrorsModule (upval), BonusJwt (copy), UniverseId (copy), HttpRbxApiService (upval), Text (upval), HttpService (upval), httpStatusCodeFromError (upval)
		task.spawn(function()
			-- upvalues: Callback (copy), Callback1 (copy), FIntRedeemBonusTokenTimeoutMsModule (upval), ShopDebugLoggerModule (upval), ErrorsModule (upval), BonusJwt (upval), UniverseId (upval), HttpRbxApiService (upval), Text (upval), HttpService (upval), httpStatusCodeFromError (upval)
			local Flag = false
			
			local function settleResolve(PaymentSessionId) --[[ Line: 26 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: Flag (ref), Callback (upval)
				if not Flag then
					Flag = true
					Callback(PaymentSessionId)
				end
			end
			
			local function settleReject(RedeemBonusTokenHttp) --[[ Line: 33 | Recovered 4 calls inlined by the compiler ]]
				-- upvalues: Flag (ref), Callback1 (upval)
				if not Flag then
					Flag = true
					Callback1(RedeemBonusTokenHttp)
				end
			end
			
			if FIntRedeemBonusTokenTimeoutMsModule > 0 then
				task.delay(FIntRedeemBonusTokenTimeoutMsModule / 1000, function()
					-- upvalues: Flag (ref), ShopDebugLoggerModule (upval), FIntRedeemBonusTokenTimeoutMsModule (upval), ErrorsModule (upval), Callback1 (upval)
					if Flag then return end
					ShopDebugLoggerModule.logLazy(function(): string
						-- upvalues: FIntRedeemBonusTokenTimeoutMsModule (upval)
						return "redeemBonusToken: timed out after " .. FIntRedeemBonusTokenTimeoutMsModule .. "ms"
					end)
					local RedeemBonusTokenTimedOut = ErrorsModule.networkError("redeemBonusToken: timed out", FIntRedeemBonusTokenTimeoutMsModule)
					
					if not Flag then
						Flag = true
						Callback1(RedeemBonusTokenTimedOut)
					end
				end)
			end
			local Data = { bonusJwt = BonusJwt, universeId = UniverseId }
			ShopDebugLoggerModule.logLazy(function(): string
				-- upvalues: UniverseId (upval)
				return "redeemBonusToken: POST universeId=" .. UniverseId
			end)
			local StartTimerResult = ShopDebugLoggerModule.startTimer()
			local Success, Result = pcall(function()
				-- upvalues: HttpRbxApiService (upval), Text (upval), HttpService (upval), Data (copy)
				return HttpRbxApiService:PostAsyncFullUrl(Text, HttpService:JSONEncode(Data))
			end)
			
			if Success then
				ShopDebugLoggerModule.logElapsed("redeemBonusToken: HTTP response received", StartTimerResult)
				local Success1, Result1 = pcall(function()
					-- upvalues: HttpService (upval), Result (copy)
					return HttpService:JSONDecode(Result)
				end)
				
				if Success1 then
					local PaymentSessionId = if typeof(Result1) == "table" then Result1.paymentSessionId else nil
					
					if typeof(PaymentSessionId) == "string" and PaymentSessionId ~= "" then
						ShopDebugLoggerModule.log("redeemBonusToken: success")
						settleResolve(PaymentSessionId)
					else
						ShopDebugLoggerModule.log("redeemBonusToken: schema error, missing paymentSessionId")
						local RedeemBonusTokenMalformedResponseExpectedPaymentSessionIdString = ErrorsModule.schemaError("redeemBonusToken: malformed response, expected { paymentSessionId = string }", Result1)
						settleReject(RedeemBonusTokenMalformedResponseExpectedPaymentSessionIdString)
					end
				else
					ShopDebugLoggerModule.logLazy(function(): string
						-- upvalues: Result1 (copy)
						return "redeemBonusToken: JSON parse error=" .. tostring(Result1)
					end)
					local RedeemBonusTokenResponseBodyIsNotValidJson = ErrorsModule.parseError("redeemBonusToken: response body is not valid JSON", Result1)
					settleReject(RedeemBonusTokenResponseBodyIsNotValidJson)
				end
			else
				ShopDebugLoggerModule.logElapsed("redeemBonusToken: HTTP error", StartTimerResult)
				ShopDebugLoggerModule.logLazy(function(): string
					-- upvalues: Result (copy)
					return "redeemBonusToken: HTTP error detail=" .. tostring(Result)
				end)
				
				if httpStatusCodeFromError(Result) == 400 then
					local RedeemBonusTokenHttp400 = ErrorsModule.badRequestError("redeemBonusToken: HTTP 400", Result)
					settleReject(RedeemBonusTokenHttp400)
				else
					local RedeemBonusTokenHttpRequestFailed = ErrorsModule.networkError("redeemBonusToken: HTTP request failed", Result)
					settleReject(RedeemBonusTokenHttpRequestFailed)
				end
			end
		end)
	end)
end