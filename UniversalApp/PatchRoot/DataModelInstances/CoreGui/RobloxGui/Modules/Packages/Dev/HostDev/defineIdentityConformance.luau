local _ = script:FindFirstAncestor("HostDev").Parent.Parent
local list = { "unknown", "signedIn", "signedOut" }

return function(p1, p2, Callback)
	-- upvalues: list (copy)
	p1.describe(`{p2} identity invariant`, function()
		-- upvalues: p1 (copy), Callback (copy), list (upval)
		p1.it("has a positive integer id exactly when signed in", function()
			-- upvalues: Callback (upval), list (upval)
			local CallbackResult = Callback()
			
			for _, value in list do
				local v1 = if value == "signedIn" then 7 else nil
				CallbackResult.feed(v1, value)
				assert(CallbackResult.identity.signInState(false) == value, `status is {value}`)
				assert(CallbackResult.identity.userId(false) == v1, `in {value} the id is {tostring(v1)}`)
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
			
			for _, value in list do
				CallbackResult.feed(if value == "signedIn" then 7 else nil, value)
				local LocalUserResult = CallbackResult.identity.localUser(false)
				assert(LocalUserResult ~= nil == (CallbackResult.identity.userId(false) ~= nil), `in {value} the local user follows the id`)
				assert(LocalUserResult == nil or LocalUserResult.displayName ~= "", `in {value} the local user has a display name`)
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