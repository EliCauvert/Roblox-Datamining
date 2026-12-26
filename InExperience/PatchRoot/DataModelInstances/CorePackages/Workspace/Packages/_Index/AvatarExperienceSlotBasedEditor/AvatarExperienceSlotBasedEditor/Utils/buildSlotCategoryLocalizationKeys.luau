-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.Types)
local _ = require(script.Parent.Parent.Enums.Categories)

return function(List)
	local NameTranslationKeys = {}
	
	for _, Value in List do
		if not Value.hide then
			NameTranslationKeys[Value.nameTranslationKey] = Value.nameTranslationKey
		end
	end
	return NameTranslationKeys
end