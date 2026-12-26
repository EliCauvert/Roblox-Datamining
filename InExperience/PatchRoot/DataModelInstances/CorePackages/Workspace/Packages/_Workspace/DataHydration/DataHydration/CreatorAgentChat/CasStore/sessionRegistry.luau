-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local SignalsUtilsModule = require(Parent.SignalsUtils)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagBuildExperienceGameListLiveHeaderModule = require(script.Parent.Parent.FFlagBuildExperienceGameListLiveHeader)
local CreateChatSessionModule = require(script.Parent.Parent.createChatSession)
local IsEnabled = FFlagDataHydrationAccountReset and require(script.Parent.Parent.experimentOverride).isEnabled()
local _ = require(script.Parent.Parent.ChatSession.sessionDeps)
local _ = require(script.Parent.Parent.types)

local function createAccountRegistry(p1)
	-- upvalues: FFlagBuildExperienceGameListLiveHeaderModule (copy), IsEnabled (copy), CreateChatSessionModule (copy)
	local T = {}
	local Keys = {}
	local Keys1 = {}
	
	local function registerCasSession(Key, Key1)
		-- upvalues: Keys1 (copy), Keys (copy), FFlagBuildExperienceGameListLiveHeaderModule (upval), p1 (copy)
		if typeof(Key1) ~= "string" or Key1 == "" then return end
		local Key2 = Keys1[Key]
		
		if Key2 ~= nil and Key2 ~= Key1 and Keys[Key2] == Key then
			Keys[Key2] = nil
		end
		local Key3 = Keys[Key1]
		
		if Key3 ~= nil and Key3 ~= Key then
			Keys1[Key3] = nil
		end
		Keys[Key1] = Key
		Keys1[Key] = Key1
		
		if FFlagBuildExperienceGameListLiveHeaderModule and p1.onCasSessionRegistered ~= nil then
			p1.onCasSessionRegistered()
		end
	end
	
	local function projectKey(p2, p3, CasSessionId): string --[[ Line: 59 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: IsEnabled (upval)
		return if typeof(CasSessionId) == "string" and CasSessionId ~= "" and (IsEnabled or p2 == nil or p3 == nil) then `session:{CasSessionId}` elseif p2 == nil or p3 == nil then "anonymous" else `{p2}:{p3}`
	end
	
	return {
		getSessionForProject = function(p2, p3, Key)
			-- upvalues: IsEnabled (upval), Keys (copy), T (copy), registerCasSession (copy), CreateChatSessionModule (upval), p1 (copy), projectKey (copy)
			local ProjectKeyResult: string = projectKey(p2, p3, Key)
			
			if typeof(Key) == "string" and Key ~= "" then
				local Key1 = Keys[Key]
				
				if Key1 ~= nil and Key1.getCasSessionId() == Key then
					Key1.universeId = p2 or Key1.universeId
					Key1.placeId = p3 or Key1.placeId
					T[ProjectKeyResult] = Key1
					
					if IsEnabled and p2 ~= nil and p3 ~= nil then
						T[if p2 == nil or p3 == nil then "anonymous" else `{p2}:{p3}`] = Key1
					end
					return Key1
				end
			end
			local Entry = T[ProjectKeyResult]
			
			if Entry == nil then
				local Key2 = nil
				local ChatSessionModule = CreateChatSessionModule({
					initialize = p1.initialize,
					sessionNew = p1.sessionNew,
					sessionLoad = p1.sessionLoad,
					sessionPrompt = p1.sessionPrompt,
					ingestSessionHistory = p1.ingestSessionHistory,
					submitToolResult = p1.submitToolResult,
					getActiveTurnHandle = p1.getActiveTurnHandle,
					onCasSessionIdChanged = function(Key)
						-- upvalues: Key2 (ref), registerCasSession (upval)
						if Key2 ~= nil then
							registerCasSession(Key2, Key)
						end
					end
				}, p2, p3, Key)
				Key2 = ChatSessionModule
				T[ProjectKeyResult] = ChatSessionModule
				
				if IsEnabled and p2 ~= nil and p3 ~= nil then
					T[if p2 == nil or p3 == nil then "anonymous" else `{p2}:{p3}`] = ChatSessionModule
				end
				registerCasSession(ChatSessionModule, Key)
				
				return ChatSessionModule
			elseif typeof(Key) == "string" and Key ~= "" then
				Entry.setCasSessionId(Key)
				registerCasSession(Entry, Key)
				
				return Entry
			else
				return Entry
			end
		end,
		registerCasSession = registerCasSession,
		getSessionByCasSessionId = function(CasSessionId)
			-- upvalues: Keys (copy)
			local Key = Keys[CasSessionId]
			
			if Key == nil or Key.getCasSessionId() == CasSessionId then
				return Key
			else
				Keys[CasSessionId] = nil
				
				return nil
			end
		end
	}
end

return {
	createSessionRegistry = function(p4)
		-- upvalues: FFlagDataHydrationAccountReset (copy), createAccountRegistry (copy), SignalsUtilsModule (copy)
		if FFlagDataHydrationAccountReset then
			local SessionScopedSignal = SignalsUtilsModule.createSessionScopedSignal(function()
				-- upvalues: createAccountRegistry (upval), p4 (copy)
				return (createAccountRegistry(p4))
			end)
			
			return {
				getSessionForProject = function(p5, p6, p7)
					-- upvalues: SessionScopedSignal (copy)
					return SessionScopedSignal(false).getSessionForProject(p5, p6, p7)
				end,
				registerCasSession = function(p5, p6)
					-- upvalues: SessionScopedSignal (copy)
					SessionScopedSignal(false).registerCasSession(p5, p6)
				end,
				getSessionByCasSessionId = function(p5)
					-- upvalues: SessionScopedSignal (copy)
					return SessionScopedSignal(false).getSessionByCasSessionId(p5)
				end
			}
		else
			return (createAccountRegistry(p4))
		end
	end
}