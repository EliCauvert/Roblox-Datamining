-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script:FindFirstAncestor("NotificationsCommon").Parent
local FFlagGameInviteEnableJoinForPioneer = require(Parent.SharedFlags).FFlagGameInviteEnableJoinForPioneer
local IsPioneerLaunch = if FFlagGameInviteEnableJoinForPioneer then require(Parent.PioneerUtils).isPioneerLaunch else nil

return if FFlagGameInviteEnableJoinForPioneer then IsPioneerLaunch() else false