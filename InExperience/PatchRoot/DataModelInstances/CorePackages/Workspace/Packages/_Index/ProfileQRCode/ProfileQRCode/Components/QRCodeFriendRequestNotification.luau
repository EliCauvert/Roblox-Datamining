-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local QRCodeFriendRequestNotificationModule = require(script.QRCodeFriendRequestNotification)
local QRCodeFriendRequestNotificationV2Module = require(script.QRCodeFriendRequestNotificationV2)

return if require(script:FindFirstAncestor("ProfileQRCode").Flags.FFlagQRCodeFriendRequestNotificationV2) then QRCodeFriendRequestNotificationV2Module else QRCodeFriendRequestNotificationModule