-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local NotificationService = game:GetService("NotificationService")
local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local SharedFlagsModule = require(BuildExperiencePlaytestLaunch.Parent.SharedFlags)
local FFlagBuildExperienceLibrary = SharedFlagsModule.FFlagBuildExperienceLibrary
local FFlagBuildExperienceLibraryAppTheme = SharedFlagsModule.FFlagBuildExperienceLibraryAppTheme
local FFlagBuildModeLaunchKeepsWrittenPayloadModule = require(BuildExperiencePlaytestLaunch.Flags.FFlagBuildModeLaunchKeepsWrittenPayload)

local function normalizeSelectedTheme(Text: string): string?
	if type(Text) == "string" then
		local Lowered = string.lower(Text)
		
		if Lowered == "light" or Lowered == "dark" then
			return Lowered
		end
	end
	return nil
end

local function normalizeThemeName(ThemeName) --[[ Line: 32 | Recovered 1 call inlined by the compiler ]]
	return if type(ThemeName) == "string" and ThemeName ~= "" then ThemeName else nil
end

local function getGamePlaceId()
	return game.PlaceId
end

local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: getGamePlaceId (copy), Module (copy)
	return (setmetatable({
		cachedResult = nil,
		cachedSelectedTheme = nil,
		cachedThemeName = nil,
		appThemeName = nil,
		cachedChatSessionId = nil,
		cachedChatPlaceId = nil,
		cachedTeamTestPlaceId = nil,
		getCurrentPlaceId = p1 or getGamePlaceId
	}, Module))
end

function Module:set(ChatSessionId, ChatPlaceId, p1)
	-- upvalues: FFlagBuildExperienceLibrary (copy), FFlagBuildExperienceLibraryAppTheme (copy), NotificationService (copy), FFlagBuildModeLaunchKeepsWrittenPayloadModule (copy), MemStorageService (copy), HttpService (copy)
	local Flags = { hasBuildMode = true }
	
	if p1 then
		Flags.teamTestPlaceId = ChatPlaceId
	end
	if FFlagBuildExperienceLibrary then
		local CachedSelectedTheme = if FFlagBuildExperienceLibraryAppTheme and self.appThemeName == nil then self.cachedSelectedTheme else nil
		
		if not CachedSelectedTheme then
			local SelectedTheme: string = NotificationService.SelectedTheme
			local Flag = false
			
			if type(SelectedTheme) == "string" then
				local Lowered = string.lower(SelectedTheme)
				
				if Lowered == "light" or Lowered == "dark" then
					CachedSelectedTheme = Lowered
				else
					Flag = true
				end
			else
				Flag = true
			end
			if Flag then
				CachedSelectedTheme = nil
			end
			if not CachedSelectedTheme then
				CachedSelectedTheme = self.cachedSelectedTheme
			end
		end
		self.cachedSelectedTheme = CachedSelectedTheme
		Flags.selectedTheme = self.cachedSelectedTheme
		
		if FFlagBuildExperienceLibraryAppTheme then
			self.cachedThemeName = self.appThemeName or self.cachedThemeName
			Flags.themeName = self.cachedThemeName
		end
		Flags.chatSessionId = ChatSessionId
		Flags.chatPlaceId = ChatPlaceId
	end
	if FFlagBuildModeLaunchKeepsWrittenPayloadModule then
		Flags.targetPlaceId = ChatPlaceId
		self.cachedResult = true
		self.cachedTeamTestPlaceId = Flags.teamTestPlaceId
		
		if FFlagBuildExperienceLibrary then
			self.cachedChatSessionId = if ChatSessionId == "" or ChatPlaceId == nil then nil else ChatSessionId
			self.cachedChatPlaceId = if self.cachedChatSessionId == nil then nil else ChatPlaceId
		end
	else
		self.cachedResult = nil
	end
	MemStorageService:SetItem("BuildExperienceLaunchData", HttpService:JSONEncode(Flags))
end

function Module:clear()
	-- upvalues: MemStorageService (copy)
	self.cachedResult = nil
	MemStorageService:SetItem("BuildExperienceLaunchData", "")
end

function Module:hasBuildMode()
	-- upvalues: FFlagBuildExperienceLibrary (copy), FFlagBuildExperienceLibraryAppTheme (copy), MemStorageService (copy), HttpService (copy), FFlagBuildModeLaunchKeepsWrittenPayloadModule (copy), normalizeThemeName (copy)
	if self.cachedResult ~= nil then
		return self.cachedResult
	end
	if FFlagBuildExperienceLibrary then
		self.cachedSelectedTheme = nil
		
		if FFlagBuildExperienceLibraryAppTheme then
			self.cachedThemeName = nil
		end
		self.cachedChatSessionId = nil
		self.cachedChatPlaceId = nil
	end
	self.cachedTeamTestPlaceId = nil
	local BuildExperienceLaunchDataItem = MemStorageService:GetItem("BuildExperienceLaunchData")
	
	if BuildExperienceLaunchDataItem == "" then
		self.cachedResult = false
		
		return false
	end
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, BuildExperienceLaunchDataItem)
	
	if not Success or type(Result) ~= "table" then
		self.cachedResult = false
		
		return false
	end
	MemStorageService:SetItem("BuildExperienceLaunchData", "")
	self.cachedResult = Result.hasBuildMode == true
	
	if FFlagBuildModeLaunchKeepsWrittenPayloadModule and type(Result.targetPlaceId) == "number" and Result.targetPlaceId ~= self.getCurrentPlaceId() then
		self.cachedResult = false
	end
	if self.cachedResult and type(Result.teamTestPlaceId) == "number" then
		self.cachedTeamTestPlaceId = Result.teamTestPlaceId
	end
	if FFlagBuildExperienceLibrary and self.cachedResult then
		local SelectedTheme: string = Result.selectedTheme
		local Flag = false
		local CachedSelectedTheme = nil
		
		if type(SelectedTheme) == "string" then
			local Lowered = string.lower(SelectedTheme)
			
			if Lowered == "light" or Lowered == "dark" then
				CachedSelectedTheme = Lowered
			else
				Flag = true
			end
		else
			Flag = true
		end
		if Flag then
			CachedSelectedTheme = nil
		end
		self.cachedSelectedTheme = CachedSelectedTheme
		
		if FFlagBuildExperienceLibraryAppTheme then
			local ThemeName = Result.themeName
			self.cachedThemeName = normalizeThemeName(ThemeName)
		end
		if type(Result.chatSessionId) == "string" and Result.chatSessionId ~= "" and type(Result.chatPlaceId) == "number" then
			self.cachedChatSessionId = Result.chatSessionId
			self.cachedChatPlaceId = Result.chatPlaceId
		end
	end
	return self.cachedResult
end

function Module:applyViewerTheme()
	-- upvalues: NotificationService (copy)
	self:hasBuildMode()
	
	if self.cachedSelectedTheme ~= nil then
		NotificationService.SelectedTheme = self.cachedSelectedTheme
	end
end

function Module:setAppThemeName(AppThemeName)
	self.appThemeName = AppThemeName
end

function Module:getLaunchSelectedTheme()
	return self.cachedSelectedTheme
end

function Module:getLaunchThemeName()
	return self.cachedThemeName
end

function Module:getChatSessionId(CachedChatPlaceId)
	self:hasBuildMode()
	
	return if self.cachedChatPlaceId == CachedChatPlaceId then self.cachedChatSessionId else nil
end

function Module:getTeamTestPlaceId()
	self:hasBuildMode()
	
	return self.cachedTeamTestPlaceId
end

return Module