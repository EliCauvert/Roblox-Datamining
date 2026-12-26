-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilitiesModule = require(AuthCommon.Utils.AppStorageUtilities)
local _ = require(AuthCommon.Utils.PreviousAccountEntry)
local UserModule = require(AuthCommon.Thunks.User)
local CryoModule = require(AuthCommon.Parent.Cryo)
local PrunePreviousAccountsListModule = require(AuthCommon.Utils.prunePreviousAccountsList)

return function(p1, p2): boolean?
	-- upvalues: UserModule (copy), AppStorageUtilitiesModule (copy), CryoModule (copy), PrunePreviousAccountsListModule (copy)
	local p3 = p2 or true
	local Data = nil
	
	if p1 then
		Data = {
			userId = p1.user_id,
			username = p1.username,
			displayName = p1.display_name
		}
	else
		local FromLocalStorageResult = UserModule.fromLocalStorage()
		
		if FromLocalStorageResult == nil or FromLocalStorageResult.userId == -1 then return end
		if FromLocalStorageResult.username == nil or FromLocalStorageResult.username == "" then return end
		Data = FromLocalStorageResult
	end
	local PreviousAccountsList = AppStorageUtilitiesModule.getPreviousAccountsList()
	local Text = tostring(Data.userId)
	local PreviousAccounts = PreviousAccountsList[Text]
	
	if PreviousAccounts then
		PreviousAccountsList[Text] = CryoModule.Dictionary.join(PreviousAccounts, {
			userId = Text,
			username = Data.username,
			displayName = if Data.displayName and Data.displayName ~= "nil" then Data.displayName else "",
			signOutTimestamp = os.time(),
			showInAccountPicker = p3
		})
		AppStorageUtilitiesModule.setPreviousAccountsList(PreviousAccountsList)
		PrunePreviousAccountsListModule()
		
		return true
	else
		PreviousAccountsList[Text] = {
			loginMethod = nil,
			signInTimestamp = nil,
			userId = Text,
			username = Data.username,
			userIdentifier = Data.username,
			displayName = if Data.displayName and Data.displayName ~= "nil" then Data.displayName else "",
			signOutTimestamp = os.time(),
			showInAccountPicker = p3
		}
		AppStorageUtilitiesModule.setPreviousAccountsList(PreviousAccountsList)
		PrunePreviousAccountsListModule()
		
		return true
	end
end