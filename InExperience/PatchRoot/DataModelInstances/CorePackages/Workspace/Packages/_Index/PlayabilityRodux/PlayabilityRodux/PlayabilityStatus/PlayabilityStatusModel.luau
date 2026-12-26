-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("PlayabilityRodux").Parent
local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local FFlagLuaAppPlayableUxTreatment = require(Parent.SharedFlags).FFlagLuaAppPlayableUxTreatment
local FFlagLuaAppPlayButtonPrivatePT = require(Parent.SharedFlags).FFlagLuaAppPlayButtonPrivatePT
local ResultModule = require(Parent.Result)
local Module = {
	new = function()
		return {}
	end
}

function Module.mock()
	-- upvalues: Module (copy), PlayabilityStatusEnum (copy)
	local NewModule = Module.new()
	NewModule.universeId = "149757"
	NewModule.isPlayable = true
	NewModule.playabilityStatus = PlayabilityStatusEnum.Playable
	
	return NewModule
end

function Module.fromJsonData(p1)
	-- upvalues: ResultModule (copy), Module (copy), FFlagLuaAppPlayButtonPrivatePT (copy), FFlagLuaAppPlayableUxTreatment (copy)
	if type(p1.universeId) ~= "number" and type(p1.universeId) ~= "string" then
		return ResultModule.error("PlayabilityStatus.fromJsonData expects universeId to be a number or a string")
	end
	if type(p1.isPlayable) ~= "boolean" then
		return ResultModule.error("PlayabilityStatus.fromJsonData expects isPlayable to be a boolean")
	end
	if type(p1.playabilityStatus) ~= "string" then
		return ResultModule.error("PlayabilityStatus.fromJsonData expects playabilityStatus to be a string")
	end
	local NewModule = Module.new()
	NewModule.universeId = tostring(p1.universeId)
	NewModule.isPlayable = p1.isPlayable
	NewModule.playabilityStatus = p1.playabilityStatus
	NewModule.unplayableDisplayText = p1.unplayableDisplayText
	
	if type(p1.demoModeAvailable) == "boolean" then
		NewModule.demoModeAvailable = p1.demoModeAvailable
	end
	if FFlagLuaAppPlayButtonPrivatePT then
		local PrivatePlaytestInfo = p1.privatePlaytestInfo
		
		if type(PrivatePlaytestInfo) == "table" and type(PrivatePlaytestInfo.isPlayable) == "boolean" then
			NewModule.privatePlaytestInfo = {
				isPlayable = PrivatePlaytestInfo.isPlayable,
				playabilityStatus = PrivatePlaytestInfo.playabilityStatus
			}
		end
	end
	if FFlagLuaAppPlayableUxTreatment then
		local PlayableUxTreatment = p1.playableUxTreatment
		
		if PlayableUxTreatment and type(PlayableUxTreatment) == "table" and type(PlayableUxTreatment.treatment) == "string" then
			NewModule.playableUxTreatment = {
				treatment = PlayableUxTreatment.treatment,
				data = PlayableUxTreatment.data
			}
		end
	end
	return ResultModule.success(NewModule)
end

return Module