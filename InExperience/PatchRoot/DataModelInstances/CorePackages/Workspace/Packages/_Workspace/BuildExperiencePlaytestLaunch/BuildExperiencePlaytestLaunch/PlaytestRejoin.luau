-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("BuildExperiencePlaytestLaunch").Parent
local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local MessageBusService = game:GetService("MessageBusService")
local Logger = require(Parent.Loggers).Logger
local LaunchExperienceModule = require(script.Parent.launchExperience)
local FFlagLuaAppPlayButtonShowedMaturityRating = require(Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local BuildExperiencePlaytestRejoinDelayMs = game:DefineFastInt("BuildExperiencePlaytestRejoinDelayMs", 250)
local BuildExperiencePlaytestRejoinExpiryMs = game:DefineFastInt("BuildExperiencePlaytestRejoinExpiryMs", 60000)
local GameMessageId = MessageBusService:GetMessageId("Game", "onGameLeave")

local function now() --[[ Line: 31 | Recovered 2 calls inlined by the compiler ]]
	return DateTime.now().UnixTimestampMillis
end

local function takeIntent()
	-- upvalues: MemStorageService (copy), HttpService (copy), BuildExperiencePlaytestRejoinExpiryMs (copy), Logger (copy), now (copy)
	local BuildExperiencePlaytestRejoinItem = MemStorageService:GetItem("BuildExperiencePlaytestRejoin")
	
	if BuildExperiencePlaytestRejoinItem == nil or BuildExperiencePlaytestRejoinItem == "" then
		return nil
	end
	MemStorageService:SetItem("BuildExperiencePlaytestRejoin", "")
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, BuildExperiencePlaytestRejoinItem)
	
	if not Success or type(Result) ~= "table" or type(Result.placeId) ~= "number" or type(Result.source) ~= "string" or type(Result.createdAt) ~= "number" then
		return nil
	end
	local NowResultDelta = now() - Result.createdAt
	
	if NowResultDelta < 0 or BuildExperiencePlaytestRejoinExpiryMs < NowResultDelta then
		Logger:warning("PlaytestRejoin: dropped a Playtest request that expired after {} ms", NowResultDelta)
		
		return nil
	else
		return Result
	end
end

local Module = {
	request = function(PlaceId, Source, IsTeamTest, IsEarlyTesting, p1)
		-- upvalues: FFlagLuaAppPlayButtonShowedMaturityRating (copy), MemStorageService (copy), HttpService (copy), now (copy)
		MemStorageService:SetItem("BuildExperiencePlaytestRejoin", HttpService:JSONEncode({
			placeId = PlaceId,
			source = Source,
			isTeamTest = IsTeamTest,
			isEarlyTesting = IsEarlyTesting,
			showedMaturityRating = if FFlagLuaAppPlayButtonShowedMaturityRating then p1 else nil,
			createdAt = now()
		}))
	end,
	resume = function(p1): boolean
		-- upvalues: takeIntent (copy), BuildExperiencePlaytestRejoinDelayMs (copy), LaunchExperienceModule (copy), FFlagLuaAppPlayButtonShowedMaturityRating (copy)
		local TakeIntentResult = takeIntent()
		
		if TakeIntentResult == nil then
			return false
		end
		local p2 = p1 or BuildExperiencePlaytestRejoinDelayMs
		
		if p2 > 0 then
			task.delay(p2 / 1000, function()
				-- upvalues: LaunchExperienceModule (upval), TakeIntentResult (copy), FFlagLuaAppPlayButtonShowedMaturityRating (upval)
				LaunchExperienceModule(TakeIntentResult.placeId, TakeIntentResult.source, TakeIntentResult.isTeamTest, nil, TakeIntentResult.isEarlyTesting, if FFlagLuaAppPlayButtonShowedMaturityRating then TakeIntentResult.showedMaturityRating else nil)
			end)
		else
			LaunchExperienceModule(TakeIntentResult.placeId, TakeIntentResult.source, TakeIntentResult.isTeamTest, nil, TakeIntentResult.isEarlyTesting, if FFlagLuaAppPlayButtonShowedMaturityRating then TakeIntentResult.showedMaturityRating else nil)
		end
		return true
	end
}

function Module.listen()
	-- upvalues: Module (copy), MessageBusService (copy), GameMessageId (copy)
	Module.resume()
	local SubscribeResult = MessageBusService:Subscribe(GameMessageId, function()
		-- upvalues: Module (upval)
		Module.resume()
	end, false, false)
	
	return function()
		-- upvalues: SubscribeResult (copy)
		SubscribeResult:Disconnect()
	end
end

return Module