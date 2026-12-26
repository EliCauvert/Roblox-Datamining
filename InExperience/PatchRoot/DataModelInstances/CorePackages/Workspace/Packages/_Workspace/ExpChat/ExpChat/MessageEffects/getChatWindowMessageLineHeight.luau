-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MessageEffectModule = require(script.Parent.MessageEffect)
local FIntExpChatMessageEffectChatWindowEnlargeTextSizeModule = require(script:FindFirstAncestor("ExpChat").Flags.FIntExpChatMessageEffectChatWindowEnlargeTextSize)

return function(List, A: number, B: number): number
	-- upvalues: MessageEffectModule (copy), FIntExpChatMessageEffectChatWindowEnlargeTextSizeModule (copy)
	return if List and table.find(List, MessageEffectModule.ChatWindowEnlarge) then math.clamp(FIntExpChatMessageEffectChatWindowEnlargeTextSizeModule / math.min(A, B), 1, 3) else 1
end