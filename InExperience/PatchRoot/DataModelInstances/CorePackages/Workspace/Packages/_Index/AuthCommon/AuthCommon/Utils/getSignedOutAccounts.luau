-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilitiesModule = require(AuthCommon.Utils.AppStorageUtilities)
local _ = require(AuthCommon.Utils.PreviousAccountEntry)
local Parent = AuthCommon.Parent
local CryoModule = require(Parent.Cryo)
local GetFFlagShowInvoluntarilySignedOutAccountsFunction = require(Parent.SharedFlags).GetFFlagShowInvoluntarilySignedOutAccounts
local FFlagFixPreviousAccountsListEntries = require(Parent.SharedFlags).FFlagFixPreviousAccountsListEntries

local function subarray(SortResult, A, Smallest) --[[ Line: 13 | Recovered 1 call inlined by the compiler ]]
	local List = {}
	
	for i = A, Smallest do
		table.insert(List, SortResult[i])
	end
	return List
end

return function(p1: number, p2, Enabled)
	-- upvalues: AppStorageUtilitiesModule (copy), GetFFlagShowInvoluntarilySignedOutAccountsFunction (copy), CryoModule (copy), FFlagFixPreviousAccountsListEntries (copy), subarray (copy)
	local PreviousAccountsList = AppStorageUtilitiesModule.getPreviousAccountsList()
	local FFlagShowInvoluntarilySignedOutAccounts = GetFFlagShowInvoluntarilySignedOutAccountsFunction()
	local FilterResult = CryoModule.List.filter(CryoModule.Dictionary.values(PreviousAccountsList), function(p3)
		-- upvalues: FFlagFixPreviousAccountsListEntries (upval), FFlagShowInvoluntarilySignedOutAccounts (copy), p2 (copy), Enabled (copy)
		if FFlagFixPreviousAccountsListEntries then
			local UserId = p3.userId
			
			if UserId == nil or UserId == "" then
				return false
			end
		end
		if FFlagShowInvoluntarilySignedOutAccounts then
			local IsNotShowInAccountPicker: boolean = Enabled == true and p3.showInAccountPicker == false
			
			return not (p2 ~= nil and (p3.userId ~= nil and p2[p3.userId] == true)) and not IsNotShowInAccountPicker
		else
			return p3.signOutTimestamp
		end
	end)
	local SortResult = if FFlagShowInvoluntarilySignedOutAccounts then CryoModule.List.sort(FilterResult, function(p3, p4): boolean
		return (p4.signOutTimestamp or (p4.signInTimestamp or 0)) < (p3.signOutTimestamp or (p3.signInTimestamp or 0))
	end) else CryoModule.List.sort(FilterResult, function(p3, p4): boolean
		return p4.signOutTimestamp < p3.signOutTimestamp
	end)
	
	if not SortResult then
		return {}
	end
	return subarray(SortResult, 1, math.min(p1, #SortResult))
end