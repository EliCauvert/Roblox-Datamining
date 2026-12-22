local SignalsModule = require(script:FindFirstAncestor("AppShell").Parent.Signals)

local function rootFor(p1, SignInStateResult)
	return if SignInStateResult == "signedIn" then p1.initialRoute() elseif SignInStateResult == "signedOut" then p1.landingRoute else p1.startupRoute
end

local function _(p1, p2)
	local ReadyFunction = p1.ready
	
	return if ReadyFunction == nil or ReadyFunction(p2) then p1.signInState(p2) else "unknown"
end

return function(p1)
	-- upvalues: SignalsModule (copy), rootFor (copy)
	local v1 = nil
	local ReadyFunction = p1.ready
	local SignInStateResult = if ReadyFunction == nil or ReadyFunction(false) then p1.signInState(false) else "unknown"
	local UserIdResult = p1.userId(false)
	local UserIdResult1 = if p1.signInState(false) == "signedIn" then p1.userId(false) else nil
	local Effect = nil
	local v2 = nil
	local SignInStateResult1 = SignInStateResult
	
	return {
		startRoute = if SignInStateResult1 == "signedIn" then p1.initialRoute() elseif SignInStateResult1 == "signedOut" then p1.landingRoute else p1.startupRoute,
		start = function(Callback, Callback1, p2)
			-- upvalues: v2 (ref), Effect (ref), SignalsModule (upval), p1 (copy), UserIdResult1 (ref), SignInStateResult (ref), UserIdResult (ref), rootFor (upval), v1 (ref)
			v2 = p2
			Effect = SignalsModule.createEffect(function(p3)
				-- upvalues: p1 (upval), UserIdResult1 (upval), SignInStateResult (upval), UserIdResult (upval), Callback (copy), rootFor (upval), v1 (upval), Callback1 (copy)
				local UserIdResult2 = p1.userId(p3)
				local UserIdResult3 = if p1.signInState(p3) == "signedIn" then UserIdResult2 else nil
				local OnUserLeftFunction: () -> () = p1.onUserLeft
				
				if UserIdResult1 ~= nil and UserIdResult3 ~= UserIdResult1 and OnUserLeftFunction ~= nil then
					OnUserLeftFunction()
				end
				UserIdResult1 = UserIdResult3
				local ReadyFunction = p1.ready
				local SignInStateResult1 = if ReadyFunction == nil or ReadyFunction(p3) then p1.signInState(p3) else "unknown"
				local IsNotUserIdResultMatch: boolean = SignInStateResult1 == "signedIn" and SignInStateResult == "signedIn" and (UserIdResult ~= nil and (UserIdResult2 ~= nil and UserIdResult2 ~= UserIdResult))
				UserIdResult = UserIdResult2
				
				if SignInStateResult1 == SignInStateResult and not IsNotUserIdResultMatch then return end
				SignInStateResult = SignInStateResult1
				local BeforeSignedInResetFunction: () -> () = p1.beforeSignedInReset
				
				if SignInStateResult1 == "signedIn" and BeforeSignedInResetFunction ~= nil then
					BeforeSignedInResetFunction()
				end
				Callback(rootFor(p1, SignInStateResult1))
				local v3 = v1
				
				if SignInStateResult1 == "signedIn" and v3 ~= nil then
					v1 = nil
					Callback1(v3)
				end
			end)
		end,
		openDeepLink = function(p2)
			-- upvalues: v2 (ref), SignInStateResult (ref), v1 (ref)
			local Callback = v2
			
			if SignInStateResult == "signedIn" and Callback ~= nil then
				return Callback(p2)
			else
				v1 = p2
				
				return true
			end
		end,
		destroy = function()
			-- upvalues: Effect (ref)
			if Effect then
				Effect()
			end
		end
	}
end