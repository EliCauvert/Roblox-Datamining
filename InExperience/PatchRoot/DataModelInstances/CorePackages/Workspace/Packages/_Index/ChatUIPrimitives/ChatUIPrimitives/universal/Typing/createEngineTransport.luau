local TelemetryService = game:GetService("TelemetryService")
local TextChatService = game:GetService("TextChatService")
local FFlagExpChatTypingIndicators = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.SharedFlags).FFlagExpChatTypingIndicators
local ConstantsModule = require(script.Parent.Constants)
local DebugModule = require(script.Parent.Debug)
local _ = require(script.Parent.TypingTypes)
local DefaultClockModule = require(script.Parent.defaultClock)
local config = {
	expChatTypingSetTypingStatusMissing = {
		eventName = "expChatTypingSetTypingStatusMissing",
		description = "The engine transport has no SetTypingStatus member, so sends are disabled for the session.",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 4 }
	},
	expChatTypingSetTypingStatusFailed = {
		eventName = "expChatTypingSetTypingStatusFailed",
		description = "SetTypingStatus threw, so sends are disabled for the session.",
		links = "",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2026, 12, 4 }
	}
}

local function isTypingFlagEnabled()
	-- upvalues: FFlagExpChatTypingIndicators (copy)
	return FFlagExpChatTypingIndicators
end

local function isEngineFeatureEnabled(): boolean
	local Success, Result = pcall(function()
		return game:GetEngineFeature("ExpChatTypingIndicatorEngineChangesEnabled")
	end)
	
	return Success and Result == true
end

local function logCounter(p1)
	-- upvalues: config (copy), TelemetryService (copy)
	local Entry = config[p1]
	
	if Entry then
		pcall(function()
			-- upvalues: TelemetryService (upval), Entry (copy)
			TelemetryService:LogCounter(Entry, { customFields = {} }, 1)
		end)
	end
end

local function _(p1, p2)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), p2 (copy)
		return p1[p2]
	end)
	
	return if Success then Result else nil
end

local _ = function(Signal, p1)
	if Signal ~= nil then
		pcall(function()
			-- upvalues: Signal (copy), p1 (copy)
			Signal:Connect(p1)
		end)
	end
end

local _ = function(p1): boolean
	return p1.Status == Enum.TextChatMessageStatus.Success and p1.IsHistorical ~= true
end

