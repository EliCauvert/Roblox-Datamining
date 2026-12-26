-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.4ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiGameIconPrewarmModule = require(SduiSharedUtilities.SduiGameIconPrewarm)
local _ = require(SduiSharedUtilities.SduiIntegrationTypes)
local FFlagSduiPreloadImageClientHint = require(Parent.SharedFlags).FFlagSduiPreloadImageClientHint
local Data = {
	prewarm_icon = SduiGameIconPrewarmModule.prewarmSmallIcons,
	prewarm_large_icon = SduiGameIconPrewarmModule.prewarmLargeIcons
}

local function collectHintsInTemplateTree(Key, Callback, p1, p2)
	-- upvalues: collectHintsInTemplateTree (copy)
	if type(Key) ~= "table" then return end
	for i, Value in Key do
		if i == "client_hints" and type(Value) == "table" then
			for _, Value1 in Value do
				if type(Value1) == "string" then
					p1[Value1] = true
				end
			end
		else
			if i == "roblox_component" and type(Value) == "string" and Value ~= "" then
				if not p2[Value] then
					p2[Value] = true
					local CallbackResult = Callback(Value)
					
					if CallbackResult ~= nil then
						collectHintsInTemplateTree(CallbackResult, Callback, p1, p2)
					end
				end
			elseif type(Value) == "table" then
				collectHintsInTemplateTree(Value, Callback, p1, p2)
			end
		end
	end
end

local Meta = setmetatable({}, { __mode = "k" })

local function getHintsDeclaredBy(Key, GetTemplateForRobloxComponent)
	-- upvalues: Meta (copy), collectHintsInTemplateTree (copy)
	if Key == nil then
		return {}
	end
	local Entry = Meta[Key]
	
	if Entry == nil then
		local T = {}
		collectHintsInTemplateTree(Key, GetTemplateForRobloxComponent, T, {})
		Meta[Key] = T
		
		return T
	else
		return Entry
	end
end

local function declaresHintWithHandler(p3, p4): boolean
	-- upvalues: getHintsDeclaredBy (copy), Data (copy)
	for i in getHintsDeclaredBy(p3, p4) do
		if Data[i] then
			return true
		end
	end
	return false
end

local function anyTemplateDeclaresHintWithHandler(p5, p6): boolean
	-- upvalues: getHintsDeclaredBy (copy), Data (copy)
	local Flag = nil
	for _, Value in p5.getKnownTemplates() do
		Flag = false
		
		for i in getHintsDeclaredBy(Value, p6) do
			if Data[i] then
				Flag = true
				break
			end
		end
		if Flag then
			return true
		end
	end
	return false
end

local Methods = {
	preload_image = function(p7)
		-- upvalues: SduiSharedUtilities (copy)
		local BuiltConfigs = p7.builtConfigs
		
		if BuiltConfigs ~= nil then
			require(SduiSharedUtilities.SduiImagePreload).preloadImages(BuiltConfigs, p7.configKey, p7.surfaceKey)
		end
	end
}

local function runResponseHandlers(p7, GetTemplateForRobloxComponent)
	-- upvalues: getHintsDeclaredBy (copy), Methods (copy)
	local T = {}
	
	for _, Value in p7.getKnownTemplates() do
		for i in getHintsDeclaredBy(Value, GetTemplateForRobloxComponent) do
			local Method: (any) -> () = Methods[i]
			
			if Method and not T[i] then
				T[i] = true
				Method(p7)
			end
		end
	end
end

local function attributeHintTo(p8, Key, ComponentInputData) --[[ Line: 158 | Recovered 2 calls inlined by the compiler ]]
	local List = p8[Key]
	
	if List == nil then
		List = {}
		p8[Key] = List
	end
	table.insert(List, ComponentInputData)
end

local function attributeHintsInInputData(ComponentInputData, Callback, Tbl, p8)
	-- upvalues: getHintsDeclaredBy (copy), Data (copy), attributeHintsInInputData (copy), attributeHintTo (copy)
	if type(ComponentInputData) ~= "table" then return end
	local Tbl1 = Tbl
	local RobloxComponent = ComponentInputData.roblox_component
	local CallbackResult = if type(RobloxComponent) == "string" and RobloxComponent ~= "" then Callback(RobloxComponent) else nil
	
	if CallbackResult ~= nil then
		for i in getHintsDeclaredBy(CallbackResult, Callback) do
			if Data[i] and not Tbl1[i] then
				if Tbl1 == Tbl then
					Tbl1 = table.clone(Tbl)
				end
				Tbl1[i] = true
				attributeHintTo(p8, i, ComponentInputData)
			end
		end
	end
	for _, Value in ComponentInputData do
		if type(Value) == "table" then
			attributeHintsInInputData(Value, Callback, Tbl1, p8)
		end
	end
end

local function runSubtreeHandlers(p9, Callback)
	-- upvalues: getHintsDeclaredBy (copy), Data (copy), attributeHintsInInputData (copy), attributeHintTo (copy)
	local T = {}
	
	for _, PageEntry in p9.pageEntries do
		local RobloxComponentType = PageEntry.robloxComponentType
		local ComponentInputData = PageEntry.componentInputData
		
		if RobloxComponentType and ComponentInputData then
			local T1 = {}
			local CallbackResult = Callback(RobloxComponentType)
			
			if CallbackResult ~= nil then
				for i in getHintsDeclaredBy(CallbackResult, Callback) do
					if Data[i] then
						T1[i] = true
						attributeHintTo(T, i, ComponentInputData)
					end
				end
			end
			attributeHintsInInputData(ComponentInputData, Callback, T1, T)
		end
	end
	for i, Value in T do
		Data[i](Value)
	end
end

return function(p10)
	-- upvalues: getHintsDeclaredBy (copy), Data (copy), runSubtreeHandlers (copy), FFlagSduiPreloadImageClientHint (copy), runResponseHandlers (copy)
	local GetTemplateForRobloxComponent = p10.getTemplateForRobloxComponent
	
	if GetTemplateForRobloxComponent == nil then return end
	local Flag = false
	local Flag1 = nil
	
	for _, Value in p10.getKnownTemplates() do
		Flag1 = false
		
		for i in getHintsDeclaredBy(Value, GetTemplateForRobloxComponent) do
			if Data[i] then
				Flag1 = true
				break
			end
		end
		if Flag1 then
			Flag = true
			break
		end
	end
	if Flag then
		runSubtreeHandlers(p10, GetTemplateForRobloxComponent)
	end
	if FFlagSduiPreloadImageClientHint then
		runResponseHandlers(p10, GetTemplateForRobloxComponent)
	end
end