-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ProfileQRCode").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local GetResult = require(Parent.UserProfiles).Stores.UserProfileStore.get()

return function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), GetResult (copy), SignalsReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), SignalsModule (upval), GetResult (upval)
		if p1 == "" then
			return function(): string
				return ""
			end
		else
			return SignalsModule.createComputed(function(p2)
				-- upvalues: GetResult (upval), p1 (upval)
				local v1 = GetResult.fetchNamesByUserIds({ p1 })(p2)
				local Entry = v1 and (v1.data and v1.data[1])
				local Names = Entry and Entry.names
				
				return Names and Names.getCombinedName(p2) or ""
			end)
		end
	end, { p1 })
	
	return SignalsReactModule.useSignalState(UseMemoResult) or ""
end