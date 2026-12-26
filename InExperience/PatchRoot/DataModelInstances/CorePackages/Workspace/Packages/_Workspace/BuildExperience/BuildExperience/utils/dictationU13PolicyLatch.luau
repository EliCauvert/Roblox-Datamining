-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local LocalUserIdStore = require(BuildExperience.Parent.LocalUserIdStore).LocalUserIdStore
local BuildAppStorageKeyEngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorageModule = if BuildAppStorageKeyEngineFeature then require(BuildExperience.Storage.BuildAppStorage) else nil
local T = {}

local function getUserKey() --[[ Line: 18 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: LocalUserIdStore (copy)
	return LocalUserIdStore.getCurrentUserId(false) or ""
end

return {
	hasBeenTold = function()
		-- upvalues: LocalUserIdStore (copy), T (ref), BuildAppStorageKeyEngineFeature (copy), BuildAppStorageModule (copy), getUserKey (copy)
		local UserKey = getUserKey()
		
		return T[UserKey] == true or BuildAppStorageKeyEngineFeature and (UserKey ~= "" and BuildAppStorageModule.getDictationU13PolicyShown(UserKey))
	end,
	markTold = function()
		-- upvalues: LocalUserIdStore (copy), T (ref), BuildAppStorageKeyEngineFeature (copy), BuildAppStorageModule (copy), getUserKey (copy)
		local UserKey = getUserKey()
		T[UserKey] = true
		
		if BuildAppStorageKeyEngineFeature and UserKey ~= "" then
			BuildAppStorageModule.setDictationU13PolicyShown(UserKey)
		end
	end,
	reset = function()
		-- upvalues: T (ref)
		T = {}
	end
}