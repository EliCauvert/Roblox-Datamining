-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.React)
local _ = FoundationModule.Enums.ButtonVariant
local _ = require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

return table.freeze({
	Status = table.freeze({ Loading = "Loading", Ready = "Ready", Error = "Error" })
})