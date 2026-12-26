-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local v1 = nil
local Signal, Signal2 = require(script.Parent.Parent.Parent.Signals).createSignal(false)

local function createSettingsHubService()
	-- upvalues: v1 (ref), Signal (copy), Signal2 (copy)
	return {
		register = function(p1)
			-- upvalues: v1 (upval)
			v1 = p1
		end,
		hubRef = function()
			-- upvalues: v1 (upval)
			return v1 and v1.HubRef or nil
		end,
		pageRef = function()
			-- upvalues: v1 (upval)
			return v1 and v1.Page or nil
		end,
		showMenuButtonsContainer = Signal,
		setShowMenuButtonsContainer = Signal2
	}
end

return (createSettingsHubService())