return function(p1)
	-- upvalues: isTypingFlagEnabled (copy), isEngineFeatureEnabled (copy), DebugModule (copy), TextChatService (copy), logCounter (copy), DefaultClockModule (copy), ConstantsModule (copy)
	local IsTypingFlagEnabled = if p1 and p1.isTypingFlagEnabled then p1.isTypingFlagEnabled else isTypingFlagEnabled
	local IsEngineFeatureEnabled = if p1 and p1.isEngineFeatureEnabled then p1.isEngineFeatureEnabled else isEngineFeatureEnabled
	DebugModule.gate("engineTransport", {
		flag = IsTypingFlagEnabled(),
		engineFeature = IsEngineFeatureEnabled()
	})
	
	if IsTypingFlagEnabled() and IsEngineFeatureEnabled() then
		local Service = if p1 and p1.service then p1.service else TextChatService
		local LogCounter = if p1 and p1.logCounter then p1.logCounter else logCounter
		local Clock = if p1 and p1.clock then p1.clock else DefaultClockModule
		local Tbl = {}
		local self = setmetatable({}, { __mode = "k" })
		local self1 = setmetatable({}, { __mode = "k" })
		local v1 = "SetTypingStatus"
		local Success, Result = pcall(function()
			-- upvalues: Service (copy), v1 (copy)
			return Service[v1]
		end)
		local v2 = (if Success then Result else nil) == nil
		local Flag = false
		local Flag1 = false
		
		local function _(Key)
			-- upvalues: self1 (copy), Clock (copy), ConstantsModule (upval), self (copy)
			local SelfEntry = self1[Key]
			
			if SelfEntry and ConstantsModule.CLIENT_LEASE_SECONDS < Clock.now() - SelfEntry then
				self[Key] = nil
				self1[Key] = nil
			end
			return self[Key]
		end
		
		local function emit(Key, p2)
			-- upvalues: self (copy), Tbl (copy)
			if #p2 > 0 then
				self[Key] = p2
			else
				self[Key] = nil
			end
			for i in table.clone(Tbl) do
				i(Key, p2)
			end
		end
		
		local _ = function(p3)
			-- upvalues: Flag (ref), LogCounter (copy)
			Flag = true
			LogCounter(p3)
		end
		
		local function onCoreTypingChanged(Key, List)
			-- upvalues: self1 (copy), Clock (copy), emit (copy)
			if typeof(Key) ~= "Instance" or type(List) ~= "table" then return end
			local List1 = {}
			
			for _, value in ipairs(List) do
				if type(value) == "number" then
					table.insert(List1, value)
				end
			end
			self1[Key] = Clock.now()
			emit(Key, List1)
		end
		
		local function onMessageReceived(TextChatMessage)
			-- upvalues: self1 (copy), Clock (copy), ConstantsModule (upval), self (copy), emit (copy)
			local TextChannel = TextChatMessage.TextChannel
			local TextSource = TextChatMessage.TextSource
			local List = nil
			
			if TextChannel then
				local SelfEntry = self1[TextChannel]
				
				if SelfEntry and ConstantsModule.CLIENT_LEASE_SECONDS < Clock.now() - SelfEntry then
					self[TextChannel] = nil
					self1[TextChannel] = nil
				end
				List = self[TextChannel]
			else
				List = nil
			end
			if not TextChannel or not TextSource or not List or (TextChatMessage.Status ~= Enum.TextChatMessageStatus.Success or TextChatMessage.IsHistorical == true) then return end
			local FoundIndex: number? = table.find(List, TextSource.UserId)
			
			if FoundIndex then
				local Copy = table.clone(List)
				table.remove(Copy, FoundIndex)
				emit(TextChannel, Copy)
			end
		end
		
		return {
			setTyping = function(p3, p4)
				-- upvalues: Flag (ref), v2 (copy), LogCounter (copy), Service (copy)
				if Flag or p3.Parent == nil then return end
				if v2 then
					Flag = true
					LogCounter("expChatTypingSetTypingStatusMissing")
					
					return
				end
				if not pcall(function()
					-- upvalues: Service (upval), p3 (copy), p4 (copy)
					Service:SetTypingStatus(p3, p4)
				end) then
					Flag = true
					LogCounter("expChatTypingSetTypingStatusFailed")
				end
			end,
			onSnapshot = function(Callback: (any, any) -> ())
				-- upvalues: Tbl (copy), self (copy), self1 (copy), Clock (copy), ConstantsModule (upval)
				Tbl[Callback] = true
				
				for i in table.clone(self) do
					local SelfEntry = self1[i]
					
					if SelfEntry and ConstantsModule.CLIENT_LEASE_SECONDS < Clock.now() - SelfEntry then
						self[i] = nil
						self1[i] = nil
					end
					local SelfEntry1 = self[i]
					
					if SelfEntry1 then
						Callback(i, SelfEntry1)
					end
				end
				return function()
					-- upvalues: Tbl (upval), Callback (copy)
					Tbl[Callback] = nil
				end
			end,
			start = function()
				-- upvalues: Flag1 (ref), Service (copy), onCoreTypingChanged (copy), onMessageReceived (copy)
				if Flag1 then return end
				Flag1 = true
				local v3 = "CoreTypingChanged"
				local Success, Result = pcall(function()
					-- upvalues: Service (copy), v3 (copy)
					return Service[v3]
				end)
				local Result1 = if Success then Result else nil
				
				if Result1 ~= nil then
					pcall(function()
						-- upvalues: Result1 (copy), onCoreTypingChanged (copy)
						Result1:Connect(onCoreTypingChanged)
					end)
				end
				local v4 = "CoreMessageReceived"
				local Success1, Result2 = pcall(function()
					-- upvalues: Service (copy), v4 (copy)
					return Service[v4]
				end)
				local Result3 = if Success1 then Result2 else nil
				
				if Result3 ~= nil then
					pcall(function()
						-- upvalues: Result3 (copy), onMessageReceived (copy)
						Result3:Connect(onMessageReceived)
					end)
				end
				local v5 = "MessageReceived"
				local Success2, Result4 = pcall(function()
					-- upvalues: Service (copy), v5 (copy)
					return Service[v5]
				end)
				local Result5 = if Success2 then Result4 else nil
				
				if Result5 ~= nil then
					pcall(function()
						-- upvalues: Result5 (copy), onMessageReceived (copy)
						Result5:Connect(onMessageReceived)
					end)
				end
				pcall(function()
					-- upvalues: Service (upval)
					Service:ChatIsLoaded()
				end)
			end
		}
	else
		return nil
	end
end