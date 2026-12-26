-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.7ms ]]

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local CentralOverlayModule = require(Parent.CentralOverlay)
local NotificationsUpsellModule = require(Parent.NotificationsUpsell)
local PromiseModule = require(Parent.Promise)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local SharedFlagsModule = require(Parent.SharedFlags)
local FetchPromptsModule = require(script.Parent.fetchPrompts)
local PromptsEntryPointModule = require(script.Parent.PromptsEntryPoint)
local PromptStyleModule = require(script.Parent.PromptStyle)
local GetEntryPointSurfaceConfigModule = require(script.Parent.PromptsHandler.getEntryPointSurfaceConfig)
local CentralOverlayType = RobloxAppEnumsModule.CentralOverlayType
local SetCentralOverlayFunction = CentralOverlayModule.Actions.SetCentralOverlay
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilitiesModule.SduiLoadTimer
local FFlagPromptsImpressionUsesTitle = SharedFlagsModule.FFlagPromptsImpressionUsesTitle
local FFlagSduiAllowNoConfigsBuilt = SharedFlagsModule.FFlagSduiAllowNoConfigsBuilt
local FetchPromptsActionTimeoutMs = game:DefineFastInt("FetchPromptsActionTimeoutMs", 2000)
local Map = {
	[PromptsEntryPointModule.AppEventRsvpGoing] = PromptsEntryPointModule.AppEventRsvpGoing
}
local Module = {
	_buildPushPermissionClientAttributes = function()
		-- upvalues: NotificationsUpsellModule (copy)
		return NotificationsUpsellModule.PushPermissionClientAttributes.build()
	end
}

local function reportInvalidParam(p1, Message, PropName) --[[ Line: 70 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: SduiErrorType (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = "FetchPrompts",
		message = Message,
		propName = PropName
	}, p1.appPage)
end

local function readClientAttributes(ClientAttributes)
	if ClientAttributes == nil then
		return {}
	end
	if typeof(ClientAttributes) ~= "table" then
		return nil
	end
	local T = {}
	
	for i, ClientAttribute in ClientAttributes do
		local ValueType = typeof(ClientAttribute)
		
		if typeof(i) ~= "string" or ValueType ~= "string" and ValueType ~= "number" and ValueType ~= "boolean" then
			return nil
		end
		T[i] = tostring(ClientAttribute)
	end
	return T
end

local function getAttributes(p1, p2)
	-- upvalues: PromiseModule (copy), Module (copy)
	if p2 then
		return Module._buildPushPermissionClientAttributes():andThen(function(Result)
			-- upvalues: p1 (copy)
			if next(Result) == nil then
				return nil
			end
			local Copy = table.clone(p1)
			
			for i, Value in Result do
				Copy[i] = Value
			end
			return Copy
		end)
	else
		return PromiseModule.resolve(p1)
	end
end

local function findStoredEntry(ConfigKey, ModalId)
	-- upvalues: GetSduiApiStoreFunction (copy)
	local DataResult = GetSduiApiStoreFunction().getData(ConfigKey).data(false)
	
	if DataResult == nil then
		return nil
	end
	for _, Value in DataResult do
		if typeof(Value) == "table" and Value.identifier == ModalId then
			return Value
		end
	end
	return nil
end

local function isPromptModalOpen(p3, p4): boolean
	-- upvalues: CentralOverlayType (copy)
	local IsConfigKeyMatch = false
	p3.dependencies.dispatch(function(p5)
		-- upvalues: IsConfigKeyMatch (ref), CentralOverlayType (upval), p4 (copy)
		local CentralOverlay = p5:getState().CentralOverlay
		IsConfigKeyMatch = CentralOverlay ~= nil and (CentralOverlay.OverlayType == CentralOverlayType.SduiPromptModal and (CentralOverlay.Arguments ~= nil and CentralOverlay.Arguments.configKey == p4))
	end)
	
	return IsConfigKeyMatch
end

local function openModalIfNoOverlay(p3, p4): boolean
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy)
	local Enabled = false
	p3.dependencies.dispatch(function(p5)
		-- upvalues: SetCentralOverlayFunction (upval), CentralOverlayType (upval), p4 (copy), Enabled (ref)
		local CentralOverlay = p5:getState().CentralOverlay
		
		if CentralOverlay == nil or CentralOverlay.OverlayType == nil then
			p5:dispatch(SetCentralOverlayFunction(CentralOverlayType.SduiPromptModal, p4))
			Enabled = true
		end
	end)
	
	return Enabled
