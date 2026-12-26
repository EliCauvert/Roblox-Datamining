-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local DefaultBodyColorRangesModule = require(script.Parent.DefaultBodyColorRanges)
local Buffer = table.create(#DefaultBodyColorRangesModule)

for i, Value in DefaultBodyColorRangesModule do
	Buffer[i] = { id = `swatch-{i}`, rangeId = Value[1]:ToHex() }
end
return Buffer