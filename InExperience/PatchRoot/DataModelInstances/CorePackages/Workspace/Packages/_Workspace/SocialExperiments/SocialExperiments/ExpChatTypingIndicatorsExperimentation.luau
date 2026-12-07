local RunService = game:GetService("RunService")
local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local FFlagExpChatTypingIndicators = require(Parent.SharedFlags).FFlagExpChatTypingIndicators
local ExpChatTypingIndicatorsLayer = game:DefineFastString("ExpChatTypingIndicatorsLayer", "ExperienceChat.TypingIndicators")
game:DefineFastFlag("DebugExpChatTypingIndicatorsForceShown", false)
local Flag = false
local v1 = nil

local function _()
	-- upvalues: IXPServiceWrapper (copy), ExpChatTypingIndicatorsLayer (copy)
	local Success, Result = pcall(function()
		-- upvalues: IXPServiceWrapper (upval), ExpChatTypingIndicatorsLayer (upval)
		return IXPServiceWrapper:GetLayerData(ExpChatTypingIndicatorsLayer)
	end)
	
	return if Success and type(Result) == "table" then Result.typingIndicatorsEnabled else nil
end

return {
	isTypingFlagEnabled = function()
		-- upvalues: FFlagExpChatTypingIndicators (copy)
		return FFlagExpChatTypingIndicators
	end,
	isTypingEnabled = function(p1)
		-- upvalues: FFlagExpChatTypingIndicators (copy)
		return FFlagExpChatTypingIndicators and p1
	end,
	isTypingShown = function(): boolean
		-- upvalues: FFlagExpChatTypingIndicators (copy), RunService (copy), v1 (ref), Flag (ref), IXPServiceWrapper (copy), ExpChatTypingIndicatorsLayer (copy)
		if not FFlagExpChatTypingIndicators then
			return false
		elseif game:GetFastFlag("DebugExpChatTypingIndicatorsForceShown") or RunService:IsStudio() then
			return true
		elseif v1 ~= nil then
			return v1
		elseif not Flag then
			return false
		else
			local Success, Result = pcall(function()
				-- upvalues: IXPServiceWrapper (upval), ExpChatTypingIndicatorsLayer (upval)
				return IXPServiceWrapper:GetLayerData(ExpChatTypingIndicatorsLayer)
			end)
			local TypingIndicatorsEnabled = if Success and type(Result) == "table" then Result.typingIndicatorsEnabled else nil
			
			if TypingIndicatorsEnabled == nil then
				return false
			else
				v1 = TypingIndicatorsEnabled == true
				
				return TypingIndicatorsEnabled == true
			end
		end
	end,
	logTypingExposure = function(p1): boolean
		-- upvalues: Flag (ref), FFlagExpChatTypingIndicators (copy), IXPServiceWrapper (copy), ExpChatTypingIndicatorsLayer (copy)
		if Flag or game:GetFastFlag("DebugExpChatTypingIndicatorsForceShown") then
			return true
		end
		if FFlagExpChatTypingIndicators and p1 then
			local Success, Result = pcall(function()
				-- upvalues: IXPServiceWrapper (upval), ExpChatTypingIndicatorsLayer (upval)
				return IXPServiceWrapper:GetLayerData(ExpChatTypingIndicatorsLayer)
			end)
			
			if (if Success and type(Result) == "table" then Result.typingIndicatorsEnabled else nil) ~= nil then
				Flag = true
				pcall(function()
					-- upvalues: IXPServiceWrapper (upval), ExpChatTypingIndicatorsLayer (upval)
					IXPServiceWrapper:LogUserLayerExposure(ExpChatTypingIndicatorsLayer)
				end)
				
				return true
			end
		end
		return false
	end
}