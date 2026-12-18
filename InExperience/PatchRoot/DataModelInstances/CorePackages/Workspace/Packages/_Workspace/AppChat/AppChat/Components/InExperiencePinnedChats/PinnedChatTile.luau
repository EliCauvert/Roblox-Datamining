local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.SocialCommon)
local PinnedChatTileViewModule = require(script.Parent.PinnedChatTileView)
local UsePinnedChatTileViewModelModule = require(script.Parent.usePinnedChatTileViewModel)

return function(p1)
	-- upvalues: UsePinnedChatTileViewModelModule (copy), ReactModule (copy), PinnedChatTileViewModule (copy)
	local UsePinnedChatTileViewModelModuleResult = UsePinnedChatTileViewModelModule({
		userId = p1.userId,
		navigateToChat = p1.navigateToChat,
		onOpened = p1.onOpened
	})
	
	return ReactModule.createElement(PinnedChatTileViewModule, {
		userId = p1.userId,
		name = UsePinnedChatTileViewModelModuleResult.name,
		stackIndex = p1.stackIndex,
		displayOrder = p1.displayOrder,
		onActivated = UsePinnedChatTileViewModelModuleResult.onActivated
	})
end