-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local PlaceInfoRodux = script:FindFirstAncestor("PlaceInfoRodux")
local Parent = PlaceInfoRodux.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local ReceivedPlacesInfos = require(PlaceInfoRodux.Actions).ReceivedPlacesInfos
local ConvertUniverseIdToStringFunction = require(Parent.SharedFlags).ConvertUniverseIdToString

return function(p1, p2)
	-- upvalues: ReceivedPlacesInfos (copy), ConvertUniverseIdToStringFunction (copy), Immutable (copy)
	local p3 = p1 or {}
	
	if p2.type == ReceivedPlacesInfos.name then
		for _, PlacesInfo in pairs(p2.placesInfos) do
			p3 = Immutable.Set(p3, ConvertUniverseIdToStringFunction(PlacesInfo.universeId), PlacesInfo)
		end
	end
	return p3
end