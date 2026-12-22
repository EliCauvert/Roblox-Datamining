local _ = script:FindFirstAncestor("RobloxAppHost").Parent

return function(Callback)
	local t = {}
	
	local function _(Key)
		-- upvalues: t (copy), Callback (copy)
		if t[Key] == nil then
			t[Key] = true
			Callback(`RobloxAppHost: identity.{Key} does nothing, the engine owns this host's identity`)
		end
	end
	
	return {
		completeSignIn = function(): string
			-- upvalues: t (copy), Callback (copy)
			if t.completeSignIn == nil then
				t.completeSignIn = true
				Callback("RobloxAppHost: identity.completeSignIn does nothing, the engine owns this host's identity")
			end
			return "refused"
		end,
		signOut = function()
			-- upvalues: t (copy), Callback (copy)
			if t.signOut == nil then
				t.signOut = true
				Callback("RobloxAppHost: identity.signOut does nothing, the engine owns this host's identity")
			end
		end,
		reportSignedOut = function()
			-- upvalues: t (copy), Callback (copy)
			if t.reportSignedOut == nil then
				t.reportSignedOut = true
				Callback("RobloxAppHost: identity.reportSignedOut does nothing, the engine owns this host's identity")
			end
		end,
		takeLaunchSwitch = function(): boolean
			return false
		end
	}
end