local Parent = script:FindFirstAncestor("SocialCards").Parent
local LoggerModule = require(Parent.Squads.Logger)
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local UserProfilesModule = require(Parent.UserProfiles)
local PartyMembersSheetViewModule = require(script.Parent.PartyMembersSheetView)
local UserProfileStore = UserProfilesModule.Stores.UserProfileStore
local config = { isLoading = true, namesByUserId = {} }
local Computed = SignalsModule.createComputed(function(_)
	-- upvalues: config (copy)
	return config
end)

return function(p1)
	-- upvalues: ReactModule (copy), Computed (copy), UserProfileStore (copy), LoggerModule (copy), SignalsModule (copy), config (copy), SignalsReactModule (copy), PartyMembersSheetViewModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(p1.isOpen)
	
	if p1.isOpen and not UseStateResult then
		UseStateResult2(true)
	end
	local IsOpen = p1.isOpen or UseStateResult
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: IsOpen (copy), Computed (upval), p1 (copy), UserProfileStore (upval), LoggerModule (upval), SignalsModule (upval), config (upval)
		if not IsOpen then
			return Computed
		end
		local List = {}
		
		for _, userId in p1.userIds do
			table.insert(List, (tostring(userId)))
		end
		local NamesByUserIds = UserProfileStore.get().fetchNamesByUserIds(List, function(p2)
			-- upvalues: LoggerModule (upval)
			if p2.status == "failed" then
				LoggerModule:warning("PartyMembersSheet: couldn't load the members' names")
			end
		end)
		
		return SignalsModule.createComputed(function(p2)
			-- upvalues: NamesByUserIds (copy), config (upval)
			local NamesByUserIdsResult = NamesByUserIds(p2)
			
			if NamesByUserIdsResult.status == "fetching" then
				return config
			end
			local NamesByUserId = {}
			
			for _, entry in NamesByUserIdsResult.data do
				NamesByUserId[tostring(entry.userId)] = entry.names.getCombinedName(p2)
			end
			return { isLoading = false, namesByUserId = NamesByUserId }
		end)
	end, { IsOpen, (table.concat(p1.userIds, ",")) })))
	
	return ReactModule.createElement(PartyMembersSheetViewModule, {
		isOpen = p1.isOpen,
		onClose = p1.onClose,
		userIds = p1.userIds,
		namesByUserId = UseSignalStateResult.namesByUserId,
		isLoading = UseSignalStateResult.isLoading
	})
end