-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

local Achievements = script:FindFirstAncestor("Achievements")
local Parent = Achievements.Parent
local SignalModule = require(Parent.Signal)
local AchievementModule = require(Achievements.Achievement.Achievement)
local LoggerModule = require(Achievements.Logger)
local HttpRequestModule = require(Parent.HttpRequest)
local GetUserRecentExperiencesModule = require(Achievements.Requests.GetUserRecentExperiences)
local DashModule = require(Parent.Dash)
local TimeRefresherModule = require(Achievements.AchievementDataRefresher.TimeRefresher)
local FriendCountRefresherModule = require(Achievements.AchievementDataRefresher.FriendCountRefresher)
local FFlagLuaAppDefaultHttpRetry = require(Parent.SharedFlags).FFlagLuaAppDefaultHttpRetry
local FFlagInExpAchievementsIsolateStartUpErrorsModule = require(Achievements.Flags.FFlagInExpAchievementsIsolateStartUpErrors)
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
	end,
	maxRetryCount = if FFlagLuaAppDefaultHttpRetry then game:DefineFastInt("InExpAchievementManagerHttpRetryCount", 4) else nil
})
local PlatformFriendsService = nil
pcall(function()
	-- upvalues: PlatformFriendsService (ref)
	PlatformFriendsService = game:GetService("PlatformFriendsService")
end)
local PlatformCloudStorageService = nil
pcall(function()
	-- upvalues: PlatformCloudStorageService (ref)
	PlatformCloudStorageService = game:GetService("PlatformCloudStorageService")
end)
local AchievementService = nil
pcall(function()
	-- upvalues: AchievementService (ref)
	AchievementService = game:GetService("AchievementService")
end)
local Players = game:GetService("Players")
local PlatformService = nil
pcall(function()
	-- upvalues: PlatformService (ref)
	PlatformService = game:GetService("PlatformService")
end)
local Module = {
	startUp = function(p1)
		-- upvalues: SignalModule (copy), TimeRefresherModule (copy), FriendCountRefresherModule (copy), AchievementModule (copy), FFlagInExpAchievementsIsolateStartUpErrorsModule (copy), LoggerModule (copy)
		local ReadableSignal, ReadableSignal2 = SignalModule.createReadableSignal(0)
		local ReadableSignal1, ReadableSignal2_1 = SignalModule.createReadableSignal(0)
		local ReadableSignal3, ReadableSignal2_2 = SignalModule.createReadableSignal(0)
		local ReadableSignal4, ReadableSignal2_3 = SignalModule.createReadableSignal(0)
		TimeRefresherModule:init(ReadableSignal2, 3600)
		FriendCountRefresherModule:init(ReadableSignal2_3, p1.playersService)
		p1.achievementMarathon = AchievementModule.newWithRefresher(AchievementModule.NAMES.ACHIEVEMENT_MARATHON, ReadableSignal, TimeRefresherModule, p1.achievementService)
		p1.achievementFoursCompany = AchievementModule.newWithRefresher(AchievementModule.NAMES.ACHIEVEMENT_FOURS_COMPANY, ReadableSignal4, FriendCountRefresherModule, p1.achievementService)
		p1.achievementScout = AchievementModule.new(AchievementModule.NAMES.ACHIEVEMENT_SCOUT, ReadableSignal1, p1.achievementService)
		p1.achievementExplorer = AchievementModule.new(AchievementModule.NAMES.ACHIEVEMENT_EXPLORER, ReadableSignal1, p1.achievementService)
		p1.achievementTrailblazer = AchievementModule.new(AchievementModule.NAMES.ACHIEVEMENT_TRAILBLAZER, ReadableSignal1, p1.achievementService)
		p1.achievementStrengthInNumbers = AchievementModule.new(AchievementModule.NAMES.ACHIEVEMENT_STRENGTH_IN_NUMBERS, ReadableSignal3, p1.achievementService)
		
		if FFlagInExpAchievementsIsolateStartUpErrorsModule then
			local Success, Result = pcall(p1._checkStrengthInNumbers, p1, ReadableSignal2_2)
			
			if not Success then
				LoggerModule:warning("Failed to check Strength In Numbers achievement: " .. tostring(Result))
			end
			local Success1, Result1 = pcall(p1._checkJoinExperienceAchievements, p1, ReadableSignal2_1)
			
			if not Success1 then
				LoggerModule:warning("Failed to check join experience achievements: " .. tostring(Result1))
			end
		else
			p1:_checkStrengthInNumbers(ReadableSignal2_2)
			p1:_checkJoinExperienceAchievements(ReadableSignal2_1)
		end
	end,
	_checkJoinExperienceAchievements = function(p1, Callback: (any) -> ())
		-- upvalues: DashModule (copy), GetUserRecentExperiencesModule (copy), LoggerModule (copy)
		if p1.achievementScout.hasAchieved == false or p1.achievementExplorer.hasAchieved == false or p1.achievementTrailblazer.hasAchieved == false then
			if p1.platformCloudStorageService and p1.platformCloudStorageService:IsUserDataAvailable() then
				local Data = p1.platformCloudStorageService:GetUserDataAsync("ExperiencesPlayed").data or {}
				
				if #Data < 15 and not DashModule.includes(Data, game.GameId) then
					table.insert(Data, game.GameId)
					p1.platformCloudStorageService:SetUserDataAsync("ExperiencesPlayed", { data = Data })
				end
				Callback(#Data)
			else
				GetUserRecentExperiencesModule(p1.requestImpl):andThen(function(Result)
					-- upvalues: Callback (copy)
					Callback(Result)
				end):catch(function(Err)
					-- upvalues: LoggerModule (upval)
					LoggerModule:warning(Err)
				end)
			end
		end
	end,
	_checkStrengthInNumbers = function(p1, Callback: (any) -> ())
		if p1.achievementStrengthInNumbers.hasAchieved == false then
			local LocalPlayer = p1.playersService.LocalPlayer
			
			if LocalPlayer and LocalPlayer.FollowUserId ~= 0 and LocalPlayer:IsFriendsWithAsync(LocalPlayer.FollowUserId) and p1.playersService:GetPlayerByUserId(LocalPlayer.FollowUserId) then
				Callback(0)
			end
		end
	end
}

function Module.new(AchievementExplorer, p1, AchievementService1, p2, p3, p4)
	-- upvalues: ConfigResult (copy), PlatformFriendsService (ref), PlatformCloudStorageService (ref), AchievementService (ref), Players (copy), PlatformService (ref), Module (copy)
	return (setmetatable({
		requestImpl = if AchievementExplorer then AchievementExplorer else ConfigResult,
		platformFriendsService = p1 or PlatformFriendsService,
		platformCloudStorageService = AchievementService1 or PlatformCloudStorageService,
		achievementService = if p2 then p2 else AchievementService,
		playersService = if p3 then p3 else Players,
		platformService = if p4 then p4 else PlatformService
	}, { __index = Module }))
end

return Module