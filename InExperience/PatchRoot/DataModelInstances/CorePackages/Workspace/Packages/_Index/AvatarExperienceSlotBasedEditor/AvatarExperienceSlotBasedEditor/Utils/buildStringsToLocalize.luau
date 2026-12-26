-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local _ = require(script.Parent.Parent.Types)

return function(List)
	local NameTranslationKeys = {}
	
	for _, Value in List do
		NameTranslationKeys[Value.nameTranslationKey] = Value.nameTranslationKey
	end
	return NameTranslationKeys
end