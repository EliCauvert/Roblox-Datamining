-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Audience = require(script:FindFirstAncestor("DataHydration").UniverseActivation.UniverseActivationStoreTypes).Audience
local PrivacyType = require(script.Parent.UniverseConfigurationStoreTypes).PrivacyType
local List = {
	{
		audience = Audience.Public,
		privacyType = PrivacyType.Public
	},
	{
		audience = Audience.Friends,
		privacyType = PrivacyType.FriendsOnly
	}
}

return function(List1)
	-- upvalues: List (copy), PrivacyType (copy)
	for _, Value in List do
		if table.find(List1, Value.audience) then
			return Value.privacyType
		end
	end
	return PrivacyType.Private
end