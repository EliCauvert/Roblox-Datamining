local Parent = script:FindFirstAncestor("SduiPage").Parent
local GetClientHintsFunction = require(Parent.SduiBuilder.getClientHints).getClientHints
local SduiPageClientHintTemplateScans = require(Parent.Host.hostScoped)("SduiPage.clientHintTemplateScans", function(_)
	return {
		hintsByTemplate = setmetatable({}, { __mode = "k" }),
		dispose = function() end
	}
end)

local function collectHintsInTemplateTree(Key, Callback, p1, p2)
	-- upvalues: collectHintsInTemplateTree (copy)
	if type(Key) ~= "table" then return end
	for i, value in Key do
		if i == "client_hints" and type(value) == "table" then
			for _, value1 in value do
				if type(value1) == "string" then
					p1[value1] = true
				end
			end
		else
			if i == "roblox_component" and type(value) == "string" and value ~= "" then
				local v1 = p2[value]
				local CallbackResult = nil
				
				if not v1 then
					p2[value] = true
					CallbackResult = Callback(value)
					v1 = CallbackResult == nil
				end
				if not v1 then
					collectHintsInTemplateTree(CallbackResult, Callback, p1, p2)
				end
			elseif type(value) == "table" then
				collectHintsInTemplateTree(value, Callback, p1, p2)
			end
		end
	end
end

local function getHintsDeclaredBy(Key, GetTemplateForRobloxComponent)
	-- upvalues: SduiPageClientHintTemplateScans (copy), collectHintsInTemplateTree (copy)
	local HintsByTemplate = SduiPageClientHintTemplateScans.get().hintsByTemplate
	local HintsByTemplateEntry = HintsByTemplate[Key]
	
	if HintsByTemplateEntry == nil then
		local t = {}
		collectHintsInTemplateTree(Key, GetTemplateForRobloxComponent, t, {})
		HintsByTemplate[Key] = t
		
		return t
	else
		return HintsByTemplateEntry
	end
end

local function anyTemplateDeclaresHandledHint(p3, GetTemplateForRobloxComponent, Callback): boolean
	-- upvalues: getHintsDeclaredBy (copy)
	for _, value in p3.getKnownTemplates() do
		for i in getHintsDeclaredBy(value, GetTemplateForRobloxComponent) do
			if Callback(i) then
				return true
			end
		end
	end
	return false
end

local function _(p4, Key, p5)
	local List = p4[Key]
	
	if List == nil then
		List = {}
		p4[Key] = List
	end
	table.insert(List, p5)
end

local function attributeHintsInInputData(ComponentInputData, Callback, Callback1, Tbl, p4)
	-- upvalues: getHintsDeclaredBy (copy), attributeHintsInInputData (copy)
	if type(ComponentInputData) ~= "table" then return end
	local Tbl1 = Tbl
	local RobloxComponent = ComponentInputData.roblox_component
	local CallbackResult = if type(RobloxComponent) == "string" and RobloxComponent ~= "" then Callback(RobloxComponent) else nil
	
	if CallbackResult ~= nil then
		for i in getHintsDeclaredBy(CallbackResult, Callback) do
			if Callback1(i) and not Tbl1[i] then
				if Tbl1 == Tbl then
					Tbl1 = table.clone(Tbl)
				end
				Tbl1[i] = true
				local List = p4[i]
				
				if List == nil then
					List = {}
					p4[i] = List
				end
				table.insert(List, ComponentInputData)
			end
		end
	end
	for _, value in ComponentInputData do
		if type(value) == "table" then
			attributeHintsInInputData(value, Callback, Callback1, Tbl1, p4)
		end
	end
end

local function collectIds(List1, IdKey, p5, List)
	-- upvalues: collectIds (copy)
	if type(List1) ~= "table" then return end
	for i, value in List1 do
		if i == IdKey and (type(value) == "string" or type(value) == "number") then
			local Text = tostring(value)
			
			if not p5[Text] then
				p5[Text] = true
				table.insert(List, Text)
			end
		elseif type(value) == "table" then
			collectIds(value, IdKey, p5, List)
		end
	end
end

return function(p6)
	-- upvalues: GetClientHintsFunction (copy), anyTemplateDeclaresHandledHint (copy), getHintsDeclaredBy (copy), attributeHintsInInputData (copy), collectIds (copy)
	local GetTemplateForRobloxComponentFunction = p6.getTemplateForRobloxComponent
	local ClientHints = GetClientHintsFunction()
	
	local function isHandled(p7): boolean
		-- upvalues: ClientHints (copy)
		return ClientHints.get(p7) ~= nil
	end
	
	if not anyTemplateDeclaresHandledHint(p6, GetTemplateForRobloxComponentFunction, isHandled) then return end
	local t = {}
	
	for _, pageEntry in p6.pageEntries do
		local ComponentInputData = pageEntry.componentInputData
		
		if pageEntry.robloxComponentType ~= nil and ComponentInputData ~= nil then
			local t1 = {}
			local TemplateForRobloxComponent = GetTemplateForRobloxComponentFunction(pageEntry.robloxComponentType)
			
			if TemplateForRobloxComponent ~= nil then
				for i in getHintsDeclaredBy(TemplateForRobloxComponent, GetTemplateForRobloxComponentFunction) do
					if ClientHints.get(i) ~= nil then
						t1[i] = true
						local List = t[i]
						
						if List == nil then
							List = {}
							t[i] = List
						end
						table.insert(List, ComponentInputData)
					end
				end
			end
			attributeHintsInInputData(ComponentInputData, GetTemplateForRobloxComponentFunction, isHandled, t1, t)
		end
	end
	for i1, value in t do
		local GetResult = ClientHints.get(i1)
		
		if GetResult ~= nil then
			local t2 = {}
			local t3 = {}
			
			for _, value1 in value do
				collectIds(value1, GetResult.idKey, t2, t3)
			end
			if #t3 > 0 then
				GetResult.fetchMany(t3)
			end
		end
	end
end