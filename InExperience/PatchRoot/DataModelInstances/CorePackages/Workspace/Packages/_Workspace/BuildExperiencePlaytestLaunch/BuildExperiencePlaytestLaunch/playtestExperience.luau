-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.4ms ]]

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

local function isAlreadyInPlace(PlaceId, CurrentPlaceId): boolean --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
	return CurrentPlaceId ~= 0 and CurrentPlaceId == PlaceId
end

local function listenForTeleportFailure(p1)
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
	-- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (copy), Debug (copy), TeamCreateUtilsModule (copy), FFlagLuaAppPrivatePlaytestEarlyTesting (copy), Players (copy), TeleportService (copy), BuildModeLaunchModule (copy), FFlagBuildModeLaunchKeepsWrittenPayloadModule (copy), TeleportToPlaceModule (copy), FFlagBuildExperienceLibrary (copy), PlaytestRejoinModule (copy), LeaveExperienceModule (copy), LaunchExperienceModule (copy), isAlreadyInPlace (copy)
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
	local Callback: boolean = isAlreadyInPlace(PlaceId, CurrentPlaceId)
	
	if Callback and not IsViewer and not (IsEarlyTesting and FFlagLuaAppPrivatePlaytestEarlyTesting) then
		Callback = nil
		
		if p1 and p1.onTeleportFailed then
			local OnTeleportFailedFunction = p1.onTeleportFailed
			
			local function v26()
				-- upvalues: Callback (ref), OnTeleportFailedFunction (copy)
				if Callback then
					Callback()
					Callback = nil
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
			
			Callback = function()
				-- upvalues: TeleportInitFailedConnection (copy)
				TeleportInitFailedConnection:Disconnect()
			end
		end
		BuildModeLaunchModule:set(nil, if FFlagBuildModeLaunchKeepsWrittenPayloadModule then PlaceId else nil)
		TeleportToPlaceModule(PlaceId)
		
		return "teleport_pending"
	else
		if IsViewer and FFlagBuildExperienceLibrary then
			PlaytestRejoinModule.request(PlaceId, Source, IsTeamTest, IsEarlyTesting, if FFlagLuaAppPlayButtonShowedMaturityRating then ShowedMaturityRating else nil)
			LeaveExperienceModule()
		elseif IsViewer then
			LeaveExperienceModule(function()
				-- upvalues: LaunchExperienceModule (upval), PlaceId (copy), Source (copy), IsTeamTest (copy), IsEarlyTesting (copy), FFlagLuaAppPlayButtonShowedMaturityRating (upval), ShowedMaturityRating (copy)
				LaunchExperienceModule(PlaceId, Source, IsTeamTest, nil, IsEarlyTesting, if FFlagLuaAppPlayButtonShowedMaturityRating then ShowedMaturityRating else nil)
			end)
		else
			LaunchExperienceModule(PlaceId, Source, IsTeamTest, nil, IsEarlyTesting, if FFlagLuaAppPlayButtonShowedMaturityRating then ShowedMaturityRating else nil)
		end
		return "experience_launch"
	end
end