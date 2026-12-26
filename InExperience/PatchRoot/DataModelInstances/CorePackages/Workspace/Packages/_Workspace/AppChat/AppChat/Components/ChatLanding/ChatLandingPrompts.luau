-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(Parent.React)
local UseNavigationFocusFunction = require(Parent.Navigation).useNavigationFocus
local UseChatIsVisibleModule = require(AppChat.Hooks.useChatIsVisible)

return function(p1)
	-- upvalues: UseNavigationFocusFunction (copy), UseChatIsVisibleModule (copy)
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseChatIsVisibleModuleResult = UseChatIsVisibleModule()
	
	if UseNavigationFocusResult and UseChatIsVisibleModuleResult then
		return p1.renderPrompts()
	else
		return nil
	end
end