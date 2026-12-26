-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("ExpChatIntegration").Parent.React)
local UseChatPlatformModule = require(script.Parent.useChatPlatform)

return function()
	-- upvalues: UseChatPlatformModule (copy), ReactModule (copy)
	local GetTransparencyStoreFunction = UseChatPlatformModule().getTransparencyStore
	
	return {
		onFocusGained = ReactModule.useCallback(function()
			-- upvalues: GetTransparencyStoreFunction (copy)
			GetTransparencyStoreFunction(false).setTextboxFocus()
		end, { GetTransparencyStoreFunction }),
		onFocusLost = ReactModule.useCallback(function()
			-- upvalues: GetTransparencyStoreFunction (copy)
			GetTransparencyStoreFunction(false).clearTextboxFocus()
		end, { GetTransparencyStoreFunction })
	}
end