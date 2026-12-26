-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local FFlagFriendsCallingBugBashReportModule = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReport)
local FFlagFriendsCallingCallPipModule = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local FFlagFriendsCallingClientGateDev = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV

return game:DefineFastFlag("FriendsCallingBugBashReportInChat", false) and (FFlagFriendsCallingBugBashReportModule and (FFlagFriendsCallingCallPipModule and FFlagFriendsCallingClientGateDev))