end

local function fetchAndOpen(EntryPoint, p3, Tbl, IsIncludePushPermissionClientAttributes, p4)
	-- upvalues: PromiseModule (copy), Module (copy), FetchPromptsModule (copy), FFlagSduiAllowNoConfigsBuilt (copy), SduiLoadTimer (copy), PromptStyleModule (copy), findStoredEntry (copy), FFlagPromptsImpressionUsesTitle (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy), SduiErrorType (copy), FetchPromptsActionTimeoutMs (copy)
	local ConfigKey = p3.configKey
	local ResolveResult = if IsIncludePushPermissionClientAttributes then Module._buildPushPermissionClientAttributes():andThen(function(Result)
		-- upvalues: Tbl (copy)
		if next(Result) == nil then
			return nil
		end
		local Copy = table.clone(Tbl)
		
		for i, Value in Result do
			Copy[i] = Value
		end
		return Copy
	end) else PromiseModule.resolve(Tbl)
	
	return PromiseModule.race({
		ResolveResult:andThen(function(Result)
			-- upvalues: FetchPromptsModule (upval), EntryPoint (copy), p3 (copy), ConfigKey (copy), FFlagSduiAllowNoConfigsBuilt (upval), SduiLoadTimer (upval), PromptStyleModule (upval), PromiseModule (upval), findStoredEntry (upval), p4 (copy), FFlagPromptsImpressionUsesTitle (upval), SetCentralOverlayFunction (upval), CentralOverlayType (upval)
			if Result == nil then
				return false
			else
				local Identifier = nil
				
				return FetchPromptsModule({
					clearOnEmptyResponse = true,
					replaceOnFetch = nil,
					entryPoint = EntryPoint,
					surfaceKey = p3.surfaceKey,
					configKey = ConfigKey,
					allowNoConfigsBuilt = if FFlagSduiAllowNoConfigsBuilt then true else nil,
					loadTimer = SduiLoadTimer.createLoadTimer(ConfigKey),
					clientAttributes = Result,
					promptStyles = { PromptStyleModule.Modal }
				}, true, function(List)
					-- upvalues: PromptStyleModule (upval), Identifier (ref)
					for _, Value in List do
						if Value.category == PromptStyleModule.Modal and Value.identifier ~= nil then
							Identifier = Value.identifier
							break
						end
					end
				end):andThen(function()
					-- upvalues: Identifier (ref), PromiseModule (upval), findStoredEntry (upval), ConfigKey (upval), p4 (upval), p3 (upval), FFlagPromptsImpressionUsesTitle (upval), SetCentralOverlayFunction (upval), CentralOverlayType (upval)
					local ModalId = Identifier
					
					if ModalId == nil then
						return false
					else
						return PromiseModule.new(function(Callback)
							task.defer(Callback)
						end):andThen(function(): boolean
							-- upvalues: findStoredEntry (upval), ConfigKey (upval), ModalId (copy), p4 (upval), p3 (upval), FFlagPromptsImpressionUsesTitle (upval), SetCentralOverlayFunction (upval), CentralOverlayType (upval)
							local StoredEntry = findStoredEntry(ConfigKey, ModalId)
							
							if StoredEntry == nil or StoredEntry.robloxComponentType == nil or StoredEntry.config == nil or StoredEntry.title == nil then
								return false
							else
								local Data = {
									configKey = ConfigKey,
									appPage = p4.appPage or p3.appPage,
									modalId = ModalId,
									modalType = if FFlagPromptsImpressionUsesTitle then StoredEntry.title else StoredEntry.robloxComponentType
								}
								local Enabled = false
								p4.dependencies.dispatch(function(p5)
									-- upvalues: SetCentralOverlayFunction (upval), CentralOverlayType (upval), Data (copy), Enabled (ref)
									local CentralOverlay = p5:getState().CentralOverlay
									
									if CentralOverlay == nil or CentralOverlay.OverlayType == nil then
										p5:dispatch(SetCentralOverlayFunction(CentralOverlayType.SduiPromptModal, Data))
										Enabled = true
									end
								end)
								
								return Enabled
							end
						end)
					end
				end)
			end
		end):catch(function(Err): boolean
			-- upvalues: p4 (copy), SduiErrorType (upval)
			p4.dependencies.logger.reportError(SduiErrorType.ActionNetworkRequestFailed, {
				name = "FetchPrompts",
				message = `Prompts request failed: {tostring(Err)}`
			}, p4.appPage)
			
			return false
		end),
		PromiseModule.new(function(p5, _, Callback: (any) -> ())
			-- upvalues: FetchPromptsActionTimeoutMs (upval)
			local DelayedThread = task.delay(FetchPromptsActionTimeoutMs / 1000, p5, false)
			Callback(function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end)
		end)
	})
