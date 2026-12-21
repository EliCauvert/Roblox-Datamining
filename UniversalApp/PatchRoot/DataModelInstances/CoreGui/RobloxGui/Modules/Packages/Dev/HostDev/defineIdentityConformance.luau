local _ = script:FindFirstAncestor("HostDev").Parent.Parent
local list = { "unknown", "signedIn", "signedOut" }

return function(p1, p2, Callback)
	-- upvalues: list (copy)
	p1.describe(`{p2} identity invariant`, function()
		-- upvalues: p1 (copy), Callback (copy), list (upval)
		p1.it("has a positive integer id exactly when signed in", function()
			-- upvalues: Callback (upval), list (upval)
			local CallbackResult = Callback()
			local States = CallbackResult.states or list
			for _, state in States do
				local v1 = if state == "signedIn" then 7 else nil
				CallbackResult.feed(v1, state)
				assert(CallbackResult.identity.signInState(false) == state, `status is {state}`)
				assert(CallbackResult.identity.userId(false) == v1, `in {state} the id is {tostring(v1)}`)
			end
		end)
		p1.it("never lets the sentinel ids 0 and -1 out", function()
			-- upvalues: Callback (upval)
			local CallbackResult = Callback()
			
			for _, value in { 0, -1 } do
				pcall(function()
					-- upvalues: CallbackResult (copy), value (copy)
					CallbackResult.feed(value, "signedIn")
				end)
				pcall(function()
					-- upvalues: CallbackResult (copy), value (copy)
					CallbackResult.feed(value, "signedOut")
				end)
				local UserIdResult: number = CallbackResult.identity.userId(false)
				assert(UserIdResult == nil or UserIdResult > 0, `sentinel {value} left the host`)
			end
		end)
		p1.it("has the local user exactly when it has a user id, with a display name", function()
			-- upvalues: Callback (upval), list (upval)
			local CallbackResult = Callback()
			local States = CallbackResult.states or list
			for _, state in States do
				CallbackResult.feed(if state == "signedIn" then 7 else nil, state)
				local LocalUserResult = CallbackResult.identity.localUser(false)
				assert(LocalUserResult ~= nil == (CallbackResult.identity.userId(false) ~= nil), `in {state} the local user follows the id`)
				assert(LocalUserResult == nil or LocalUserResult.displayName ~= "", `in {state} the local user has a display name`)
			end
		end)
		p1.it("has the writers, and every writer keeps id, status and account facts together", function()
			-- upvalues: Callback (upval)
			local CallbackResult = Callback()
			CallbackResult.feed(3, "signedIn")
			assert(typeof(CallbackResult.identity.signOut) == "function", "signOut")
			assert(typeof(CallbackResult.identity.reportSignedOut) == "function", "reportSignedOut")
			assert(typeof(CallbackResult.identity.takeLaunchSwitch) == "function", "takeLaunchSwitch")
			local LocalUserResult = CallbackResult.identity.localUser(false)
			local DisplayName = if LocalUserResult then LocalUserResult.displayName else nil
			local CompleteSignInResult = CallbackResult.identity.completeSignIn({
				method = "login",
				user = {
					userId = 8,
					username = "eight",
					displayName = "Eight",
					membershipType = 0,
					isUnder13 = false,
					isVerified = false,
					hasRobloxSubscription = false,
					countryCode = "US"
				}
			})
			
			if CallbackResult.writable == false then
				assert(CompleteSignInResult == "refused", "a host that does not own its identity refuses completeSignIn")
				assert(CallbackResult.identity.userId(false) == 3, "the refused sign-in changed nothing")
				assert(CallbackResult.identity.signInState(false) == "signedIn", "the refused sign-in left the state")
				local LocalUserResult1 = CallbackResult.identity.localUser(false)
				assert(LocalUserResult1 ~= nil and LocalUserResult1.displayName == DisplayName, "the refused sign-in left the account facts")
				
				return
			end
			assert(CompleteSignInResult ~= "refused", "completeSignIn is not refused")
			local SignInStateResult = CallbackResult.identity.signInState(false)
			assert(SignInStateResult == "signedIn" and CallbackResult.identity.userId(false) == 8 and (CallbackResult.identity.localUser(false) or { displayName = "" }).displayName == "Eight" or CompleteSignInResult == "switching" and SignInStateResult == "unknown" and CallbackResult.identity.userId(false) == nil, "completeSignIn leaves the new user signed in, or unknown while a relaunch is pending")
			
			if SignInStateResult == "signedIn" then
				CallbackResult.identity.signOut()
				assert(CallbackResult.identity.signInState(false) == "signedOut", "signOut signs out")
				assert(CallbackResult.identity.userId(false) == nil and CallbackResult.identity.localUser(false) == nil, "no user once signed out")
			end
		end)
		p1.it("keeps id and status together after every change", function()
			-- upvalues: Callback (upval)
			local CallbackResult = Callback()
			CallbackResult.feed(3, "signedIn")
			CallbackResult.feed(nil, "signedOut")
			assert(CallbackResult.identity.userId(false) == nil and CallbackResult.identity.signInState(false) == "signedOut", "signed out")
			CallbackResult.feed(4, "signedIn")
			assert(CallbackResult.identity.userId(false) == 4 and CallbackResult.identity.signInState(false) == "signedIn", "signed in")
		end)
	end)
end