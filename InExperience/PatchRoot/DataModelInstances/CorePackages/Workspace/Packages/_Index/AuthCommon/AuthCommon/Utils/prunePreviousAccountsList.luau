-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local AppStorageUtilitiesModule = require(AuthCommon.Utils.AppStorageUtilities)
local CryoModule = require(AuthCommon.Parent.Cryo)
local DefaultMaxPruneAccounts = game:DefineFastInt("DefaultMaxPruneAccounts", 50)
local _ = require(AuthCommon.Utils.PreviousAccountEntry)

return function(): boolean
	-- upvalues: AppStorageUtilitiesModule (copy), CryoModule (copy), DefaultMaxPruneAccounts (copy)
	local ValuesResult = CryoModule.Dictionary.values((AppStorageUtilitiesModule.getPreviousAccountsList()))
	local FilterResult = CryoModule.List.filter(ValuesResult, function(p1): boolean
		return p1.signOutTimestamp == nil
	end)
	local FilterResult1 = CryoModule.List.filter(ValuesResult, function(p1): boolean
		return p1.signOutTimestamp ~= nil
	end)
	
	if #FilterResult1 <= DefaultMaxPruneAccounts then
		return true
	end
	local T = {}
	local Count = 0
	
	for _, Value in ipairs((CryoModule.List.sort(FilterResult1, function(p1, p2): boolean
		return p2.signOutTimestamp < p1.signOutTimestamp
	end))) do
		if DefaultMaxPruneAccounts <= Count then break end
		if Value.userId then
			T[Value.userId] = Value
		end
		Count += 1
	end
	for _, Value in ipairs(FilterResult) do
		if Value.userId then
			T[Value.userId] = Value
		end
	end
	AppStorageUtilitiesModule.setPreviousAccountsList(T)
	
	return true
end