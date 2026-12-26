-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilitiesModule = require(AuthCommon.Utils.AppStorageUtilities)
local UserModule = require(AuthCommon.Thunks.User)
local Parent = AuthCommon.Parent
local CryoModule = require(Parent.Cryo)
local FFlagFixPreviousAccountsListEntries = require(Parent.SharedFlags).FFlagFixPreviousAccountsListEntries

return function()
	-- upvalues: UserModule (copy), AppStorageUtilitiesModule (copy), FFlagFixPreviousAccountsListEntries (copy), CryoModule (copy)
	local FromLocalStorageResult = UserModule.fromLocalStorage()
	
	if FromLocalStorageResult == nil or FromLocalStorageResult.userId == -1 then return end
	if FromLocalStorageResult.username == nil or FromLocalStorageResult.username == "" then return end
	local PreviousAccountsList = AppStorageUtilitiesModule.getPreviousAccountsList()
	local Text = tostring(FromLocalStorageResult.userId)
	local Data = {
		username = FromLocalStorageResult.username,
		displayName = if FromLocalStorageResult.displayName and FromLocalStorageResult.displayName ~= "nil" then FromLocalStorageResult.displayName else "",
		timestamp = os.time()
	}
	
	if FFlagFixPreviousAccountsListEntries then
		Data.userId = Text
		PreviousAccountsList[Text] = CryoModule.Dictionary.join(PreviousAccountsList[Text] or {}, Data)
	else
		PreviousAccountsList[Text] = Data
	end
	AppStorageUtilitiesModule.setPreviousAccountsList(PreviousAccountsList)
	AppStorageUtilitiesModule.flush()
end