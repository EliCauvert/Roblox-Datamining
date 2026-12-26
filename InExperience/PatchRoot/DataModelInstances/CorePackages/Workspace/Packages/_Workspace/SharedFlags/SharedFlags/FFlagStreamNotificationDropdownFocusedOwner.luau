-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FFlagAppChatRemoveNotificationsModule = require(script.Parent.FFlagAppChatRemoveNotifications)
local FFlagStreamNotificationDropdownSingleOwnerModule = require(script.Parent.FFlagStreamNotificationDropdownSingleOwner)

return game:DefineFastFlag("StreamNotificationDropdownFocusedOwner", false) and (FFlagAppChatRemoveNotificationsModule and FFlagStreamNotificationDropdownSingleOwnerModule)