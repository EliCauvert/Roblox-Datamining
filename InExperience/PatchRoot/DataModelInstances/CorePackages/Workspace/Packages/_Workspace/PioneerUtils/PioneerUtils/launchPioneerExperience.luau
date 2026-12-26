-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("PioneerUtils").Parent
local Logger = require(Parent.Loggers).Logger
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local GameParams = require(Parent.ExperienceService).GameParams
local PioneerInfoModule = require(script.Parent.PioneerInfo)

local function pendingJoinTargetsPlace(PioneerRootPlaceId): boolean --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ExperienceService (copy)
	local Success, Result = pcall(function()
		-- upvalues: ExperienceService (upval)
		return ExperienceService:GetPendingJoinAttempt()
	end)
	
	if Success and type(Result) == "table" then
		local Number: number? = tonumber(Result.placeId)
		
		return Number ~= nil and Number == PioneerRootPlaceId
	else
		return false
	end
end

return function()
	-- upvalues: PioneerInfoModule (copy), Logger (copy), ExperienceService (copy), GameParams (copy), pendingJoinTargetsPlace (copy)
	local PioneerRootPlaceId = PioneerInfoModule.getPioneerRootPlaceId()
	
	if not PioneerRootPlaceId then
		Logger:warning("launchPioneerExperience: could not resolve a valid Pioneer root place id")
		
		return
	end
	local PendingJoinTargetsPlaceResult: boolean = pendingJoinTargetsPlace(PioneerRootPlaceId)
	if not PendingJoinTargetsPlaceResult then
		ExperienceService:LaunchExperience(GameParams.fromPlaceId(PioneerRootPlaceId), "PioneerLaunch")
	end
end