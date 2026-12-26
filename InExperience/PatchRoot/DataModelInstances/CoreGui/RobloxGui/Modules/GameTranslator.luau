-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local TranslatorForPlayer = nil
local LocalPlayer = nil
local LocaleId = nil
local Connection = nil
local BindableEvent = Instance.new("BindableEvent")

local function handlePlayerOrLocaleChanged() --[[ Line: 11 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: LocalPlayer (ref), LocaleId (ref), BindableEvent (copy)
	if LocalPlayer and LocalPlayer.LocaleId ~= LocaleId then
		LocaleId = LocalPlayer.LocaleId
		BindableEvent:Fire(LocaleId)
	end
end

local function reset() --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TranslatorForPlayer (ref), LocalPlayer (ref), Connection (ref)
	TranslatorForPlayer = nil
	LocalPlayer = nil
	
	if Connection then
		Connection:Disconnect()
		Connection = nil
	end
end

local function getTranslator() --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TranslatorForPlayer (ref), LocalPlayer (ref), Players (copy), LocalizationService (copy), LocaleId (ref), BindableEvent (copy), Connection (ref), handlePlayerOrLocaleChanged (copy)
	if not TranslatorForPlayer then
		LocalPlayer = Players.LocalPlayer
		
		if LocalPlayer then
			TranslatorForPlayer = LocalizationService:GetTranslatorForPlayer(LocalPlayer)
			handlePlayerOrLocaleChanged()
			Connection = LocalPlayer:GetPropertyChangedSignal("LocaleId"):Connect(handlePlayerOrLocaleChanged)
		end
	end
	return TranslatorForPlayer
end

local T = {}

local function unregisterGui(Key)
	-- upvalues: T (copy)
	local Entry = T[Key]
	
	if Entry then
		Entry.connection:Disconnect()
		T[Key] = nil
	end
end

local function makeAncestryChangedHandler(p1, p2)
	-- upvalues: T (copy)
	return function(_, _)
		-- upvalues: p1 (copy), p2 (copy), T (upval)
		if game:IsAncestorOf(p1) then
			p2.hasBeenAdded = true
		elseif p2.hasBeenAdded then
			local v1 = T[p1]
			
			if v1 then
				v1.connection:Disconnect()
				T[p1] = nil
				
				return
			end
		end
	end
end

local function updateRegistryInfo(p1, Context, Text) --[[ Line: 64 | Recovered 2 calls inlined by the compiler ]]
	p1.context = Context
	p1.text = Text
end

local function makeRegistryInfo(Key, Context, Text)
	-- upvalues: T (copy)
	local Data = {
		hasBeenAdded = game:IsAncestorOf(Key),
		context = Context,
		text = Text
	}
	Data.connection = Key.AncestryChanged:Connect(function(_, _)
		-- upvalues: Key (copy), Data (copy), T (upval)
		if game:IsAncestorOf(Key) then
			Data.hasBeenAdded = true
		elseif Data.hasBeenAdded then
			local v1 = T[Key]
			
			if v1 then
				v1.connection:Disconnect()
				T[Key] = nil
				
				return
			end
		end
	end)
	
	return Data
end

local function registerGui(Key, Context, p1)
	-- upvalues: T (copy), makeRegistryInfo (copy), updateRegistryInfo (copy)
	if T[Key] == nil then
		T[Key] = makeRegistryInfo(Key, Context, p1)
	else
		local Entry = T[Key]
		updateRegistryInfo(Entry, Context, p1)
	end
end

Players:GetPropertyChangedSignal("LocalPlayer"):Connect(function()
	-- upvalues: TranslatorForPlayer (ref), LocalPlayer (ref), Connection (ref), Players (copy), LocalizationService (copy), LocaleId (ref), BindableEvent (copy), handlePlayerOrLocaleChanged (copy), reset (copy)
	reset()
	if not TranslatorForPlayer then
		LocalPlayer = Players.LocalPlayer
		
		if LocalPlayer then
			TranslatorForPlayer = LocalizationService:GetTranslatorForPlayer(LocalPlayer)
			handlePlayerOrLocaleChanged()
			Connection = LocalPlayer:GetPropertyChangedSignal("LocaleId"):Connect(handlePlayerOrLocaleChanged)
		end
	end
end)
local Module = {
	LocaleChanged = BindableEvent.Event,
	TranslateGameText = function(_, Context, p1)
		-- upvalues: TranslatorForPlayer (ref), LocalPlayer (ref), Players (copy), LocalizationService (copy), LocaleId (ref), BindableEvent (copy), Connection (ref), handlePlayerOrLocaleChanged (copy), getTranslator (copy)
		local Translator = getTranslator()
		
		if Translator then
			return Translator:RobloxOnlyTranslate(Context, p1)
		else
			return p1
		end
	end
}
LocalizationService.AutoTranslateWillRun:Connect(function()
	-- upvalues: T (copy), Module (copy)
	for i, Value in pairs(T) do
		i.Text = Module:TranslateGameText(Value.context, Value.text)
	end
end)

function Module.TranslateAndRegister(p1, Key, Context, p2)
	-- upvalues: T (copy), makeRegistryInfo (copy), updateRegistryInfo (copy)
	Key.Text = p1:TranslateGameText(Context, p2)
	
	if T[Key] == nil then
		T[Key] = makeRegistryInfo(Key, Context, p2)
		
		return p2
	else
		local Entry = T[Key]
		updateRegistryInfo(Entry, Context, p2)
		
		return p2
	end
end

return Module