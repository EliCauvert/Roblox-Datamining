-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local UseAppPolicyModule = require(AppChat.Hooks.useAppPolicy)
local UseIsChatEnabledModule = require(AppChat.Hooks.useIsChatEnabled)

return function()
	-- upvalues: UseAppPolicyModule (copy), UseIsChatEnabledModule (copy)
	local UseAppPolicyModuleResult = UseAppPolicyModule(function(p1)
		return p1.getChatHeaderSearch()
	end)
	local UseIsChatEnabledModuleResult = UseIsChatEnabledModule()
	
	return UseAppPolicyModuleResult and UseIsChatEnabledModuleResult or false
end