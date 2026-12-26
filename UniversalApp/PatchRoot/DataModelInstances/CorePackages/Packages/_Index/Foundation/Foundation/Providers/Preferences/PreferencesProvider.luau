-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local PreferencesContextModule = require(script.Parent.PreferencesContext)
local WithDefaultsModule = require(Foundation.Utility.withDefaults)
local Data = {
	preferredTransparency = 1,
	reducedMotion = false,
	scale = 1,
	preferredTextSize = Enum.PreferredTextSize.Medium
}

return function(p1)
	-- upvalues: ReactModule (copy), WithDefaultsModule (copy), Data (copy), PreferencesContextModule (copy)
	return ReactModule.createElement(PreferencesContextModule.Provider, {
		value = ReactModule.useMemo(function()
			-- upvalues: WithDefaultsModule (upval), p1 (copy), Data (upval)
			return WithDefaultsModule({
				preferredTextSize = p1.preferredTextSize,
				preferredTransparency = p1.preferredTransparency,
				reducedMotion = p1.reducedMotion
			}, Data)
		end, {
			p1.preferredTextSize,
			p1.preferredTransparency,
			p1.reducedMotion
		})
	}, p1.children)
end