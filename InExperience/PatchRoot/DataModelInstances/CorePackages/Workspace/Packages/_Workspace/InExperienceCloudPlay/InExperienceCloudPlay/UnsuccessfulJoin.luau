local MemStorageService = game:GetService("MemStorageService")
local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local Parent = InExperienceCloudPlay.Parent
local _ = require(InExperienceCloudPlay.CloudPlayTelemetry)
local CloudPlayClearUnsuccessfulJoinOnLeave = game:DefineFastFlag("CloudPlayClearUnsuccessfulJoinOnLeave", false)
local RegisterForExperienceLeaveResult = nil

local function _()
	-- upvalues: RegisterForExperienceLeaveResult (ref)
	if RegisterForExperienceLeaveResult then
		RegisterForExperienceLeaveResult:Disconnect()
		RegisterForExperienceLeaveResult = nil
	end
end

return {
	markUnsuccessfulJoin = function(p1)
		-- upvalues: CloudPlayClearUnsuccessfulJoinOnLeave (copy), Parent (copy), RegisterForExperienceLeaveResult (ref), MemStorageService (copy)
		if CloudPlayClearUnsuccessfulJoinOnLeave then
			local ExperienceService = require(Parent.ExperienceService).ExperienceService
			
			if RegisterForExperienceLeaveResult then
				RegisterForExperienceLeaveResult:Disconnect()
				RegisterForExperienceLeaveResult = nil
			end
			RegisterForExperienceLeaveResult = ExperienceService:RegisterForExperienceLeave(function()
				-- upvalues: MemStorageService (upval), RegisterForExperienceLeaveResult (upval)
				MemStorageService:RemoveItem("CloudPlayUnsuccessfulJoin")
				
				if RegisterForExperienceLeaveResult then
					RegisterForExperienceLeaveResult:Disconnect()
					RegisterForExperienceLeaveResult = nil
				end
			end)
		end
		MemStorageService:SetItem("CloudPlayUnsuccessfulJoin", p1 or "true")
	end,
	consumeUnsuccessfulJoin = function()
		-- upvalues: CloudPlayClearUnsuccessfulJoinOnLeave (copy), RegisterForExperienceLeaveResult (ref), MemStorageService (copy)
		if CloudPlayClearUnsuccessfulJoinOnLeave and RegisterForExperienceLeaveResult then
			RegisterForExperienceLeaveResult:Disconnect()
			RegisterForExperienceLeaveResult = nil
		end
		local CloudPlayUnsuccessfulJoinItem = MemStorageService:GetItem("CloudPlayUnsuccessfulJoin")
		
		if CloudPlayUnsuccessfulJoinItem == "" then
			return false, nil
		else
			MemStorageService:RemoveItem("CloudPlayUnsuccessfulJoin")
			
			return true, if CloudPlayUnsuccessfulJoinItem == "cloud" then "cloud" elseif CloudPlayUnsuccessfulJoinItem == "restyle" then "restyle" else nil
		end
	end
}