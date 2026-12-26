-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("RobloxAppNavigation").Parent
local _ = require(Parent.Navigation)
local _ = require(Parent.Signals)
local v1 = nil
local Flag = false
local Methods = {
	dispatch = function(): boolean
		-- upvalues: Flag (ref)
		if not Flag then
			Flag = true
			print("AppNavigationRegistry: not registered. This is expected in tests that aren't testing navigation. If you *are* testing navigation, please ensure AppNavigation.lua has been required.")
		end
		return false
	end,
	getIsNavigating = function(): boolean
		return false
	end
}

return {
	register = function(p1)
		-- upvalues: v1 (ref)
		assert(v1 == nil, "Attempted to double-register AppNavigation")
		v1 = p1
	end,
	get = function()
		-- upvalues: v1 (ref), Methods (copy)
		return v1 or Methods
	end,
	isRegistered = function(): boolean
		-- upvalues: v1 (ref)
		return v1 ~= nil
	end,
	isNavigationLocked = function(p1)
		-- upvalues: v1 (ref), Methods (copy)
		local v2 = v1 or Methods
		local GetIsPendingFunction = v2.getIsPending
		
		return v2.getIsNavigating(p1) or GetIsPendingFunction ~= nil and GetIsPendingFunction(p1)
	end,
	_resetForTest = function()
		-- upvalues: v1 (ref)
		v1 = nil
	end
}