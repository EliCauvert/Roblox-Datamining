local ContentProvider = game:GetService("ContentProvider")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystemModule.SduiErrors
local SduiLogger = SduiCoreSystemModule.SduiLogger
local SharedFlagsModule = require(Parent.SharedFlags)
local IsRobloxContentUrlModule = require(SduiSharedUtilities.isRobloxContentUrl)

local function _(p1, p2)
	return if type(p1) == "table" then rawget(p1, p2) else nil
end

local _ = function(Callback)
	if type(Callback) == "function" then
		local Success, Result = pcall(Callback, false)
		
		return if Success and type(Result) == "table" then Result.data else nil
	else
		return nil
	end
end

local _ = function(p1, p2)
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

local _ = function(p1): boolean
	local RawValue = if type(p1) == "table" then rawget(p1, "isComponentFilteredSignal") else nil
	local Enabled = nil
	
	if type(RawValue) == "function" then
		local Success, Result = pcall(RawValue, false)
		Enabled = if Success and type(Result) == "table" then Result.data else nil
	else
		Enabled = nil
	end
	return Enabled == true
end

local _ = function(p1): boolean
	return p1.maxImages <= #p1.urls
end

local Callback = nil

local function visitList(List, p1)
	-- upvalues: Callback (ref)
	p1.listDepth += 1
	local v1: number = if p1.listDepth <= 2 then 8 else 4
	local Count = 0
	
	for _, value in List do
		if #p1.urls >= p1.maxImages or v1 <= Count then break end
		if (if type(value) == "table" then rawget(value, "isBlank") else nil) ~= true then
			local CountUrls = #p1.urls
			Callback(value, p1)
			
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
	-- upvalues: Callback (ref), visitList (copy)
	local RawValue = if type(p2) == "table" then rawget(p2, "componentPropNames") else nil
	
	if type(RawValue) ~= "table" then return end
	for _, value in RawValue do
		if #p3.urls >= p3.maxImages then break end
		local PropSignals = p2.propSignals
		local v2 = nil
		
		if PropSignals and PropSignals[value] ~= nil then
			local Callback1 = PropSignals[value]
			
			if type(Callback1) == "function" then
				local Success, Result = pcall(Callback1, false)
				v2 = if Success and type(Result) == "table" then Result.data else nil
			else
				v2 = nil
			end
		else
			local NestedComponentConfigs = p2.nestedComponentConfigs
			
			if NestedComponentConfigs and NestedComponentConfigs[value] ~= nil then
				v2 = NestedComponentConfigs[value]
			else
				local Props = p2.props
				v2 = if Props then Props[value] else nil
			end
		end
		if type(v2) == "table" then
			if (if type(v2) == "table" then rawget(v2, "clientHints") else nil) == nil then
				visitList(v2, p3)
			else
				Callback(v2, p3)
			end
		end
	end
end

Callback = function(p4, p5)
	-- upvalues: IsRobloxContentUrlModule (copy), visitChildren (copy)
	if #p5.urls >= p5.maxImages then return end
	local RawValue = if type(p4) == "table" then rawget(p4, "clientHints") else nil
	
	if type(RawValue) == "table" then
		local RawValue1 = if type(p4) == "table" then rawget(p4, "isComponentFilteredSignal") else nil
		local Enabled = nil
		
		if type(RawValue1) == "function" then
			local Success, Result = pcall(RawValue1, false)
			Enabled = if Success and type(Result) == "table" then Result.data else nil
		else
			Enabled = nil
		end
		if Enabled ~= true then
			if not RawValue.preload_image then
				visitChildren(p4, p5)
				
				return
			end
			local PropSignals = p4.propSignals
			local Image = nil
			
			if PropSignals and PropSignals.image ~= nil then
				local ImageFunction = PropSignals.image
				
				if type(ImageFunction) == "function" then
					local Success1, Result1 = pcall(ImageFunction, false)
					Image = if Success1 and type(Result1) == "table" then Result1.data else nil
				else
					Image = nil
				end
			else
				local NestedComponentConfigs = p4.nestedComponentConfigs
				
				if NestedComponentConfigs and NestedComponentConfigs.image ~= nil then
					Image = NestedComponentConfigs.image
				else
					local Props = p4.props
					Image = if Props then Props.image else nil
				end
			end
			if IsRobloxContentUrlModule(Image) and not p5.seen[Image] then
				p5.seen[Image] = true
				table.insert(p5.urls, Image)
			end
			return
		end
	end
end

local function collectPreloadImageUrls(p4, MaxImages)
	-- upvalues: visitList (copy)
	local config = {
		listDepth = 0,
		urls = {},
		seen = {},
		maxImages = MaxImages
	}
	visitList(p4, config)
	
	return config.urls
end

local _ = function(p4, p5, Name)
	-- upvalues: SduiLogger (copy), SduiErrors (copy)
	SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToProcessClientHints, {
		name = Name,
		parserName = `preload_image.{p4}`,
		message = tostring(p5)
	}, Name)
end

local t = {}

return {
	collectPreloadImageUrls = collectPreloadImageUrls,
	preloadImages = function(p4, Key, Name)
		-- upvalues: SharedFlagsModule (copy), t (copy), collectPreloadImageUrls (copy), SduiLogger (copy), SduiErrors (copy), ContentProvider (copy)
		local FIntHomeThumbnailPrefetchMaxEntries: number = SharedFlagsModule.FIntHomeThumbnailPrefetchMaxEntries
		
		if FIntHomeThumbnailPrefetchMaxEntries > 0 then
			t[Key] = p4
			task.defer(function()
				-- upvalues: t (upval), Key (copy), p4 (copy), collectPreloadImageUrls (upval), FIntHomeThumbnailPrefetchMaxEntries (copy), Name (copy), SduiLogger (upval), SduiErrors (upval), ContentProvider (upval)
				if t[Key] ~= p4 then return end
				t[Key] = nil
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
				
				for _, value in Buffer do
					value:Destroy()
				end
				if not Success1 then
					SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToProcessClientHints, {
						parserName = "preload_image.PreloadAsync",
						name = Name,
						message = tostring(Result1)
					}, Name)
				end
			end)
			
			return
		end
	end
}