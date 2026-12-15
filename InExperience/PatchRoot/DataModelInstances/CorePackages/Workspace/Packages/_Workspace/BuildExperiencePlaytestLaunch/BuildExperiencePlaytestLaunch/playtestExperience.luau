local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local Parent = BuildExperiencePlaytestLaunch.Parent
local SharedFlagsModule = require(Parent.SharedFlags)
local TeamCreateUtilsModule = require(script.Parent.teamCreateUtils)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local BuildModeLaunchModule = require(script.Parent.BuildModeLaunch)
local PlaytestRejoinModule = require(script.Parent.PlaytestRejoin)
local LaunchExperienceModule = require(script.Parent.launchExperience)
local LeaveExperienceModule = require(script.Parent.leaveExperience)
local TeleportToPlaceModule = require(script.Parent.teleportToPlace)
local Debug = CreatorAgentChatModule.debug
local FFlagBuildExperienceLibrary = SharedFlagsModule.FFlagBuildExperienceLibrary
local FFlagLuaAppPrivatePlaytestEarlyTesting = SharedFlagsModule.FFlagLuaAppPrivatePlaytestEarlyTesting
local FFlagLuaAppPlayButtonShowedMaturityRating = SharedFlagsModule.FFlagLuaAppPlayButtonShowedMaturityRating
local FFlagBuildModeLaunchKeepsWrittenPayloadModule = require(BuildExperiencePlaytestLaunch.Flags.FFlagBuildModeLaunchKeepsWrittenPayload)

local function _(p1, p2): boolean
	return p2 ~= 0 and p2 == p1
end

local _ = function(p1)
	-- upvalues: Players (copy), TeleportService (copy)
	local LocalPlayer = Players.LocalPlayer
	local TeleportInitFailedConnection = TeleportService.TeleportInitFailed:Connect(function(Player)
		-- upvalues: LocalPlayer (copy), p1 (copy)
		if Player == LocalPlayer then
			p1()
		end
	end)
	
	return function()
		-- upvalues: TeleportInitFailedConnection (copy)
		TeleportInitFailedConnection:Disconnect()
	end
end

return function(PlaceId, Source, p1): string
	-- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (copy), Debug (copy), TeamCreateUtilsModule (copy), FFlagLuaAppPrivatePlaytestEarlyTesting (copy), Players (copy), TeleportService (copy), BuildModeLaunchModule (copy), FFlagBuildModeLaunchKeepsWrittenPayloadModule (copy), TeleportToPlaceModule (copy), FFlagBuildExperienceLibrary (copy), PlaytestRejoinModule (copy), LeaveExperienceModule (copy), LaunchExperienceModule (copy)
	local CurrentPlaceId = if p1 and p1.currentPlaceId ~= nil then p1.currentPlaceId else game.PlaceId
	local IsTeamTest = if p1 then p1.isTeamTest else nil
	local IsEarlyTesting = if p1 then p1.isEarlyTesting else nil
	local ShowedMaturityRating = if FFlagLuaAppPlayButtonShowedMaturityRating and p1 then p1.showedMaturityRating else nil
	Debug.log("info", "playtestExperience", {
		isTeamTest = IsTeamTest,
		isEarlyTesting = IsEarlyTesting,
		showedMaturityRating = if FFlagLuaAppPlayButtonShowedMaturityRating then ShowedMaturityRating else nil,
		placeId = PlaceId,
		currentPlaceId = CurrentPlaceId,
		source = Source
	})
	local IsViewer = TeamCreateUtilsModule.isViewer()
	local Callback3: boolean = CurrentPlaceId ~= 0 and CurrentPlaceId == PlaceId
	
	if Callback3 and not IsViewer and not (IsEarlyTesting and FFlagLuaAppPrivatePlaytestEarlyTesting) then
		Callback3 = nil
		
		if p1 and p1.onTeleportFailed then
			local OnTeleportFailedFunction = p1.onTeleportFailed
			
			local function v26()
				-- upvalues: Callback3 (ref), OnTeleportFailedFunction (copy)
				if Callback3 then
					Callback3()
					Callback3 = nil
				end
				OnTeleportFailedFunction()
			end
			
			local LocalPlayer = Players.LocalPlayer
			local TeleportInitFailedConnection = TeleportService.TeleportInitFailed:Connect(function(Player)
				-- upvalues: LocalPlayer (copy), v26 (copy)
				if Player == LocalPlayer then
					v26()
				end
			end)
			
			Callback3 = function()
				-- upvalues: TeleportInitFailedConnection (copy)
				TeleportInitFailedConnection:Disconnect()
			end
		end
		BuildModeLaunchModule:set(nil, if FFlagBuildModeLaunchKeepsWrittenPayloadModule then PlaceId else nil)
		TeleportToPlaceModule(PlaceId)
		
		return "teleport_pending"
	else
		repeat
			if IsViewer then
				Callback3 = FFlagBuildExperienceLibrary
				
				if Callback3 then
					Callback3 = PlaytestRejoinModule
					Callback3 = Callback3.request
					Callback3(PlaceId, Source, IsTeamTest, IsEarlyTesting, if FFlagLuaAppPlayButtonShowedMaturityRating then ShowedMaturityRating else nil)
					Callback3 = LeaveExperienceModule
					Callback3()
					break
				end
			end
			if IsViewer then
				Callback3 = LeaveExperienceModule
				Callback3(function()
					-- upvalues: LaunchExperienceModule (upval), PlaceId (copy), Source (copy), IsTeamTest (copy), IsEarlyTesting (copy), FFlagLuaAppPlayButtonShowedMaturityRating (upval), ShowedMaturityRating (copy)
					LaunchExperienceModule(PlaceId, Source, IsTeamTest, nil, IsEarlyTesting, if FFlagLuaAppPlayButtonShowedMaturityRating then ShowedMaturityRating else nil)
				end)
				break
			end
			Callback3 = LaunchExperienceModule
			Callback3(PlaceId, Source, IsTeamTest, nil, IsEarlyTesting, if FFlagLuaAppPlayButtonShowedMaturityRating then ShowedMaturityRating else nil)
		until true
		Callback3 = "experience_launch"
		
		return Callback3
	end
end