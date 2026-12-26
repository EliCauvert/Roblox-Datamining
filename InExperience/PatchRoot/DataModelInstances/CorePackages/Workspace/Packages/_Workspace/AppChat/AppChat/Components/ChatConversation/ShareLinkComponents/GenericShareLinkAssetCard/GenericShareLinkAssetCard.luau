-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local ReactModule = require(AppChat.Parent.React)
local AssetCardViewModule = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardView)
local UseGenericShareLinkAssetCardViewModelModule = require(script.Parent.useGenericShareLinkAssetCardViewModel)

return ReactModule.memo(function(p1)
	-- upvalues: UseGenericShareLinkAssetCardViewModelModule (copy), ReactModule (copy), AssetCardViewModule (copy)
	return ReactModule.createElement(AssetCardViewModule, (UseGenericShareLinkAssetCardViewModelModule(p1)))
end)