-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local IXPService = game:GetService("IXPService")
local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local RoactNavigationModule = require(Parent.RoactNavigation)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local Module = {
	ExposureKind = {
		FlagLinked = "FlagLinked",
		BrowserTracker = "BrowserTracker",
		UserLayer = "UserLayer",
		Creator = "Creator"
	}
}
local Methods = { remove = function() end }
local Map = {
	[Module.ExposureKind.FlagLinked] = "LogFlagLinkedUserLayerExposure",
	[Module.ExposureKind.BrowserTracker] = "LogBrowserTrackerLayerExposure",
	[Module.ExposureKind.UserLayer] = "LogUserLayerExposure",
	[Module.ExposureKind.Creator] = "LogCreatorLayerExposure"
}
local IXPService1 = IXPService

local function normalizeLayers(p1) --[[ Line: 119 | Recovered 1 call inlined by the compiler ]]
	return if type(p1) == "string" then { p1 } else p1
end

local function isAnyFlagEnabled(List)
	if List == nil then
		return true
	end
	if type(List) == "boolean" then
		return List
	end
	for _, Value in List do
		if Value then
			return true
		end
	end
	return false
end

local function logExposure(List, Kind)
	-- upvalues: Module (copy), Map (copy), IXPService1 (ref)
	local Kind1 = Kind or Module.ExposureKind.FlagLinked
	
	for _, Value in List do
		local Entry = Map[Kind1]
		local IXPServiceEntry: (any, any) -> () = if Entry then IXPService1[Entry] else nil
		
		if IXPServiceEntry then
			IXPServiceEntry(IXPService1, Value)
		end
	end
end

function Module.createExposureHandler(p1, p2)
	-- upvalues: logExposure (copy), normalizeLayers (copy)
	local NormalizeLayersResult = normalizeLayers(p1)
	local Flags = if p2 then p2.flags else nil
	local Kind = if p2 then p2.kind else nil
	
	return function()
		-- upvalues: Flags (copy), logExposure (upval), NormalizeLayersResult (copy), Kind (copy)
		local Flag = nil
		if Flags == nil then
			Flag = true
		elseif type(Flags) == "boolean" then
			Flag = Flags
		else
			Flag = false
			
			for _, Flag1 in Flags do
				if Flag1 then
					Flag = true
					break
				end
			end
		end
		if Flag then
			logExposure(NormalizeLayersResult, Kind)
		end
	end
end

function Module.useExposureOnFocus(p3, p4)
	-- upvalues: UseNavigationFunction (copy), ReactModule (copy), Module (copy), RoactNavigationModule (copy)
	local UseNavigationResult = UseNavigationFunction()
	local Flags = if p4 then p4.flags else nil
	local Kind = if p4 then p4.kind else nil
	ReactModule.useEffect(function()
		-- upvalues: UseNavigationResult (copy), Flags (copy), Module (upval), p3 (copy), Kind (copy), RoactNavigationModule (upval)
		if UseNavigationResult then
			local Flag = nil
			if Flags == nil then
				Flag = true
			elseif type(Flags) == "boolean" then
				Flag = Flags
			else
				Flag = false
				
				for _, Flag1 in Flags do
					if Flag1 then
						Flag = true
						break
					end
				end
			end
			if Flag then
				local Exposure: () -> () = Module.createExposureHandler(p3, { flags = Flags, kind = Kind })
				local AddListenerResult = UseNavigationResult.addListener(RoactNavigationModule.Events.WillFocus, Exposure)
				
				if UseNavigationResult.isFocused and UseNavigationResult.isFocused() then
					Exposure()
				end
				return function()
					-- upvalues: AddListenerResult (copy)
					AddListenerResult.remove()
				end
			end
		end
		return nil
	end, { UseNavigationResult, p3, Flags, Kind })
end

function Module.registerExposureOnFocus(p5, p6, p7)
	-- upvalues: Methods (copy), RoactNavigationModule (copy), Module (copy)
	if not p5 then
		return Methods
	end
	local Flags = if p7 then p7.flags else nil
	local Flag = nil
	
	if Flags == nil then
		Flag = true
	elseif type(Flags) == "boolean" then
		Flag = Flags
	else
		Flag = false
		
		for _, Flag1 in Flags do
			if Flag1 then
				Flag = true
				break
			end
		end
	end
	if Flag then
		return p5.addListener(RoactNavigationModule.Events.WillFocus, Module.createExposureHandler(p6, p7))
	else
		return Methods
	end
end

function Module.setMocksForTesting(p8)
	-- upvalues: IXPService1 (ref)
	IXPService1 = p8 or IXPService1
end

function Module.restoreDefaultsAfterTesting()
	-- upvalues: IXPService1 (ref), IXPService (copy)
	IXPService1 = IXPService
end

return Module