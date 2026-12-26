-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local GameInvite = script:FindFirstAncestor("GameInvite")
local Components = GameInvite.Components
local Context = GameInvite.Context
local ReactModule = require(GameInvite.Parent.React)
local GameInviteContextProviderModule = require(Context.GameInviteContextProvider)
local GameInviteContentModule = require(Components.GameInviteContent)
local _ = require(GameInvite.gameInviteModalType)

return function(p1)
	-- upvalues: ReactModule (copy), GameInviteContextProviderModule (copy), GameInviteContentModule (copy)
	return ReactModule.createElement(GameInviteContextProviderModule, {
		options = p1.options,
		serverType = p1.serverType,
		gameDetails = p1.gameDetails,
		isLoadingCustomParams = p1.isLoading,
		isCoreScript = p1.isCoreScript
	}, {
		GameInviteContent = ReactModule.createElement(GameInviteContentModule, {
			isLoadingCustomParams = p1.isLoading,
			disableSelectionParentManagement = p1.disableSelectionParentManagement,
			hideCloseButton = p1.hideCloseButton
		})
	})
end