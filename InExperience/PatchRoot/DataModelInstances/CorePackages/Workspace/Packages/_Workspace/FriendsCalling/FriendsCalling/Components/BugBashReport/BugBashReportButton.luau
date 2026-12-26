-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local GetBugBashReportStoreModule = require(FriendsCalling.Stores.GetBugBashReportStore)
local IconButton = FoundationModule.IconButton
local IconName = FoundationModule.Enums.IconName
local InputSize = FoundationModule.Enums.InputSize

return function(Frame)
	-- upvalues: GetBugBashReportStoreModule (copy), ReactModule (copy), IconButton (copy), IconName (copy), InputSize (copy)
	return ReactModule.createElement(IconButton, {
		isCircular = true,
		icon = IconName.Bug,
		size = Frame.size or InputSize.Medium,
		onActivated = GetBugBashReportStoreModule(false).open,
		testId = Frame.testId or "friends-calling-bug-bash-open",
		LayoutOrder = Frame.LayoutOrder
	})
end