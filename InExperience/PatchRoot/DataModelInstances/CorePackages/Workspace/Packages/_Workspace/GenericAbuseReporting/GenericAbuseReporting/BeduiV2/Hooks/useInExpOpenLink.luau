-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Default = require(Parent.LinkingProtocol).LinkingProtocol.default
local ReactModule = require(Parent.React)

return function()
	-- upvalues: ReactModule (copy), Default (copy)
	return ReactModule.useCallback(function(p1)
		-- upvalues: Default (upval)
		if p1 ~= nil and p1 ~= "" then
			Default:openURL(p1)
		end
	end, {})
end