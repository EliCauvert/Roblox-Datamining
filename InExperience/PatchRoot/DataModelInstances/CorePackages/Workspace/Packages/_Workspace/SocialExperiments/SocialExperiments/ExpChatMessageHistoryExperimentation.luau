-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local ExperimentCacheManager = require(script:FindFirstAncestor("SocialExperiments").Parent.ExperimentCacheManager).ExperimentCacheManager
local ExpChatMessageHistoryLayer = game:DefineFastString("ExpChatMessageHistoryLayer", "ExperienceChat.MessageHistory")
local ExpChatHistoryMessageCountVariable = game:DefineFastString("ExpChatHistoryMessageCountVariable", "historyMessageCount")
local ExpChatHistoryMaxAgeSecondsVariable = game:DefineFastString("ExpChatHistoryMaxAgeSecondsVariable", "historyMaxAgeSeconds")
local ForceEnableExpChatMessageHistory = game:DefineFastFlag("ForceEnableExpChatMessageHistory", false)
local DebugExpChatHistoryMessageCount = game:DefineFastInt("DebugExpChatHistoryMessageCount", 10)
local DebugExpChatHistoryMaxAgeSeconds = game:DefineFastInt("DebugExpChatHistoryMaxAgeSeconds", 0)
local Data = nil
local Flag = false

return {
	getHistoryArm = function(p1)
		-- upvalues: Data (ref), ExperimentCacheManager (copy), ExpChatMessageHistoryLayer (copy), ExpChatHistoryMessageCountVariable (copy), ForceEnableExpChatMessageHistory (copy), DebugExpChatHistoryMessageCount (copy), DebugExpChatHistoryMaxAgeSeconds (copy), ExpChatHistoryMaxAgeSecondsVariable (copy)
		if not p1 then
			return nil
		elseif Data then
			return Data
		else
			local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatMessageHistoryLayer)
			
			if LayerVariables == nil or LayerVariables[ExpChatHistoryMessageCountVariable] == nil then
				return if ForceEnableExpChatMessageHistory then {
					maxCount = DebugExpChatHistoryMessageCount,
					maxAgeSeconds = DebugExpChatHistoryMaxAgeSeconds
				} else nil
			else
				Data = {
					maxCount = LayerVariables[ExpChatHistoryMessageCountVariable] or 0,
					maxAgeSeconds = LayerVariables[ExpChatHistoryMaxAgeSecondsVariable] or 0
				}
				
				return Data
			end
		end
	end,
	logExposure = function(p1)
		-- upvalues: Flag (ref), ExperimentCacheManager (copy), ExpChatMessageHistoryLayer (copy), ExpChatHistoryMessageCountVariable (copy)
		if Flag or not p1 then return end
		local LayerVariables = ExperimentCacheManager.default:getLayerVariables(ExpChatMessageHistoryLayer)
		
		if LayerVariables ~= nil and LayerVariables[ExpChatHistoryMessageCountVariable] ~= nil then
			Flag = true
			pcall(function()
				-- upvalues: ExperimentCacheManager (upval), ExpChatMessageHistoryLayer (upval)
				ExperimentCacheManager.default:logLayerExposure(ExpChatMessageHistoryLayer)
			end)
		end
	end
}