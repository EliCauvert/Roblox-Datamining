-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local MomentsLocalStorageModule = require(MomentsCommon.Storage.MomentsLocalStorage)
local MomentsLocalStorageKeysModule = require(MomentsCommon.Storage.MomentsLocalStorageKeys)
local Players = game:GetService("Players")
local CoachmarkImpressions = MomentsLocalStorageKeysModule.CoachmarkImpressions

return function(p1)
	-- upvalues: Players (copy), MomentsLocalStorageModule (copy), CoachmarkImpressions (copy)
	local DismissedValue = p1.dismissedValue
	local CoachmarkId = p1.coachmarkId
	local PlayersService = p1.PlayersService or Players
	local LocalStorage = p1.localStorage or MomentsLocalStorageModule
	
	local function getLocalUserId() --[[ Line: 61 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: PlayersService (copy)
		local LocalPlayer = PlayersService.LocalPlayer
		
		return if LocalPlayer and LocalPlayer.UserId and LocalPlayer.UserId > 0 then tostring(LocalPlayer.UserId) else nil
	end
	
	local function getStoredObject() --[[ Line: 69 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: LocalStorage (copy), CoachmarkImpressions (upval)
		local Field = LocalStorage.getField(CoachmarkImpressions)
		
		return if type(Field) == "table" then Field else {}
	end
	
	local function setValue(DismissedValue)
		-- upvalues: PlayersService (copy), LocalStorage (copy), CoachmarkImpressions (upval), CoachmarkId (copy), getLocalUserId (copy), getStoredObject (copy)
		local LocalUserId = getLocalUserId()
		
		if not LocalUserId then return end
		local StoredObject = getStoredObject()
		local StoredObjectEntry = StoredObject[LocalUserId]
		
		if type(StoredObjectEntry) ~= "table" then
			StoredObjectEntry = {}
			StoredObject[LocalUserId] = StoredObjectEntry
		end
		StoredObjectEntry[CoachmarkId] = DismissedValue
		LocalStorage.setField(CoachmarkImpressions, StoredObject)
	end
	
	return {
		getValue = function()
			-- upvalues: PlayersService (copy), DismissedValue (copy), LocalStorage (copy), CoachmarkImpressions (upval), CoachmarkId (copy), getLocalUserId (copy), getStoredObject (copy)
			local LocalUserId = getLocalUserId()
			
			if LocalUserId then
				local StoredObjectEntry = getStoredObject()[LocalUserId]
				
				return type(StoredObjectEntry) == "table" and tonumber(StoredObjectEntry[CoachmarkId]) or 0
			else
				return DismissedValue
			end
		end,
		incrementValue = function()
			-- upvalues: setValue (copy), PlayersService (copy), DismissedValue (copy), LocalStorage (copy), CoachmarkImpressions (upval), CoachmarkId (copy), getLocalUserId (copy), getStoredObject (copy)
			local LocalUserId = getLocalUserId()
			local Number = nil
			
			if LocalUserId then
				local StoredObjectEntry = getStoredObject()[LocalUserId]
				Number = type(StoredObjectEntry) == "table" and tonumber(StoredObjectEntry[CoachmarkId]) or 0
			else
				Number = DismissedValue
			end
			setValue(Number + 1)
		end,
		dismissValue = function()
			-- upvalues: setValue (copy), DismissedValue (copy)
			setValue(DismissedValue)
		end
	}
end