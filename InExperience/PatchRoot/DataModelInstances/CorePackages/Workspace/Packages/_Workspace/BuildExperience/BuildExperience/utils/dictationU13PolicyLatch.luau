local BuildExperience = script:FindFirstAncestor("BuildExperience")
local LocalUserIdStore = require(BuildExperience.Parent.LocalUserIdStore).LocalUserIdStore
local BuildAppStorageKeyEngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorageModule = if BuildAppStorageKeyEngineFeature then require(BuildExperience.Storage.BuildAppStorage) else nil
local t = {}

local function _()
	-- upvalues: LocalUserIdStore (copy)
	return LocalUserIdStore.getCurrentUserId(false) or ""
end

return {
	hasBeenTold = function()
		-- upvalues: LocalUserIdStore (copy), t (ref), BuildAppStorageKeyEngineFeature (copy), BuildAppStorageModule (copy)
		local CurrentUserId = LocalUserIdStore.getCurrentUserId(false) or ""
		
		return t[CurrentUserId] == true or BuildAppStorageKeyEngineFeature and (CurrentUserId ~= "" and BuildAppStorageModule.getDictationU13PolicyShown(CurrentUserId))
	end,
	markTold = function()
		-- upvalues: LocalUserIdStore (copy), t (ref), BuildAppStorageKeyEngineFeature (copy), BuildAppStorageModule (copy)
		local CurrentUserId = LocalUserIdStore.getCurrentUserId(false) or ""
		t[CurrentUserId] = true
		
		if BuildAppStorageKeyEngineFeature and CurrentUserId ~= "" then
			BuildAppStorageModule.setDictationU13PolicyShown(CurrentUserId)
		end
	end,
	reset = function()
		-- upvalues: t (ref)
		t = {}
	end
}