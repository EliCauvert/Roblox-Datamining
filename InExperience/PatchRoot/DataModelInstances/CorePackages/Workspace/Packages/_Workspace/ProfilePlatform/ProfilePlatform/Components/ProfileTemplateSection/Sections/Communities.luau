local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local HttpService = game:GetService("HttpService")
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local LocalizationModule = require(Parent.Localization)
local ReactModule = require(Parent.React)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local _ = require(ProfilePlatform.Components.ProfileTemplateSection.Types)
local UseProfileWrapperContextModule = require(ProfilePlatform.Contexts.useProfileWrapperContext)

local function fetchOwnerGroups(p1)
	-- upvalues: HttpClientModule (copy), HttpModule (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "groups.users.roles.get",
		url = `{HttpModule.Url.GROUPS_URL}v1/users/{p1}/groups/roles?includeLocked=true`,
		decode = function(p2)
			local t = {}
			
			for _, entry in p2.data do
				t[tostring(entry.group.id)] = entry
			end
			return t
		end
	}))
end

local config = {
	one = "Feature.Profile.Label.CommunityMemberCountSingular",
	other = "Feature.Profile.Label.CommunityMemberCountPlural"
}
local config1 = {
	one = "Feature.Profile.Label.CommunityFollowerCountSingular",
	other = "Feature.Profile.Label.CommunityFollowerCountPlural"
}

local function getMemberCountText(Group, p2)
	-- upvalues: config (copy), config1 (copy), LocalizationModule (copy)
	local MemberCount = Group.memberCount or 0
	local Config = if Group.hasSocialModules then config else config1
	
	return LocalizationModule.localizeStrings(p2, {
		text = {
			if MemberCount == 1 then Config.one else Config.other,
			count = LocalizationModule.abbreviateCount(MemberCount, p2:GetLocale())
		}
	}).text
end

local function loadInputData(Input, ProfileId, Is_own_profile, UseContextResult)
	-- upvalues: fetchOwnerGroups (copy), getMemberCountText (copy)
	return fetchOwnerGroups(ProfileId):andThen(function(Result)
		-- upvalues: Input (copy), getMemberCountText (upval), UseContextResult (copy), ProfileId (copy), Is_own_profile (copy)
		local Communities = {}
		
		for _, community in Input.communities do
			local Entry = Result[community.group_id]
			
			if Entry then
				local Group = Entry.group
				table.insert(Communities, {
					group_id = community.group_id,
					name = Group.name,
					member_count_text = getMemberCountText(Group, UseContextResult),
					role = if Entry.role then Entry.role.name else nil,
					is_owner = if Group.owner then tostring(Group.owner.userId) == ProfileId else false,
					has_verified_badge = Group.hasVerifiedBadge == true
				})
			end
		end
		return if #Communities == 0 then nil else {
			communities = Communities,
			is_own_profile = Is_own_profile
		}
	end):catch(function()
		return nil
	end)
end

return {
	robloxComponentType = "ProfileCommunitiesCarousel",
	getInputData = function(p3)
		local CommunityIds = if typeof(p3) == "table" then p3.communityIds else nil
		
		if typeof(CommunityIds) ~= "table" or #CommunityIds == 0 then
			return nil
		end
		local Communities = {}
		
		for _, communityId in CommunityIds do
			table.insert(Communities, { group_id = tostring(communityId) })
		end
		return { communities = Communities }
	end,
	useInputData = function(Input)
		-- upvalues: UseProfileWrapperContextModule (copy), UseLocalUserIdFunction (copy), ReactModule (copy), LocalizationModule (copy), HttpService (copy), loadInputData (copy)
		local ProfileId = UseProfileWrapperContextModule().profileId
		local IsTextMatch = tostring(ProfileId) == tostring((UseLocalUserIdFunction()))
		local UseContextResult = ReactModule.useContext(LocalizationModule.LocalizationRoactContext)
		local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
		local Json = if Input then HttpService:JSONEncode(Input) else nil
		ReactModule.useEffect(function()
			-- upvalues: Input (copy), loadInputData (upval), ProfileId (copy), IsTextMatch (copy), UseContextResult (copy), UseStateResult2 (copy), Json (copy)
			if Input then
				local v1 = loadInputData(Input, ProfileId, IsTextMatch, UseContextResult):andThen(function(Result)
					-- upvalues: UseStateResult2 (upval), Json (upval)
					UseStateResult2({ inputJson = Json, inputData = Result })
				end)
				
				return function()
					-- upvalues: v1 (copy)
					v1:cancel()
				end
			else
				return nil
			end
		end, {
			Input,
			Json,
			ProfileId,
			IsTextMatch,
			UseContextResult
		})
		
		return if UseStateResult and UseStateResult.inputJson == Json then UseStateResult.inputData else nil
	end
}