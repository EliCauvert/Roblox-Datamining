-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local DataHydrationModule = require(Parent.DataHydration)
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local _ = require(ProfilePlatform.Components.ProfileTemplateSection.Types)

local function toBadgeInfo(BadgeInfo)
	return {
		id = BadgeInfo.id,
		displayName = BadgeInfo.displayName,
		displayDescription = BadgeInfo.displayDescription,
		displayIconImageId = BadgeInfo.displayIconImageId
	}
end

local function fetchBadgeInfo(p1)
	-- upvalues: HttpClientModule (copy), HttpModule (copy), toBadgeInfo (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "badges.get",
		url = `{HttpModule.Url.BADGES_URL}v1/badges/{p1}`,
		decode = toBadgeInfo
	}))
end

local function fetchOwnerBadges(p1)
	-- upvalues: HttpClientModule (copy), HttpModule (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "badges.users.get",
		url = `{HttpModule.Url.BADGES_URL}v1/users/{p1}/badges?sortOrder=Desc&limit=10`,
		decode = function(p2)
			local DisplayInfos = {}
			
			for _, Entry in p2.data do
				DisplayInfos[tostring(Entry.id)] = {
					id = Entry.id,
					displayName = Entry.displayName,
					displayDescription = Entry.displayDescription,
					displayIconImageId = Entry.displayIconImageId
				}
			end
			return DisplayInfos
		end
	}))
end

return {
	robloxComponentType = "ProfileBadgesCarousel",
	getInputData = function(p2)
		local Badges = if typeof(p2) == "table" then p2.badges else nil
		
		if typeof(Badges) ~= "table" or #Badges == 0 then
			return nil
		end
		local Badges1 = {}
		
		for _, Badge in Badges do
			table.insert(Badges1, { badge_id = tostring(Badge) })
		end
		return { badges = Badges1 }
	end,
	loadData = function(p3, p4)
		-- upvalues: DataHydrationModule (copy), fetchOwnerBadges (copy), HttpClientModule (copy), HttpModule (copy), toBadgeInfo (copy)
		local BadgeInfoStore = DataHydrationModule.Badges.getBadgeInfoStore(false)
		local BadgeIds = {}
		
		for _, Badge in p3.badges do
			if not BadgeInfoStore.getBadgeInfo(Badge.badge_id).data(false) then
				table.insert(BadgeIds, Badge.badge_id)
			end
		end
		if #BadgeIds ~= 0 then
			fetchOwnerBadges(p4):catch(function()
				return {}
			end):andThen(function(Result)
				-- upvalues: BadgeIds (copy), HttpClientModule (upval), HttpModule (upval), toBadgeInfo (upval), BadgeInfoStore (copy)
				local T = {}
				
				for _, BadgeId in BadgeIds do
					if Result[BadgeId] then
						T[BadgeId] = Result[BadgeId]
					else
						HttpClientModule.asPromise(HttpClientModule.fetch({
							method = "GET",
							analyticsKey = "badges.get",
							url = `{HttpModule.Url.BADGES_URL}v1/badges/{BadgeId}`,
							decode = toBadgeInfo
						})):andThen(function(Result)
							-- upvalues: BadgeInfoStore (upval), BadgeId (copy)
							BadgeInfoStore.updateBadges({ [BadgeId] = Result })
						end):catch(function() end)
					end
				end
				if next(T) then
					BadgeInfoStore.updateBadges(T)
				end
			end)
		end
	end
}