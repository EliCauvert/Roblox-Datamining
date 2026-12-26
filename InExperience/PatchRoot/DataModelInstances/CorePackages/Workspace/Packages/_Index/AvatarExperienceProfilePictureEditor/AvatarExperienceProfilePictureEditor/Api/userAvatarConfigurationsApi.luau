-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local HttpModule = require(AvatarExperienceProfilePictureEditor.Parent.Http)
local EnumsModule = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local List = { "ProfileFrame", "ThumbnailCustomizations" }

local function appendSelectionTypeQueryParams(List, List1) --[[ Line: 12 | Recovered 1 call inlined by the compiler ]]
	if typeof(List1) == "string" then
		table.insert(List, `selectionTypes={List1}`)
		
		return
	end
	for _, Value in List1 do
		table.insert(List, `selectionTypes={Value}`)
	end
end

local function buildUserAvatarConfigurationsUrl(p1, p2): string
	-- upvalues: List (copy), HttpModule (copy), appendSelectionTypeQueryParams (copy)
	local p3 = p2 or List
	local SelectionTypesNames = {}
	appendSelectionTypeQueryParams(SelectionTypesNames, p3)
	return `{HttpModule.Url.AVATAR_URL}v4/avatar/users/{p1}?{table.concat(SelectionTypesNames, "&")}`
end

return {
	DEFAULT_SELECTION_TYPES = List,
	buildUserAvatarConfigurationsUrl = buildUserAvatarConfigurationsUrl,
	fetchUserAvatarConfigurations = function(Callback, p1, p2)
		-- upvalues: buildUserAvatarConfigurationsUrl (copy), EnumsModule (copy)
		return Callback(buildUserAvatarConfigurationsUrl(p1, p2), EnumsModule.RequestMethods.GET)
	end
}