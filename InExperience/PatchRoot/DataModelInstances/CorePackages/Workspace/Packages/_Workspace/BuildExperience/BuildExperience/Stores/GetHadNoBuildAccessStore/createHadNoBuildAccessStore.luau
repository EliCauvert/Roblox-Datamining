-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.Signals)
local CreateSessionScopedSignalFunction = require(Parent.SignalsUtils).createSessionScopedSignal
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local BuildAppStorageModule = require(BuildExperience.Storage.BuildAppStorage)
local GetCurrentUserIdFunction = LocalUserIdStore.getCurrentUserId

return function()
	-- upvalues: CreateSessionScopedSignalFunction (copy), BuildAppStorageModule (copy), GetCurrentUserIdFunction (copy)
	local SessionScopedSignal, SessionScopedSignal2 = CreateSessionScopedSignalFunction(function()
		-- upvalues: BuildAppStorageModule (upval), GetCurrentUserIdFunction (upval)
		return BuildAppStorageModule.getHadNoBuildAccess(GetCurrentUserIdFunction(false))
	end)
	
	return {
		getHadNoBuildAccess = SessionScopedSignal,
		setHadNoBuildAccess = function(p1)
			-- upvalues: GetCurrentUserIdFunction (upval), BuildAppStorageModule (upval), SessionScopedSignal2 (copy)
			local CurrentUserId = GetCurrentUserIdFunction(false)
			
			if not ((tonumber(CurrentUserId) or 0) <= 0) then
				BuildAppStorageModule.setHadNoBuildAccess(CurrentUserId, p1)
				SessionScopedSignal2(p1)
			end
		end
	}
end