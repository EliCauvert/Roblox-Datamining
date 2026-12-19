local ImpressionsConstantsModule = require(script:FindFirstAncestor("ImpressionsDev").Parent.Parent.Impressions.ImpressionsConstants)
local CollectionService = game:GetService("CollectionService")

local function keysOf(SentResult, p1)
	local List = {}
	
	for i = p1, #SentResult do
		local SentResultEntry = SentResult[i]
		
		for _, index in SentResultEntry.indexes do
			table.insert(List, `{SentResultEntry.surface}#{index}`)
		end
	end
	return List
end

local function duplicatesOf(List)
	local t = {}
	local List1 = {}
	
	for _, value in List do
		if t[value] then
			table.insert(List1, value)
		end
		t[value] = true
	end
	return List1
end

local function isMidpointOnScreen(Frame: Frame): boolean
	if Frame.AbsoluteSize.X <= 0 or Frame.AbsoluteSize.Y <= 0 then
		return false
	end
	local NewAbsolutePosition = Frame.AbsolutePosition + Frame.AbsoluteSize / 2
	local ScreenGui = Frame:FindFirstAncestorWhichIsA("ScreenGui")
	
	if ScreenGui == nil or NewAbsolutePosition.X <= 0 or NewAbsolutePosition.Y <= 0 or ScreenGui.AbsoluteSize.X <= NewAbsolutePosition.X or ScreenGui.AbsoluteSize.Y <= NewAbsolutePosition.Y then
		return false
	end
	local Parent = Frame
	while Parent ~= nil do
		if Parent:IsA("GuiObject") then
			local Frame1 = Parent
			
			if not Frame1.Visible then
				return false
			end
			if Frame1 ~= Frame and Frame1.ClipsDescendants then
				local AbsolutePosition = Frame1.AbsolutePosition
				local NewAbsolutePosition1 = AbsolutePosition + Frame1.AbsoluteSize
				
				if NewAbsolutePosition.X <= AbsolutePosition.X or NewAbsolutePosition.Y <= AbsolutePosition.Y or NewAbsolutePosition1.X <= NewAbsolutePosition.X or NewAbsolutePosition1.Y <= NewAbsolutePosition.Y then
					return false
				end
			end
		elseif Parent:IsA("LayerCollector") and not Parent.Enabled then
			return false
		end
		Parent = Parent.Parent
	end
	return true
end

local function unsentOnScreenOf(SentResult)
	-- upvalues: keysOf (copy), CollectionService (copy), ImpressionsConstantsModule (copy), isMidpointOnScreen (copy)
	local t = {}
	local Segments = {}
	
	for _, value in keysOf(SentResult, 1) do
		t[value] = true
	end
	for _, value1 in SentResult do
		local FoundAt: number? = string.find(value1.surface, "#", 1, true)
		
		if FoundAt ~= nil then
			Segments[value1.surface] = string.sub(value1.surface, FoundAt + 1)
		end
	end
	local List = {}
	
	for i, segment in Segments do
		for _, Gui in CollectionService:GetTagged(segment) do
			local Attribute = Gui:GetAttribute(ImpressionsConstantsModule.ItemIndex)
			
			if Gui:IsA("GuiObject") and typeof(Attribute) == "number" and isMidpointOnScreen(Gui) then
				local Text: string = `{i}#{Attribute}`
				
				if not t[Text] then
					table.insert(List, Text)
				end
			end
		end
	end
	table.sort(List)
	
	return List
end

return function(p2, p3, Callback)
	-- upvalues: keysOf (copy), duplicatesOf (copy), ImpressionsConstantsModule (copy), unsentOnScreenOf (copy)
	local DescribeFunction: (any, any) -> () = p2.describe
	local ExpectFunction = p2.expect
	local ItFunction = p2.it
	local Page = p3.page
	assert(Page ~= nil, `{p3.package}.{p3.component}: pageContract needs a page fixture`)
	assert(Callback ~= nil, `{p3.package}.{p3.component}: pageContract needs the page mount (the generated suite passes the app's mount)`)
	DescribeFunction(`{p3.package}.{p3.component} impressions contract over {Page}`, function()
		-- upvalues: p3 (copy), ItFunction (copy), Callback (copy), keysOf (upval), ExpectFunction (copy), duplicatesOf (upval), ImpressionsConstantsModule (upval), unsentOnScreenOf (upval)
		for _, mode in p3.modes do
			ItFunction(`{mode}: sends every visible item once after layout, never twice`, function()
				-- upvalues: Callback (upval), mode (copy), keysOf (upval), ExpectFunction (upval), duplicatesOf (upval), ImpressionsConstantsModule (upval), unsentOnScreenOf (upval)
				local CallbackResult = Callback(mode)
				local KeysOfResult = keysOf(CallbackResult.sent(), 1)
				ExpectFunction(#KeysOfResult > 0).toBe(true)
				ExpectFunction((duplicatesOf(KeysOfResult))).toEqual({})
				local NewClockTime = os.clock() + ImpressionsConstantsModule.SCAN_INTERVAL_SEC
				while os.clock() < NewClockTime do
					task.wait()
				end
				ExpectFunction((unsentOnScreenOf(CallbackResult.sent()))).toEqual({})
			end)
			
			if p3.dataVersion ~= "static" then
				ItFunction(`{mode}: a data swap sends the visible items again, each once`, function()
					-- upvalues: Callback (upval), mode (copy), keysOf (upval), ExpectFunction (upval), duplicatesOf (upval)
					local CallbackResult = Callback(mode)
					local Count = #CallbackResult.sent()
					CallbackResult.swapData()
					local KeysOfResult = keysOf(CallbackResult.sent(), Count + 1)
					ExpectFunction((duplicatesOf(KeysOfResult))).toEqual({})
					ExpectFunction(#KeysOfResult > 0).toBe(true)
				end)
			end
		end
	end)
end