-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local GetMusicStoreModule = require(MomentsCreation.Stores.GetMusicStore)
local _ = require(MomentsCreation.Types.Music)

return function(p1)
	-- upvalues: GetMusicStoreModule (copy), ReactModule (copy), SignalsModule (copy)
	local MusicStoreModule = GetMusicStoreModule()
	local UseStateResult, UseStateResult2 = ReactModule.useState(MusicStoreModule.getInfoMap(false))
	ReactModule.useEffect(function()
		-- upvalues: SignalsModule (upval), UseStateResult2 (copy), MusicStoreModule (copy)
		return SignalsModule.createEffect(function(p2)
			-- upvalues: UseStateResult2 (upval), MusicStoreModule (upval)
			UseStateResult2(MusicStoreModule.getInfoMap(p2))
		end)
	end, { MusicStoreModule })
	local UseStateResultEntry = if p1 == nil then nil else UseStateResult[p1]
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResultEntry (copy), MusicStoreModule (copy)
		if p1 ~= nil and UseStateResultEntry == nil then
			MusicStoreModule.fetchInfo(p1)
		end
	end, { p1, UseStateResultEntry, MusicStoreModule })
	
	return UseStateResultEntry
end