end

function Module.handler(p5, _, p6)
	-- upvalues: SduiErrorType (copy), Map (copy), GetEntryPointSurfaceConfigModule (copy), readClientAttributes (copy), GetSduiApiStoreFunction (copy), CentralOverlayType (copy), fetchAndOpen (copy), reportInvalidParam (copy)
	local ActionParams = p5 and p5.actionParams or nil
	
	if ActionParams == nil then
		reportInvalidParam(p6, "Missing actionParams", nil)
		
		return
	end
	assert(ActionParams, "actionParams must exist")
	local OnSettledFunction: (any) -> () = ActionParams.onSettled
	
	local function settle(Result) --[[ Line: 244 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: OnSettledFunction (copy)
		if typeof(OnSettledFunction) == "function" then
			OnSettledFunction(Result)
		end
	end
	
	local EntryPoint = ActionParams.entryPoint
	local Entry = if typeof(EntryPoint) == "string" then Map[EntryPoint] else nil
	
	if Entry == nil then
		p6.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
			name = "FetchPrompts",
			propName = "entryPoint",
			message = `Invalid entryPoint: {tostring(EntryPoint)}`
		}, p6.appPage)
		settle(false)
	else
		local Success, Result = pcall(GetEntryPointSurfaceConfigModule, Entry)
		
		if Success then
			local ClientAttributes = readClientAttributes(ActionParams.clientAttributes)
			
			if ClientAttributes == nil then
				reportInvalidParam(p6, "Invalid clientAttributes", "clientAttributes")
				settle(false)
				return
			elseif GetSduiApiStoreFunction().isInFlight(Result.configKey) then
				return
			end
			local ConfigKey = Result.configKey
			local IsConfigKeyMatch = false
			p6.dependencies.dispatch(function(p7)
				-- upvalues: IsConfigKeyMatch (ref), CentralOverlayType (upval), ConfigKey (copy)
				local CentralOverlay = p7:getState().CentralOverlay
				IsConfigKeyMatch = CentralOverlay ~= nil and (CentralOverlay.OverlayType == CentralOverlayType.SduiPromptModal and (CentralOverlay.Arguments ~= nil and CentralOverlay.Arguments.configKey == ConfigKey))
			end)
			
			if not IsConfigKeyMatch then
				fetchAndOpen(Entry, Result, ClientAttributes, ActionParams.includePushPermissionClientAttributes == true, p6):andThen(settle)
				
				return
			end
		else
			p6.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				name = "FetchPrompts",
				propName = "entryPoint",
				message = `No surface config for entryPoint: {Entry}`
			}, p6.appPage)
			settle(false)
		end
	end
end

return Module