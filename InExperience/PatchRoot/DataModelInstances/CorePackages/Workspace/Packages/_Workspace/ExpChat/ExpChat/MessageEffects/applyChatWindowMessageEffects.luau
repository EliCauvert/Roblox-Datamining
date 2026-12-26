-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MessageEffectModule = require(script.Parent.MessageEffect)
local FIntExpChatMessageEffectChatWindowEnlargeTextSizeModule = require(script:FindFirstAncestor("ExpChat").Flags.FIntExpChatMessageEffectChatWindowEnlargeTextSize)

return function(p1, List)
	-- upvalues: MessageEffectModule (copy), FIntExpChatMessageEffectChatWindowEnlargeTextSizeModule (copy)
	return if List and table.find(List, MessageEffectModule.ChatWindowEnlarge) then `<font size='{FIntExpChatMessageEffectChatWindowEnlargeTextSizeModule}'>{p1}</font>` else p1
end