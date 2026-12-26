-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local IsPageAvailableModule = require(AppChat.Utils.isPageAvailable)
local UseChatPlacementContextFunction = require(AppChat.Contexts.ChatPlacementContext).useChatPlacementContext
local FFlagAppChatOnConsoles = require(Parent.SharedFlags).FFlagAppChatOnConsoles
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy

return function(List)
	-- upvalues: UseChatPlacementContextFunction (copy), FFlagAppChatOnConsoles (copy), UseAppPolicyFunction (copy), IsPageAvailableModule (copy)
	local ChatPlacement = UseChatPlacementContextFunction().chatPlacement
	local UseAppPolicyResult = if FFlagAppChatOnConsoles then UseAppPolicyFunction(function(p1)
		return p1.getWebViewSupport()
	end) else nil
	local T = {}
	
	for _, Value in List do
		T[Value] = IsPageAvailableModule(Value, ChatPlacement, if FFlagAppChatOnConsoles then UseAppPolicyResult else nil)
	end
	return T
end