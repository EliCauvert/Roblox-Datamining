-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local RoactAppExperimentModule = require(script:FindFirstAncestor("ContactImporter").Parent.RoactAppExperiment)
local ContactImportLayer = game:DefineFastString("ContactImportLayer", "Social.ContactList")
local ContactImportGreenFindFriendsButtonExperimentVariable = game:DefineFastString("ContactImportGreenFindFriendsButtonExperimentVariable", "green_find_friends_button")
local ContactImportRemoveCloseButtonExperimentVariable = game:DefineFastString("ContactImportRemoveCloseButtonExperimentVariable", "remove_close_button")
local UseUserExperimentFunction = RoactAppExperimentModule.useUserExperiment

local function IsGreenFindFriendsButtonExperimentEnabled(p1): boolean
	-- upvalues: ContactImportLayer (copy), ContactImportGreenFindFriendsButtonExperimentVariable (copy)
	return ((p1 or {})[ContactImportLayer] or {})[ContactImportGreenFindFriendsButtonExperimentVariable] == true
end

local function IsRemoveCloseButtonExperimentEnabled(p1): boolean
	-- upvalues: ContactImportLayer (copy), ContactImportRemoveCloseButtonExperimentVariable (copy)
	return ((p1 or {})[ContactImportLayer] or {})[ContactImportRemoveCloseButtonExperimentVariable] == true
end

return {
	isGreenFindFriendsButtonExperimentEnabled = IsGreenFindFriendsButtonExperimentEnabled,
	isRemoveCloseButtonExperimentEnabled = IsRemoveCloseButtonExperimentEnabled,
	useIsGreenFindFriendsButtonExperimentEnabled = function(p1)
		-- upvalues: UseUserExperimentFunction (copy), ContactImportLayer (copy), IsGreenFindFriendsButtonExperimentEnabled (copy)
		return UseUserExperimentFunction({ ContactImportLayer }, IsGreenFindFriendsButtonExperimentEnabled, p1.isExposureEnabled)
	end,
	useIsRemoveCloseButtonExperimentEnabled = function(p1)
		-- upvalues: UseUserExperimentFunction (copy), ContactImportLayer (copy), IsRemoveCloseButtonExperimentEnabled (copy)
		return UseUserExperimentFunction({ ContactImportLayer }, IsRemoveCloseButtonExperimentEnabled, p1.isExposureEnabled)
	end
}