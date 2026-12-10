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

local function _(p1)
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
			local t = {}
			
			for _, entry in p2.data do
				t[tostring(entry.id)] = {
					id = entry.id,
					displayName = entry.displayName,
					displayDescription = entry.displayDescription,
					displayIconImageId = entry.displayIconImageId
				}
			end
			return t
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
		
		for _, badge in Badges do
			table.insert(Badges1, { badge_id = tostring(badge) })
		end
		return { badges = Badges1 }
	end,
	loadData = function(p3, p4)
		-- upvalues: DataHydrationModule (copy), fetchOwnerBadges (copy), HttpClientModule (copy), HttpModule (copy), toBadgeInfo (copy)
		local BadgeInfoStore = DataHydrationModule.Badges.getBadgeInfoStore(false)
		local BadgeIds = {}
		
		for _, badge in p3.badges do
			if not BadgeInfoStore.getBadgeInfo(badge.badge_id).data(false) then
				table.insert(BadgeIds, badge.badge_id)
			end
		end
		if #BadgeIds ~= 0 then
			fetchOwnerBadges(p4):catch(function()
				return {}
			end):andThen(function(Result)
				-- upvalues: BadgeIds (copy), HttpClientModule (upval), HttpModule (upval), toBadgeInfo (upval), BadgeInfoStore (copy)
				local t = {}
				
				for _, badgeId in BadgeIds do
					if Result[badgeId] then
						t[badgeId] = Result[badgeId]
					else
						HttpClientModule.asPromise(HttpClientModule.fetch({
							method = "GET",
							analyticsKey = "badges.get",
							url = `{HttpModule.Url.BADGES_URL}v1/badges/{badgeId}`,
							decode = toBadgeInfo
						})):andThen(function(Result)
							-- upvalues: BadgeInfoStore (upval), badgeId (copy)
							BadgeInfoStore.updateBadges({ [badgeId] = Result })
						end):catch(function() end)
					end
				end
				if next(t) then
					BadgeInfoStore.updateBadges(t)
				end
			end)
			
			return
		end
	end
}