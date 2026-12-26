-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local UserModule = require(UserLib.Models.User)
local WebPresenceMapModule = require(UserLib.Enum.WebPresenceMap)
local ConvertUniverseIdToStringFunction = require(Parent.SharedFlags).ConvertUniverseIdToString
game:DefineFastFlag("LuaAppFixActiveGameLoadingCheck", false)

return function(List, p1)
	-- upvalues: ConvertUniverseIdToStringFunction (copy), WebPresenceMapModule (copy), UserModule (copy)
	local PlaceIds = {}
	
	if game:GetFastFlag("LuaAppFixActiveGameLoadingCheck") and not p1:getState().UniversePlaceInfos then
		return PlaceIds
	end
	for _, Value in pairs(List) do
		local ConvertUniverseIdToStringResult = ConvertUniverseIdToStringFunction(Value.universeId)
		
		if WebPresenceMapModule[Value.userPresenceType] == UserModule.PresenceType.IN_GAME and not p1:getState().UniversePlaceInfos[ConvertUniverseIdToStringResult] then
			table.insert(PlaceIds, Value.placeId)
		end
	end
	return PlaceIds
end