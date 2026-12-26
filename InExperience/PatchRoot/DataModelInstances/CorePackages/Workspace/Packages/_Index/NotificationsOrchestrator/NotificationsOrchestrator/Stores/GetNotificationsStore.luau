-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")

return require(NotificationsOrchestrator.Parent.Signals).createComputed((require(NotificationsOrchestrator.Internal.createNotificationsStore)))