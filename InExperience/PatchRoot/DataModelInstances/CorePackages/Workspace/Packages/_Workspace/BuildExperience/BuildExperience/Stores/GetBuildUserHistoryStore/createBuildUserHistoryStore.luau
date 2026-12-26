-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local HttpClientModule = require(Parent.HttpClient)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local _ = require(Parent.Signals)
local CreateSessionScopedSignalFunction = require(Parent.SignalsUtils).createSessionScopedSignal
local AsPromiseFunction = HttpClientModule.asPromise
local GetCurrentUserIdFunction = LocalUserIdStore.getCurrentUserId

local function isBuildSession(p1): boolean --[[ Line: 31 | Recovered 1 call inlined by the compiler ]]
	local Roblox = p1._meta and p1._meta._roblox
	
	return Roblox ~= nil and (Roblox.pinForBuild == true and Roblox.universeId ~= nil)
end

return function(p1)
	-- upvalues: CreatorAgentChatModule (copy), CreateSessionScopedSignalFunction (copy), GetCurrentUserIdFunction (copy), AsPromiseFunction (copy), isBuildSession (copy)
	local SessionList = if p1 == nil or p1.sessionList == nil then function(p2)
		-- upvalues: CreatorAgentChatModule (upval)
		return CreatorAgentChatModule.getCreatorAgentChatStore().sessionList(p2)
	end else p1.sessionList
	local SessionScopedSignal, SessionScopedSignal2 = CreateSessionScopedSignalFunction(nil)
	local v1 = nil
	
	return {
		getIsNewBuildUser = SessionScopedSignal,
		refresh = function()
			-- upvalues: GetCurrentUserIdFunction (upval), SessionScopedSignal (copy), v1 (ref), SessionScopedSignal2 (copy), AsPromiseFunction (upval), SessionList (copy), isBuildSession (upval)
			local CurrentUserId = GetCurrentUserIdFunction(false)
			
			if SessionScopedSignal(false) ~= false and v1 ~= CurrentUserId then
				v1 = CurrentUserId
				
				local function finish(p2) --[[ Line: 56 | Recovered 3 calls inlined by the compiler ]]
					-- upvalues: v1 (upval), CurrentUserId (copy), GetCurrentUserIdFunction (upval), SessionScopedSignal2 (upval)
					if v1 == CurrentUserId then
						v1 = nil
					end
					if GetCurrentUserIdFunction(false) == CurrentUserId then
						SessionScopedSignal2(p2)
					end
				end
				
				AsPromiseFunction(SessionList()):andThen(function(Result)
					-- upvalues: v1 (upval), CurrentUserId (copy), GetCurrentUserIdFunction (upval), SessionScopedSignal2 (upval), finish (copy), isBuildSession (upval)
					for _, Value in Result.sessions or {} do
						if isBuildSession(Value) then
							finish(false)
							return
						end
					end
					finish(true)
				end):catch(function()
					-- upvalues: v1 (upval), CurrentUserId (copy), GetCurrentUserIdFunction (upval), SessionScopedSignal2 (upval), finish (copy)
					finish(nil)
				end)
			end
		end
	}
end