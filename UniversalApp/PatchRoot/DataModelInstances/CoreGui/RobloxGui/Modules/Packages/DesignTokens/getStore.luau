local Parent = script:FindFirstAncestor("DesignTokens").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local TokensAtModule = require(script.Parent.tokensAt)

local function createDesignTokens(p1)
	-- upvalues: SignalsModule (copy), TokensAtModule (copy)
	return {
		getTokens = SignalsModule.createComputed(function(p2)
			-- upvalues: TokensAtModule (upval), p1 (copy)
			return TokensAtModule(p1.getTheme(p2), p1.getDevice(p2), p1.getTokenScale(p2))
		end),
		dispose = function() end
	}
end

local DesignTokensStore = HostScopedModule("DesignTokens.store", function(p1)
	-- upvalues: createDesignTokens (copy)
	local DisplayStore = p1.getDisplayStore()
	
	return (createDesignTokens({
		getTheme = p1.getTheme,
		getDevice = DisplayStore.getDevice,
		getTokenScale = DisplayStore.getTokenScale
	}))
end)

return function()
	-- upvalues: DesignTokensStore (copy)
	return DesignTokensStore.get()
end