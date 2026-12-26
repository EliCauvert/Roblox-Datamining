-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local _ = require(script.Parent.LibraryTypes)

return function(p1)
	return if p1.kind == "Sound" and p1.soundId ~= nil and p1.soundId ~= "" then p1.soundId else nil
end