-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.9ms ]]

local ContentProvider = game:GetService("ContentProvider")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local SharedFlagsModule = require(Parent.SharedFlags)
local IsRobloxContentUrlModule = require(SduiSharedUtilities.isRobloxContentUrl)

local function peek(p1, p2) --[[ Line: 50 | Recovered 6 calls inlined by the compiler ]]
	return if type(p1) == "table" then rawget(p1, p2) else nil
end

local function readSignal(Callback) --[[ Line: 54 | Recovered 4 calls inlined by the compiler ]]
	if type(Callback) == "function" then
		local Success, Result = pcall(Callback, false)
		
		return if Success and type(Result) == "table" then Result.data else nil
	else
		return nil
	end
end

local function readProp(p1, p2)
	local PropSignals = p1.propSignals
	
	if PropSignals and PropSignals[p2] ~= nil then
		local Callback = PropSignals[p2]
		
		if type(Callback) == "function" then
			local Success, Result = pcall(Callback, false)
			
			return if Success and type(Result) == "table" then Result.data else nil
		else
			return nil
		end
	else
		local NestedComponentConfigs = p1.nestedComponentConfigs
		
		if NestedComponentConfigs and NestedComponentConfigs[p2] ~= nil then
			return NestedComponentConfigs[p2]
		else
			local Props = p1.props
			
			return if Props then Props[p2] else nil
		end
	end
end

local function isHidden(p1): boolean
	-- upvalues: readSignal (copy), peek (copy)
	local IsComponentFilteredSignal = peek(p1, "isComponentFilteredSignal")
	local Signal = readSignal(IsComponentFilteredSignal)
	return Signal == true
end

local function isFull(p1): boolean --[[ Line: 83 | Recovered 3 calls inlined by the compiler ]]
	return p1.maxImages <= #p1.urls
end

local Callback = nil

local function visitList(List, p1)
	-- upvalues: Callback (ref), isFull (copy), peek (copy)
	p1.listDepth += 1
	local A: number = if p1.listDepth <= 2 then 8 else 4
	local Count = 0
	
	for _, Value in List do
		if isFull(p1) or A <= Count then break end
		if peek(Value, "isBlank") ~= true then
			local CountUrls = #p1.urls
			Callback(Value, p1)
			
			if CountUrls < #p1.urls then
				Count = 0
			else
				Count += 1
			end
		end
	end
	p1.listDepth -= 1
end

local function visitChildren(p2, p3)
	-- upvalues: Callback (ref), visitList (copy), readSignal (copy), peek (copy), isFull (copy)
	local ComponentPropNames = peek(p2, "componentPropNames")
	
	if type(ComponentPropNames) ~= "table" then return end
	for _, ComponentPropName in ComponentPropNames do
		if isFull(p3) then break end
		local PropSignals = p2.propSignals
		local Signal = nil
		
		if PropSignals and PropSignals[ComponentPropName] ~= nil then
			local PropSignal = PropSignals[ComponentPropName]
			Signal = readSignal(PropSignal)
		else
			local NestedComponentConfigs = p2.nestedComponentConfigs
			
			if NestedComponentConfigs and NestedComponentConfigs[ComponentPropName] ~= nil then
				Signal = NestedComponentConfigs[ComponentPropName]
			else
				local Props = p2.props
				Signal = if Props then Props[ComponentPropName] else nil
			end
		end
		if type(Signal) == "table" then
			if peek(Signal, "clientHints") == nil then
				visitList(Signal, p3)
			else
				Callback(Signal, p3)
			end
		end
	end
end

Callback = function(p4, p5)
	-- upvalues: IsRobloxContentUrlModule (copy), visitChildren (copy), readSignal (copy), isFull (copy), peek (copy)
	if isFull(p5) then return end
	local ClientHints = peek(p4, "clientHints")
	
	if type(ClientHints) == "table" then
		local IsComponentFilteredSignal = peek(p4, "isComponentFilteredSignal")
		local Signal = readSignal(IsComponentFilteredSignal)
		if Signal ~= true then
			if not ClientHints.preload_image then
				visitChildren(p4, p5)
				
				return
			end
			local PropSignals = p4.propSignals
			local Signal1 = nil
			
			if PropSignals and PropSignals.image ~= nil then
				local Image = PropSignals.image
				Signal1 = readSignal(Image)
			else
				local NestedComponentConfigs = p4.nestedComponentConfigs
				
				if NestedComponentConfigs and NestedComponentConfigs.image ~= nil then
					Signal1 = NestedComponentConfigs.image
				else
					local Props = p4.props
					Signal1 = if Props then Props.image else nil
				end
			end
			if IsRobloxContentUrlModule(Signal1) and not p5.seen[Signal1] then
				p5.seen[Signal1] = true
				table.insert(p5.urls, Signal1)
			end
		end
	end
end

local function collectPreloadImageUrls(p4, MaxImages)
	-- upvalues: visitList (copy)
	local Data = {
		listDepth = 0,
		urls = {},
		seen = {},
		maxImages = MaxImages
	}
	visitList(p4, Data)
	
	return Data.urls
end

local function reportFailure(p4, p5, Name)
	-- upvalues: SduiLogger (copy), SduiErrors (copy)
	SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToProcessClientHints, {
		name = Name,
		parserName = `preload_image.{p4}`,
		message = tostring(p5)
	}, Name)
end

local T = {}

return {
	collectPreloadImageUrls = collectPreloadImageUrls,
	preloadImages = function(p4, Key, Name)
		-- upvalues: SharedFlagsModule (copy), T (copy), collectPreloadImageUrls (copy), SduiLogger (copy), SduiErrors (copy), ContentProvider (copy)
		local FIntHomeThumbnailPrefetchMaxEntries: number = SharedFlagsModule.FIntHomeThumbnailPrefetchMaxEntries
		
		if not (FIntHomeThumbnailPrefetchMaxEntries <= 0) then
			T[Key] = p4
			task.defer(function()
				-- upvalues: T (upval), Key (copy), p4 (copy), collectPreloadImageUrls (upval), FIntHomeThumbnailPrefetchMaxEntries (copy), Name (copy), SduiLogger (upval), SduiErrors (upval), ContentProvider (upval)
				if T[Key] ~= p4 then return end
				T[Key] = nil
				local Success, Result = pcall(collectPreloadImageUrls, p4, FIntHomeThumbnailPrefetchMaxEntries)
				
				if not Success then
					SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToProcessClientHints, {
						parserName = "preload_image.collectUrls",
						name = Name,
						message = tostring(Result)
					}, Name)
					
					return
				end
				if #Result == 0 then return end
				local Buffer = table.create(#Result)
				
				for i, Image in Result do
					local Image1 = Instance.new("ImageLabel")
					Image1.Image = Image
					Buffer[i] = Image1
				end
				local Success1, Result1 = pcall(function()
					-- upvalues: ContentProvider (upval), Buffer (copy)
					ContentProvider:PreloadAsync(Buffer)
				end)
				
				for _, Value in Buffer do
					Value:Destroy()
				end
				if not Success1 then
					SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToProcessClientHints, {
						parserName = "preload_image.PreloadAsync",
						name = Name,
						message = tostring(Result1)
					}, Name)
				end
			end)
		end
	end
}