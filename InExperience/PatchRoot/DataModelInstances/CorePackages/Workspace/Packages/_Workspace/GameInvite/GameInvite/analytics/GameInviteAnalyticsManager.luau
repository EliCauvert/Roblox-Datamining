-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local GameInvite = script:FindFirstAncestor("GameInvite")
local GameInviteAnalyticsModule = require(GameInvite.analytics.GameInviteAnalytics)
local Parent = GameInvite.Parent
local EventStream = require(Parent.Analytics).AnalyticsReporters.EventStream
local Diag = require(Parent.Analytics).AnalyticsReporters.Diag

return (GameInviteAnalyticsModule.new():withEventStream(EventStream.new(RbxAnalyticsService)):withDiag(Diag.new(RbxAnalyticsService)))