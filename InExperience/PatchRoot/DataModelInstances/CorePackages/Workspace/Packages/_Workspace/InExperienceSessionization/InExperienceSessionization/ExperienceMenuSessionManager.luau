-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local SessionTypeModule = require(script.Parent.SessionType)
local Module = {}
Module.__index = Module

function Module.new(_sessionService)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	
	if _sessionService then
		Meta._sessionService = _sessionService
	else
		Meta._sessionService = game:GetService("SessionService")
	end
	Meta._currentMenuTab = nil
	
	return Meta
end

function Module:_setMetadata(p1, p2, p3)
	self._sessionService:SetMetadata(p1, p2, p3)
end

function Module:OpenExperienceMenu(List)
	-- upvalues: SessionTypeModule (copy)
	self._sessionService:SetSession(SessionTypeModule.StructuralIdentifier.Level2a, SessionTypeModule.StructuralIdentifier.ExperienceMenu, SessionTypeModule.Tag.level3.ExperienceMenu)
	
	if List then
		for i, Value in pairs(List) do
			self._sessionService:SetMetadata(SessionTypeModule.StructuralIdentifier.ExperienceMenu, i, Value)
		end
	end
end

function Module:CloseExperienceMenu()
	-- upvalues: SessionTypeModule (copy)
	self:CloseOpenedMenuTab()
	self._sessionService:RemoveSession(SessionTypeModule.StructuralIdentifier.ExperienceMenu)
end

function Module:CloseOpenedMenuTab()
	if self._currentMenuTab then
		self._sessionService:RemoveSession(self._currentMenuTab)
		self._currentMenuTab = nil
	end
end

function Module:OpenPeopleTab(p1, List)
	-- upvalues: SessionTypeModule (copy)
	self._sessionService:SetSession(if p1 then p1 else SessionTypeModule.StructuralIdentifier.ExperienceMenu, SessionTypeModule.StructuralIdentifier.PeopleTab, SessionTypeModule.Tag.level3.PeopleTab)
	
	if List then
		for i, Value in pairs(List) do
			self._sessionService:SetMetadata(SessionTypeModule.StructuralIdentifier.PeopleTab, i, Value)
		end
	end
	self._currentMenuTab = SessionTypeModule.StructuralIdentifier.PeopleTab
end

function Module:OpenSettingsTab(p2, List)
	-- upvalues: SessionTypeModule (copy)
	self._sessionService:SetSession(if p2 then p2 else SessionTypeModule.StructuralIdentifier.ExperienceMenu, SessionTypeModule.StructuralIdentifier.SettingsTab, SessionTypeModule.Tag.level3.SettingsTab)
	
	if List then
		for i, Value in pairs(List) do
			self._sessionService:SetMetadata(SessionTypeModule.StructuralIdentifier.SettingsTab, i, Value)
		end
	end
	self._currentMenuTab = SessionTypeModule.StructuralIdentifier.SettingsTab
end

function Module:OpenCapturesTab(p3, List)
	-- upvalues: SessionTypeModule (copy)
	self._sessionService:SetSession(if p3 then p3 else SessionTypeModule.StructuralIdentifier.ExperienceMenu, SessionTypeModule.StructuralIdentifier.CapturesTab, SessionTypeModule.Tag.level3.CapturesTab)
	
	if List then
		for i, Value in pairs(List) do
			self._sessionService:SetMetadata(SessionTypeModule.StructuralIdentifier.CapturesTab, i, Value)
		end
	end
	self._currentMenuTab = SessionTypeModule.StructuralIdentifier.CapturesTab
end

function Module:OpenReportTab(p4, List)
	-- upvalues: SessionTypeModule (copy)
	self._sessionService:SetSession(if p4 then p4 else SessionTypeModule.StructuralIdentifier.ExperienceMenu, SessionTypeModule.StructuralIdentifier.ReportTab, SessionTypeModule.Tag.level3.ReportTab)
	
	if List then
		for i, Value in pairs(List) do
			self._sessionService:SetMetadata(SessionTypeModule.StructuralIdentifier.ReportTab, i, Value)
		end
	end
	self._currentMenuTab = SessionTypeModule.StructuralIdentifier.ReportTab
end

function Module:OpenHelpTab(p5, List)
	-- upvalues: SessionTypeModule (copy)
	self._sessionService:SetSession(if p5 then p5 else SessionTypeModule.StructuralIdentifier.ExperienceMenu, SessionTypeModule.StructuralIdentifier.HelpTab, SessionTypeModule.Tag.level3.HelpTab)
	
	if List then
		for i, Value in pairs(List) do
			self._sessionService:SetMetadata(SessionTypeModule.StructuralIdentifier.HelpTab, i, Value)
		end
	end
	self._currentMenuTab = SessionTypeModule.StructuralIdentifier.HelpTab
end

function Module:OpenLeaveExperience(p6, List)
	-- upvalues: SessionTypeModule (copy)
	self._sessionService:SetSession(if p6 then p6 else SessionTypeModule.StructuralIdentifier.ExperienceMenu, SessionTypeModule.StructuralIdentifier.LeaveExperience, SessionTypeModule.Tag.level3.LeaveExperience)
	
	if List then
		for i, Value in pairs(List) do
			self._sessionService:SetMetadata(SessionTypeModule.StructuralIdentifier.LeaveExperience, i, Value)
		end
	end
	self._currentMenuTab = SessionTypeModule.StructuralIdentifier.LeaveExperience
end

function Module:OpenResetCharacter(p7, List)
	-- upvalues: SessionTypeModule (copy)
	self._sessionService:SetSession(if p7 then p7 else SessionTypeModule.StructuralIdentifier.ExperienceMenu, SessionTypeModule.StructuralIdentifier.ResetCharacter, SessionTypeModule.Tag.level3.ResetCharacter)
	
	if List then
		for i, Value in pairs(List) do
			self._sessionService:SetMetadata(SessionTypeModule.StructuralIdentifier.ResetCharacter, i, Value)
		end
	end
	self._currentMenuTab = SessionTypeModule.StructuralIdentifier.ResetCharacter
end

function Module:MenuSwitchToPage(p8)
	if p8 == nil then return end
	self:CloseOpenedMenuTab()
	local Name = p8.Name
	
	if Name == "Players" then
		self:OpenPeopleTab()
		
		return
	end
	if Name == "Page" then
		self:OpenSettingsTab()
		
		return
	end
	if Name == "Captures" then
		self:OpenCapturesTab()
		
		return
	end
	if Name == "ReportAbuseMenuNewContainerPage" then
		self:OpenReportTab()
		
		return
	end
	if Name == "Help" then
		self:OpenHelpTab()
		
		return
	end
	if Name == "LeaveGamePage" then
		self:OpenLeaveExperience()
		
		return
	end
	if Name == "ResetCharacter" then
		self:OpenResetCharacter()
	end
end

return Module