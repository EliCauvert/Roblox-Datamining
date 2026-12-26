-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ConstantsModule = require(script.Parent.Constants)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ listeners = {} }, Module))
end

function Module:addListener(p1, p2)
	if not self.listeners[p1] then
		self.listeners[p1] = {}
	end
	table.insert(self.listeners[p1], p2)
end

function Module:removeListener(p1, Value)
	local Listener = self.listeners[p1]
	
	if not Listener then return end
	local FoundIndex: number? = table.find(Listener, Value)
	
	if FoundIndex then
		table.remove(Listener, FoundIndex)
		
		if #Listener == 0 then
			self.listeners[p1] = nil
		end
	end
end

function Module:removeAllListeners()
	table.clear(self.listeners)
end

function Module:emit(p1, ...)
	local Listener = self.listeners[p1]
	
	if not Listener then return end
	for _, Value in table.clone(Listener) do
		pcall(function(...)
			-- upvalues: Value (copy)
			Value(...)
			
			return nil
		end, ...)
	end
end

return {
	jsonDecode = function(Input)
		-- upvalues: HttpService (copy)
		local Success, Result = pcall(function()
			-- upvalues: HttpService (upval), Input (copy)
			return HttpService:JSONDecode(Input)
		end)
		
		return if Success and Result then Result else {}
	end,
	EventEmitter = Module,
	shorten = function(p2): string
		return "..." .. string.sub(tostring(p2), -4)
	end,
	avoidEmitting = function(Object)
		Object.DescendantAdded:Connect(function(Descendant)
			if Descendant:HasTag("RbxDefaultVoiceEmitter") then
				task.defer(function()
					-- upvalues: Descendant (copy)
					Descendant:Destroy()
				end)
			end
		end)
		
		for _, Descendant in Object:GetDescendants() do
			if Descendant:HasTag("RbxDefaultVoiceEmitter") then
				task.defer(function()
					-- upvalues: Descendant (copy)
					Descendant:Destroy()
				end)
			end
		end
	end,
	destroyDefaultEmitter = function(Object)
		-- upvalues: Players (copy)
		local LocalPlayer = Players.LocalPlayer
		
		if not LocalPlayer then return end
		local Character = LocalPlayer.Character
		
		if not Character then return end
		if Object:IsDescendantOf(Character) then
			task.defer(function()
				-- upvalues: Object (copy)
				Object:Destroy()
			end)
		end
	end,
	canFindVoiceChatAudioDeviceInputByTag = function(p2): boolean
		return p2.EnableDefaultVoice == true
	end,
	isVoiceChatAudioDeviceInput = function(Object)
		-- upvalues: ConstantsModule (copy)
		return Object:HasTag(ConstantsModule.VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG)
	end,
	findVoiceChatAudioDeviceInput = function(Object)
		-- upvalues: ConstantsModule (copy)
		for _, AudioDeviceInput in Object:GetChildren() do
			if AudioDeviceInput:IsA("AudioDeviceInput") and AudioDeviceInput:HasTag(ConstantsModule.VOICE_CHAT_AUDIO_DEVICE_INPUT_TAG) then
				return AudioDeviceInput
			end
		end
		return nil
	end,
	bind = function(p2, p3)
		return function(...)
			-- upvalues: p2 (copy), p3 (copy)
			return p2[p3](p2, ...)
		end
	end
}