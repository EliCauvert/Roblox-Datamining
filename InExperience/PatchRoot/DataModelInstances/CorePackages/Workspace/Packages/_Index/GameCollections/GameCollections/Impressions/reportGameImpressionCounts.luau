-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("GameCollections").Parent
local IsVRAppBuildFunction = require(Parent.AppCommonLib).IsVRAppBuild
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagAppIaHomeCampaignSubTab = require(Parent.SharedFlags).FFlagAppIaHomeCampaignSubTab
local Str = "Other"
pcall(function()
	-- upvalues: UserInputService (copy), Str (ref)
	local Platform = UserInputService:GetPlatform()
	
	if Platform == Enum.Platform.Android then
		Str = "Android"
		
		return
	end
	if Platform == Enum.Platform.IOS then
		Str = "iOS"
		
		return
	end
	if Platform == Enum.Platform.Windows then
		Str = "Win"
		
		return
	end
	if Platform == Enum.Platform.UWP then
		Str = "UWP"
		
		return
	end
	if Platform == Enum.Platform.OSX then
		Str = "Mac"
		
		return
	end
	if Platform == Enum.Platform.XBox360 or Platform == Enum.Platform.XBoxOne then
		Str = "XBox"
		
		return
	end
	if Platform == Enum.Platform.PS4 or game:GetEngineFeature("PlatformEnumPS5") and Platform == Enum.Platform.PS5 then
		Str = "PS"
	end
end)

return function(p1, Games, p2, p3)
	-- upvalues: AppPage (copy), FFlagAppIaHomeCampaignSubTab (copy), Str (ref), IsVRAppBuildFunction (copy)
	if not p1 or not p1.Diag then return end
	if not Games then return end
	local GamesList = "Other"
	
	if Games == AppPage.Home or Games == AppPage.Games then
		if p3 == 1 then
			GamesList = "GamesList"
		elseif Games == AppPage.Home then
			GamesList = "Home"
		else
			assert(Games == AppPage.Games, `{Games} should always be Games here`)
			GamesList = "Games"
		end
	elseif Games == "recommended" then
		GamesList = "GameDetail"
	elseif Games == AppPage.SearchPage then
		GamesList = "SearchPage"
	elseif FFlagAppIaHomeCampaignSubTab and Games == AppPage.Campaign then
		GamesList = if p3 == 1 then "GamesList" else "Campaign"
	end
	local Vr = if IsVRAppBuildFunction() then "VR" else Str
	p1.Diag:reportCounterSimple(Vr .. "-GameImps-" .. GamesList, p2)
end