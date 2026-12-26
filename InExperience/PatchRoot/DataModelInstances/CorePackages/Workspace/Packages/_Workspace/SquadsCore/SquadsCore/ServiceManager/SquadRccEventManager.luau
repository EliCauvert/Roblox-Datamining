-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local SocialService = game:GetService("SocialService")
local SharedFlagsModule = require(Parent.SharedFlags)
local ValidateSquadIdModule = require(SquadsCore.Common.validateSquadId)
local Module = {}
Module.__index = Module
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = SharedFlagsModule.FFlagPartyDevAPIToRespectThirdPartySettingsEnabled

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ isLeaveSquadPending = false, lastFiredSquadId = "" }, Module))
end

function Module:setLeaveSquadPendingAndFireEvent(IsLeaveSquadPending, p1)
	if self:_setLeaveSquadPending(IsLeaveSquadPending) then
		self:fireSquadChangeEvent(nil, p1)
	end
end

function Module:fireSquadChangeEvent(p1, p2)
	-- upvalues: ValidateSquadIdModule (copy), SocialService (copy), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (copy)
	local p3 = p1 or ""
	assert(p3 == "" or ValidateSquadIdModule(p3), "Try to fire with wrong squadId")
	
	if p3 ~= "" then
		self:_setLeaveSquadPending(false)
	end
	if (not self.isLeaveSquadPending or p3 ~= "") and self.lastFiredSquadId ~= p3 then
		self.lastFiredSquadId = p3
		SocialService:UpdatePlayerPartyData(p3, if FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then not p2 else nil)
	end
end

function Module:_setLeaveSquadPending(IsLeaveSquadPending): boolean
	if self.isLeaveSquadPending == IsLeaveSquadPending then
		return false
	else
		self.isLeaveSquadPending = IsLeaveSquadPending
		
		return true
	end
end

Module.default = Module.new()

return Module.default