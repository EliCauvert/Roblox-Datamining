local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local _ = require(Parent.Signals)
local CreateSessionScopedSignalFunction = require(Parent.SignalsUtils).createSessionScopedSignal
local AsPromiseFunction = require(Parent.HttpClient).asPromise
local GetCurrentUserIdFunction = LocalUserIdStore.getCurrentUserId

local function _(p1): boolean
	local Roblox = p1._meta and p1._meta._roblox
	
	return Roblox ~= nil and (Roblox.pinForBuild == true and Roblox.universeId ~= nil)
end

return function(p1)
	-- upvalues: CreatorAgentChatModule (copy), CreateSessionScopedSignalFunction (copy), GetCurrentUserIdFunction (copy), AsPromiseFunction (copy)
	local SessionList = if p1 == nil or p1.sessionList == nil then function(p2)
		-- upvalues: CreatorAgentChatModule (upval)
		return CreatorAgentChatModule.getCreatorAgentChatStore().sessionList(p2)
	end else p1.sessionList
	local SessionScopedSignal, SessionScopedSignal2 = CreateSessionScopedSignalFunction(nil)
	local v1 = nil
	
	return {
		getIsNewBuildUser = SessionScopedSignal,
		refresh = function()
			-- upvalues: GetCurrentUserIdFunction (upval), SessionScopedSignal (copy), v1 (ref), SessionScopedSignal2 (copy), AsPromiseFunction (upval), SessionList (copy)
			local CurrentUserId = GetCurrentUserIdFunction(false)
			
			if SessionScopedSignal(false) ~= false and v1 ~= CurrentUserId then
				v1 = CurrentUserId
				
				local function _(p2)
					-- upvalues: v1 (upval), CurrentUserId (copy), GetCurrentUserIdFunction (upval), SessionScopedSignal2 (upval)
					if v1 == CurrentUserId then
						v1 = nil
					end
					if GetCurrentUserIdFunction(false) == CurrentUserId then
						SessionScopedSignal2(p2)
					end
				end
				
				AsPromiseFunction(SessionList()):andThen(function(Result)
					-- upvalues: v1 (upval), CurrentUserId (copy), GetCurrentUserIdFunction (upval), SessionScopedSignal2 (upval)
					local Sessions = Result.sessions or {}
					for _, session in Sessions do
						local Roblox = session._meta and session._meta._roblox
						
						if Roblox ~= nil and (Roblox.pinForBuild == true and Roblox.universeId ~= nil) then
							if v1 == CurrentUserId then
								v1 = nil
							end
							if GetCurrentUserIdFunction(false) == CurrentUserId then
								SessionScopedSignal2(false)
							end
							return
						end
					end
					if v1 == CurrentUserId then
						v1 = nil
					end
					if GetCurrentUserIdFunction(false) == CurrentUserId then
						SessionScopedSignal2(true)
					end
				end):catch(function()
					-- upvalues: v1 (upval), CurrentUserId (copy), GetCurrentUserIdFunction (upval), SessionScopedSignal2 (upval)
					if v1 == CurrentUserId then
						v1 = nil
					end
					if GetCurrentUserIdFunction(false) == CurrentUserId then
						SessionScopedSignal2(nil)
					end
				end)
				
				return
			end
		end
	}
end