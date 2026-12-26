-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local AppStorageUtilitiesModule = require(AuthCommon.Utils.AppStorageUtilities)
local CryoModule = require(Parent.Cryo)

return function(Key): boolean
	-- upvalues: AppStorageUtilitiesModule (copy), CryoModule (copy)
	if Key == nil or Key == "0" then
		return false
	end
	local PreviousAccountsList = AppStorageUtilitiesModule.getPreviousAccountsList()
	local PreviousAccounts = PreviousAccountsList[Key]
	
	if PreviousAccounts then
		PreviousAccountsList[Key] = CryoModule.Dictionary.join(PreviousAccounts, { signInTimestamp = os.time() })
		AppStorageUtilitiesModule.setPreviousAccountsList(PreviousAccountsList)
		
		return true
	else
		return false
	end
end