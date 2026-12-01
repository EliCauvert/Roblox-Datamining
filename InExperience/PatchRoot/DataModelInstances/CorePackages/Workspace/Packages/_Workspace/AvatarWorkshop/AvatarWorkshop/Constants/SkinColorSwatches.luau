local DefaultBodyColorRangesModule = require(script.Parent.DefaultBodyColorRanges)
local Buffer = table.create(#DefaultBodyColorRangesModule)

for i, value in DefaultBodyColorRangesModule do
	Buffer[i] = { id = `swatch-{i}`, rangeId = value[1]:ToHex() }
end
return Buffer