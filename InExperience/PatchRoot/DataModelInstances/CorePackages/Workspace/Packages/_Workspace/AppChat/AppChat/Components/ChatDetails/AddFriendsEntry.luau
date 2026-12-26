-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local MemoFunction = ReactModule.memo
local IconWithTextCellModule = require(AppChat.Components.Cells.IconWithTextCell)
local FFlagDebugAppChatEnableDomLocatorsModule = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocatorsModule = require(AppChat.Utils.DomLocators)
local Config = {
	Text = "(translated 'add friends' text here)",
	iconImage = nil,
	iconSize = 36,
	iconCellWidth = 60,
	cellHeight = 64,
	onActivated = nil,
	LayoutOrder = 0,
	style = nil
}

function AddFriendsEntry(p1)
	-- upvalues: CryoModule (copy), Config (copy), ReactModule (copy), IconWithTextCellModule (copy), FFlagDebugAppChatEnableDomLocatorsModule (copy), DomLocatorsModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Config, p1)
	
	return ReactModule.createElement(IconWithTextCellModule, {
		showDivider = false,
		Size = UDim2.new(1, 0, 0, JoinResult.cellHeight),
		primaryIcon = JoinResult.iconImage,
		primaryIconSize = JoinResult.iconSize,
		iconCellWidth = JoinResult.iconCellWidth,
		Text = JoinResult.Text,
		onActivated = JoinResult.onActivated,
		LayoutOrder = JoinResult.LayoutOrder,
		style = JoinResult.style,
		testId = if FFlagDebugAppChatEnableDomLocatorsModule then DomLocatorsModule.chatDetailsListActionButton(JoinResult.Text) else nil
	})
end

return MemoFunction(AddFriendsEntry)