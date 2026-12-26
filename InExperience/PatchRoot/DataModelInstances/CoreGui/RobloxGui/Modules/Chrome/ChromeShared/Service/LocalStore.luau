-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.1ms ]]

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ConstantsModule = require(script:FindFirstAncestor("ChromeShared").Unibar.Constants)
local InGameMenuStateStorageKeyEngineFeature = game:GetEngineFeature("InGameMenuStateStorageKey")
local T = nil
local Flag = false
local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end
local Text = "player_" .. tostring(if LocalPlayer then LocalPlayer.UserId else 0)

local function initStore()
	-- upvalues: T (ref), Text (copy)
	if T.LocalPlayer == nil then
		T.LocalPlayer = {}
	end
	if T.LocalPlayer[Text] == nil then
		T.LocalPlayer[Text] = {}
	end
	if T.AnyPlayer == nil then
		T.AnyPlayer = {}
	end
end

local function localPlayerSelector(p1) --[[ Line: 37 | Recovered 7 calls inlined by the compiler ]]
	-- upvalues: Text (copy)
	return if p1 and p1.LocalPlayer and p1.LocalPlayer[Text] then p1.LocalPlayer[Text] else p1
end

local function anyPlayerSelector(p1) --[[ Line: 44 | Recovered 2 calls inlined by the compiler ]]
	return if p1 and p1.AnyPlayer then p1.AnyPlayer else p1
end

local function loadStore()
	-- upvalues: InGameMenuStateStorageKeyEngineFeature (copy), AppStorageService (copy), Flag (ref), HttpService (copy), T (ref), initStore (copy)
	if not InGameMenuStateStorageKeyEngineFeature then return end
	local Success, Result = pcall(function()
		-- upvalues: AppStorageService (upval)
		return AppStorageService:GetItem("InGameMenuState")
	end)
	
	if Success then
		Flag = true
		
		if #Result > 0 then
			local Success1, Result1 = pcall(function()
				-- upvalues: HttpService (upval), Result (copy)
				return HttpService:JSONDecode(Result)
			end)
			T = if Success1 then Result1 else {}
		else
			T = {}
		end
		initStore()
	end
end

local function saveStore()
	-- upvalues: InGameMenuStateStorageKeyEngineFeature (copy), Flag (ref), HttpService (copy), T (ref), AppStorageService (copy)
	if not InGameMenuStateStorageKeyEngineFeature then return end
	if Flag then
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), T (upval)
			return HttpService:JSONEncode(T)
		end)
		
		if Success then
			local Success1, Result1 = pcall(function()
				-- upvalues: AppStorageService (upval), Result (copy)
				AppStorageService:SetItem("InGameMenuState", Result)
				AppStorageService:Flush()
			end)
			
			if not Success1 then
				print(Result1)
				error("Failed to write JSON to AppStorageService", 0)
			end
		else
			error("Failed to encode JSON", 0)
		end
	end
end

local function deepCopy(List)
	-- upvalues: deepCopy (copy)
	if type(List) ~= "table" then
		return List
	end
	local T = {}
	
	for i, Value in pairs(List) do
		T[i] = deepCopy(Value)
	end
	return T
end

local function store(Key, p1, Callback)
	-- upvalues: Flag (ref), loadStore (copy), T (ref), deepCopy (copy), saveStore (copy)
	if not Flag then
		loadStore()
	end
	if Flag then
		local CallbackResult = Callback and Callback(T) or T
		local CallbackResultEntry = CallbackResult[Key]
		CallbackResult[Key] = deepCopy(p1)
		
		if CallbackResultEntry ~= CallbackResult[Key] then
			saveStore()
		end
	end
end

local function load(p1, Callback)
	-- upvalues: Flag (ref), loadStore (copy), T (ref), deepCopy (copy)
	if not Flag then
		loadStore()
	end
	if Flag then
		local CallbackResult = Callback and Callback(T) or T
		
		if CallbackResult then
			return (deepCopy(CallbackResult[p1]))
		end
	end
	return nil
end

