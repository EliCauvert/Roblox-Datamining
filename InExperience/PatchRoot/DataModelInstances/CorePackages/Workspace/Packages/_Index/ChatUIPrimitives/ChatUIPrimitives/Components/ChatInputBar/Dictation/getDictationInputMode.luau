-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local DictationInputMode = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.DictationCore.Constants).DictationInputMode

return function(p1)
	-- upvalues: DictationInputMode (copy)
	return if p1 then DictationInputMode.Hybrid else nil
end