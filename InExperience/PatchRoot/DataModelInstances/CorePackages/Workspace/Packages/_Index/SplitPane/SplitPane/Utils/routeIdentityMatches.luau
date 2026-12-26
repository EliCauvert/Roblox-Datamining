-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AppPage = require(script:FindFirstAncestor("SplitPane").Parent.RobloxAppEnums).AppPage

local function getProfileType(Params) --[[ Line: 17 | Recovered 2 calls inlined by the compiler ]]
	local ExtraProps = if Params == nil then nil else Params.extraProps
	local ProfileType = if ExtraProps == nil then nil else ExtraProps.profileType
	
	return if ProfileType == nil then "User" else ProfileType
end

return function(p1, ProfilePlatform, p2): boolean
	-- upvalues: AppPage (copy), getProfileType (copy)
	if p1.routeName ~= ProfilePlatform then
		return false
	end
	local Params = p1.params
	
	if tostring(if p2 == nil then nil else p2.detail) ~= tostring(if Params == nil then nil else Params.detail) then
		return false
	end
	if ProfilePlatform == AppPage.ProfilePlatform then
		if getProfileType(p2) ~= getProfileType(Params) then
			return false
		end
	end
	return true
end