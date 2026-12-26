-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AppStorageService = game:GetService("AppStorageService")
local RunService = game:GetService("RunService")
local CoreScriptsRoactCommon = script:FindFirstAncestor("CoreScriptsRoactCommon")
local Parent = CoreScriptsRoactCommon.Parent
local SignalsModule = require(Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local GetIsPrivatePlaytesterStoreFunction = require(Parent.DataHydration.IsPrivatePlaytester).getIsPrivatePlaytesterStore
local UniverseConfigurationModule = require(Parent.DataHydration.UniverseConfiguration)
local GetUniverseConfigurationStoreFunction = UniverseConfigurationModule.getUniverseConfigurationStore
local PrivacyType = UniverseConfigurationModule.PrivacyType
local PlaytestModeAnalyticsModule = require(CoreScriptsRoactCommon.Analytics.PlaytestModeAnalytics)
local BuildModeLaunchModule = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local DebugEnablePlaytestMode = game:DefineFastFlag("DebugEnablePlaytestMode", false)
local FFlagPlaytestModeExcludeBuildModeModule = require(CoreScriptsRoactCommon.Flags.FFlagPlaytestModeExcludeBuildMode)
local FFlagPlaytestModeExcludeStudioModule = require(CoreScriptsRoactCommon.Flags.FFlagPlaytestModeExcludeStudio)
local FFlagPlaytestModeIncludeTeamTestModule = require(CoreScriptsRoactCommon.Flags.FFlagPlaytestModeIncludeTeamTest)
local FFlagPlaytestModeTooltipOncePerWeek = require(Parent.SharedFlags).FFlagPlaytestModeTooltipOncePerWeek
local FFlagPlaytestModeTooltipOnlyPrivateTesters = require(Parent.SharedFlags).FFlagPlaytestModeTooltipOnlyPrivateTesters

return function()
	-- upvalues: CreateSignalFunction (copy), AppStorageService (copy), SignalsModule (copy), GetIsPrivatePlaytesterStoreFunction (copy), GetUniverseConfigurationStoreFunction (copy), PrivacyType (copy), DebugEnablePlaytestMode (copy), FFlagPlaytestModeExcludeBuildModeModule (copy), BuildModeLaunchModule (copy), FFlagPlaytestModeIncludeTeamTestModule (copy), RunService (copy), PlaytestModeAnalyticsModule (copy), FFlagPlaytestModeExcludeStudioModule (copy), FFlagPlaytestModeTooltipOnlyPrivateTesters (copy), FFlagPlaytestModeTooltipOncePerWeek (copy)
	local Signal, Signal2 = CreateSignalFunction(false)
	
	local function getHasTooltipCooldownExpired(): boolean
		-- upvalues: AppStorageService (upval)
		local Success, Result = pcall(function()
			-- upvalues: AppStorageService (upval)
			return AppStorageService:GetItem("PlaytestModeTooltipSeenAt")
		end)
		
		if Success and type(Result) == "string" then
			local Number: number? = tonumber(Result)
			
			return Number == nil or os.time() - Number >= 604800
		else
			return true
		end
	end
	
	local function markTooltipSeen()
		-- upvalues: AppStorageService (upval)
		pcall(function()
			-- upvalues: AppStorageService (upval)
			AppStorageService:SetItem("PlaytestModeTooltipSeenAt", (tostring(os.time())))
			AppStorageService:Flush()
		end)
	end
	
	local Computed = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: GetIsPrivatePlaytesterStoreFunction (upval)
		local DataResult = GetIsPrivatePlaytesterStoreFunction(p1).getAndFetch(game.GameId).data(p1)
		
		return DataResult ~= nil and DataResult.isPlaytester == true
	end)
	local Computed1 = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: GetUniverseConfigurationStoreFunction (upval), PrivacyType (upval)
		local DataResult = GetUniverseConfigurationStoreFunction(p1).getAndFetchSummary(game.GameId).data(p1)
		
		return DataResult ~= nil and DataResult.privacyType == PrivacyType.Private
	end)
	
	return {
		getIsPlaytestMode = SignalsModule.createComputed(function(p1): boolean
			-- upvalues: DebugEnablePlaytestMode (upval), FFlagPlaytestModeExcludeBuildModeModule (upval), BuildModeLaunchModule (upval), FFlagPlaytestModeIncludeTeamTestModule (upval), RunService (upval), PlaytestModeAnalyticsModule (upval), Computed (copy), Signal (copy), Computed1 (copy), FFlagPlaytestModeExcludeStudioModule (upval)
			if DebugEnablePlaytestMode then
				return true
			end
			if FFlagPlaytestModeExcludeBuildModeModule and BuildModeLaunchModule:hasBuildMode() then
				return false
			end
			if FFlagPlaytestModeIncludeTeamTestModule and RunService:IsTeamTest() then
				if RunService:IsStudio() then
					PlaytestModeAnalyticsModule.logPlaytestModeEnabled("studio_team_test")
				else
					PlaytestModeAnalyticsModule.logPlaytestModeEnabled("team_test_server")
				end
				return true
			elseif Computed(p1) then
				PlaytestModeAnalyticsModule.logPlaytestModeEnabled("private_playtester")
				
				return true
			elseif Signal(p1) and Computed1(p1) and (not FFlagPlaytestModeExcludeStudioModule or not RunService:IsStudio()) then
				PlaytestModeAnalyticsModule.logPlaytestModeEnabled("private_game")
				
				return true
			else
				return false
			end
		end),
		getIsPrivatePlaytester = if FFlagPlaytestModeTooltipOnlyPrivateTesters then Computed else nil,
		setHasEditAccess = Signal2,
		getHasTooltipCooldownExpired = if FFlagPlaytestModeTooltipOncePerWeek then getHasTooltipCooldownExpired else nil,
		markTooltipSeen = if FFlagPlaytestModeTooltipOncePerWeek then markTooltipSeen else nil
	}
end