-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local MessageEffectModule = require(ExpChat.MessageEffects.MessageEffect)
local GetMessageEffectsModule = require(ExpChat.MessageEffects.getMessageEffects)
local GetBubbleChatDisplayTextModule = require(script.Parent.getBubbleChatDisplayText)

return function(p1): boolean
	-- upvalues: GetMessageEffectsModule (copy), GetBubbleChatDisplayTextModule (copy), MessageEffectModule (copy)
	return table.find(GetMessageEffectsModule(GetBubbleChatDisplayTextModule(p1)), MessageEffectModule.BorderlessBubbleChat) ~= nil
end