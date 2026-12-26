-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local PlaceInfoRodux = script:FindFirstAncestor("PlaceInfoRodux")
local Parent = PlaceInfoRodux.Parent
local ReceivedMultiplePlaceInfos = require(PlaceInfoRodux.Actions).ReceivedMultiplePlaceInfos
local Immutable = require(Parent.AppCommonLib).Immutable

return function(p1, p2)
	-- upvalues: ReceivedMultiplePlaceInfos (copy), Immutable (copy)
	local p3 = p1 or {}
	
	if p2.type == ReceivedMultiplePlaceInfos.name then
		local T = {}
		
		for _, PlaceInfo in ipairs(p2.placeInfos) do
			T[PlaceInfo.placeId] = PlaceInfo
		end
		p3 = Immutable.JoinDictionaries(p3, T)
	end
	return p3
end