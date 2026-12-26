-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("SocialTabsPage").Parent.React)
local SocialTabsContextModule = require(script.Parent.SocialTabsContext)

return function()
	-- upvalues: ReactModule (copy), SocialTabsContextModule (copy)
	local UseContextResult = ReactModule.useContext(SocialTabsContextModule)
	assert(UseContextResult ~= nil, "useSocialTabsContext must be used within a SocialTabsContext.Provider")
	
	return UseContextResult
end