return {
	isEnabled = function()
		-- upvalues: InGameMenuStateStorageKeyEngineFeature (copy)
		return InGameMenuStateStorageKeyEngineFeature
	end,
	storeForLocalPlayer = function(Key, p1)
		-- upvalues: localPlayerSelector (copy), Flag (ref), loadStore (copy), T (ref), Text (copy), deepCopy (copy), saveStore (copy)
		if not Flag then
			loadStore()
		end
		if Flag then
			local LocalPlayerSelectorResult = nil
			if localPlayerSelector then
				local T1 = T
				LocalPlayerSelectorResult = localPlayerSelector(T1) or T
			else
				LocalPlayerSelectorResult = T
			end
			local LocalPlayerSelectorResultEntry = LocalPlayerSelectorResult[Key]
			LocalPlayerSelectorResult[Key] = deepCopy(p1)
			
			if LocalPlayerSelectorResultEntry ~= LocalPlayerSelectorResult[Key] then
				saveStore()
			end
		end
	end,
	loadForLocalPlayer = function(p1)
		-- upvalues: localPlayerSelector (copy), Flag (ref), loadStore (copy), T (ref), Text (copy), deepCopy (copy)
		if not Flag then
			loadStore()
		end
		if Flag then
			local LocalPlayerSelectorResult = nil
			if localPlayerSelector then
				local T1 = T
				LocalPlayerSelectorResult = localPlayerSelector(T1) or T
			else
				LocalPlayerSelectorResult = T
			end
			if LocalPlayerSelectorResult then
				return (deepCopy(LocalPlayerSelectorResult[p1]))
			end
		end
		return nil
	end,
	storeForAnyPlayer = function(Key, p1)
		-- upvalues: anyPlayerSelector (copy), Flag (ref), loadStore (copy), T (ref), deepCopy (copy), saveStore (copy)
		if not Flag then
			loadStore()
		end
		if Flag then
			local AnyPlayerSelectorResult = nil
			if anyPlayerSelector then
				local T1 = T
				AnyPlayerSelectorResult = anyPlayerSelector(T1) or T
			else
				AnyPlayerSelectorResult = T
			end
			local AnyPlayerSelectorResultEntry = AnyPlayerSelectorResult[Key]
			AnyPlayerSelectorResult[Key] = deepCopy(p1)
			
			if AnyPlayerSelectorResultEntry ~= AnyPlayerSelectorResult[Key] then
				saveStore()
			end
		end
	end,
	loadForAnyPlayer = function(p1)
		-- upvalues: anyPlayerSelector (copy), Flag (ref), loadStore (copy), T (ref), deepCopy (copy)
		if not Flag then
			loadStore()
		end
		if Flag then
			local AnyPlayerSelectorResult = nil
			if anyPlayerSelector then
				local T1 = T
				AnyPlayerSelectorResult = anyPlayerSelector(T1) or T
			else
				AnyPlayerSelectorResult = T
			end
			if AnyPlayerSelectorResult then
				return (deepCopy(AnyPlayerSelectorResult[p1]))
			end
		end
		return nil
	end,
	clearCache = function()
		-- upvalues: Flag (ref), T (ref)
		Flag = false
		T = nil
	end,
	getValue = function(p1)
		-- upvalues: localPlayerSelector (copy), Flag (ref), loadStore (copy), T (ref), Text (copy), deepCopy (copy)
		if not Flag then
			loadStore()
		end
		if Flag then
			local LocalPlayerSelectorResult = nil
			if localPlayerSelector then
				local T1 = T
				LocalPlayerSelectorResult = localPlayerSelector(T1) or T
			else
				LocalPlayerSelectorResult = T
			end
			if LocalPlayerSelectorResult then
				return (deepCopy(LocalPlayerSelectorResult[p1]))
			end
		end
		return nil
	end,
	getUniversesExposedTo = function(p1)
		-- upvalues: localPlayerSelector (copy), Flag (ref), loadStore (copy), T (ref), Text (copy), deepCopy (copy)
		if not Flag then
			loadStore()
		end
		local Flag1 = false
		local v1 = nil
		
		if Flag then
			local LocalPlayerSelectorResult = nil
			if localPlayerSelector then
				local T1 = T
				LocalPlayerSelectorResult = localPlayerSelector(T1) or T
			else
				LocalPlayerSelectorResult = T
			end
			if LocalPlayerSelectorResult then
				v1 = deepCopy(LocalPlayerSelectorResult[p1])
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			v1 = nil
		end
		return if v1 then v1 else {}
	end,
	getNumUniversesExposedTo = function(p1): number
		-- upvalues: localPlayerSelector (copy), Flag (ref), loadStore (copy), T (ref), Text (copy), deepCopy (copy)
		if not Flag then
			loadStore()
		end
		local Flag1 = false
		local v1 = nil
		
		if Flag then
			local LocalPlayerSelectorResult = nil
			if localPlayerSelector then
				local T1 = T
				LocalPlayerSelectorResult = localPlayerSelector(T1) or T
			else
				LocalPlayerSelectorResult = T
			end
			if LocalPlayerSelectorResult then
				v1 = deepCopy(LocalPlayerSelectorResult[p1])
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			v1 = nil
		end
		return #(if v1 then v1 else {})
	end,
	addUniverseToExposureList = function(Key, Value)
		-- upvalues: localPlayerSelector (copy), Flag (ref), loadStore (copy), T (ref), Text (copy), deepCopy (copy), ConstantsModule (copy), saveStore (copy)
		if not Flag then
			loadStore()
		end
		local Flag1 = false
		local v1 = nil
		
		if Flag then
			local LocalPlayerSelectorResult = nil
			if localPlayerSelector then
				local T1 = T
				LocalPlayerSelectorResult = localPlayerSelector(T1) or T
			else
				LocalPlayerSelectorResult = T
			end
			if LocalPlayerSelectorResult then
				v1 = deepCopy(LocalPlayerSelectorResult[Key])
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			v1 = nil
		end
		local T2 = if v1 then v1 else {}
		
		if not table.find(T2, Value) and #T2 < ConstantsModule.MAX_NUM_UNIVERSES_SHOWN then
			table.insert(T2, Value)
			
			if not Flag then
				loadStore()
			end
			if Flag then
				local LocalPlayerSelectorResult = nil
				if localPlayerSelector then
					local T3 = T
					LocalPlayerSelectorResult = localPlayerSelector(T3) or T
				else
					LocalPlayerSelectorResult = T
				end
				local LocalPlayerSelectorResultEntry = LocalPlayerSelectorResult[Key]
				LocalPlayerSelectorResult[Key] = deepCopy(T2)
				
				if LocalPlayerSelectorResultEntry ~= LocalPlayerSelectorResult[Key] then
					saveStore()
				end
			end
		end
	end
}