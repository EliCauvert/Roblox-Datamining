local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetReducedMotionModule = require(Parent.Adaptivity.Display.getReducedMotion)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local SignalsModule = require(Parent.Signals)

local function _(Text: string): number
	return tonumber(string.match(Text, "^[^_]*_(%d+)_")) or 0
end

local function nodesByKey(p1)
	local List = {}
	local P0 = p1 or {}
	for i in P0 do
		table.insert(List, i)
	end
	table.sort(List, function(Text: string, Text1: string): boolean
		local Number: number = tonumber(string.match(Text, "^[^_]*_(%d+)_")) or 0
		local Number1: number = tonumber(string.match(Text1, "^[^_]*_(%d+)_")) or 0
		
		return if Number == Number1 then Text < Text1 else Number < Number1
	end)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, p1[value])
	end
	return List1
end

return function(p2)
	-- upvalues: GetStoreModule (copy), SignalsModule (copy), nodesByKey (copy), DeclaresFocusModule (copy), GetLocalizationStoreFunction (copy), GetReducedMotionModule (copy)
	local StoreModule = GetStoreModule()
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Signal4, Signal2_3 = SignalsModule.createSignal(false)
	p2.defaultFocus({
		from = function(p3)
			-- upvalues: p2 (copy), nodesByKey (upval)
			local InputsResult = p2.inputs(p3)
			local List = {}
			
			if InputsResult.titleComponent ~= nil then
				table.insert(List, { viewModel = InputsResult.titleComponent })
			end
			if InputsResult.descriptionComponent ~= nil then
				table.insert(List, { viewModel = InputsResult.descriptionComponent })
			end
			for _, value in { InputsResult.content, InputsResult.footer } do
				for _, ViewModel in nodesByKey(value) do
					table.insert(List, { viewModel = ViewModel })
				end
			end
			return List
		end,
		eligible = DeclaresFocusModule
	})
	
	local function _(p4): boolean
		-- upvalues: p2 (copy)
		local CompactHeight: number = p2.inputs(p4).compactHeight
		
		return CompactHeight ~= nil and CompactHeight > 0
	end
	
	local _ = function(p4): boolean
		-- upvalues: p2 (copy)
		local InputsResult = p2.inputs(p4)
		
		return InputsResult.titleComponent ~= nil or InputsResult.descriptionComponent ~= nil
	end
	
	local _ = function(p4): boolean
		-- upvalues: p2 (copy)
		local InputsResult = p2.inputs(p4)
		
		return InputsResult.content ~= nil or InputsResult.footer ~= nil
	end
	
	local function clipViewportHeight(p4): number
		-- upvalues: p2 (copy), StoreModule (copy), Signal (copy)
		local CompactHeight: number = p2.inputs(p4).compactHeight
		
		if CompactHeight == nil or CompactHeight <= 0 then
			return 0
		end
		local v1 = 0
		local InputsResult = p2.inputs(p4)
		
		if InputsResult.titleComponent ~= nil or InputsResult.descriptionComponent ~= nil then
			local InputsResult1 = p2.inputs(p4)
			local HasContent: boolean = InputsResult1.content ~= nil or InputsResult1.footer ~= nil
			v1 = (Signal(p4) or 0) + (if HasContent then p2.inputs(p4).sectionGap or StoreModule.getTokens(p4).Gap.Large else 0)
		end
		return (math.max(0, p2.inputs(p4).compactHeight - v1 - (StoreModule.getTokens(p4).Size.Size_1000 + (p2.inputs(p4).sectionGap or StoreModule.getTokens(p4).Gap.Large))))
	end
	
	local function isMeasured(p4): boolean
		-- upvalues: p2 (copy), Signal (copy), Signal1 (copy)
		local CompactHeight: number = p2.inputs(p4).compactHeight
		local Inverted = not (CompactHeight ~= nil and CompactHeight > 0)
		repeat
			if Inverted then break end
			local InputsResult = p2.inputs(p4)
			
			if InputsResult.titleComponent ~= nil or InputsResult.descriptionComponent ~= nil then
				Inverted = false
				
				if Signal(p4) == nil then break end
			end
			local InputsResult1 = p2.inputs(p4)
			Inverted = not (InputsResult1.content ~= nil or InputsResult1.footer ~= nil) or Signal1(p4) ~= nil
		until true
		return Inverted
	end
	
	local _ = function(p4): boolean
		-- upvalues: clipViewportHeight (copy), p2 (copy), isMeasured (copy), Signal1 (copy)
		local ClipViewportHeightResult: number = clipViewportHeight(p4)
		local CompactHeight: number = p2.inputs(p4).compactHeight
		
		return CompactHeight ~= nil and CompactHeight > 0 and (isMeasured(p4) and (ClipViewportHeightResult > 0 and ClipViewportHeightResult + 1 < (Signal1(p4) or 0)))
	end
	
	local _ = function(p4): boolean
		-- upvalues: p2 (copy), Signal3 (copy), isMeasured (copy)
		local CompactHeight: number = p2.inputs(p4).compactHeight
		local IsCompactHeightAbove: boolean = CompactHeight ~= nil and CompactHeight > 0
		
		if IsCompactHeightAbove then
			local InputsResult = p2.inputs(p4)
			IsCompactHeightAbove = if InputsResult.content == nil then InputsResult.footer ~= nil and (not Signal3(p4) and not isMeasured(p4)) else not Signal3(p4) and not isMeasured(p4)
		end
		return IsCompactHeightAbove
	end
	
	return {
		titleComponent = function(p4)
			-- upvalues: p2 (copy)
			return p2.inputs(p4).titleComponent
		end,
		descriptionComponent = function(p4)
			-- upvalues: p2 (copy)
			return p2.inputs(p4).descriptionComponent
		end,
		content = function(p4)
			-- upvalues: p2 (copy)
			return p2.inputs(p4).content
		end,
		footer = function(p4)
			-- upvalues: p2 (copy)
			return p2.inputs(p4).footer
		end,
		compactHeight = function(p4)
			-- upvalues: p2 (copy)
			return p2.inputs(p4).compactHeight
		end,
		headerGap = function(p4)
			-- upvalues: p2 (copy), StoreModule (copy)
			return p2.inputs(p4).headerGap or StoreModule.getTokens(p4).Gap.Small
		end,
		sectionGap = function(p4)
			-- upvalues: p2 (copy), StoreModule (copy)
			return p2.inputs(p4).sectionGap or StoreModule.getTokens(p4).Gap.Large
		end,
		backgroundStyle = function(p4)
			-- upvalues: p2 (copy)
			return p2.inputs(p4).backgroundStyle
		end,
		layoutOrder = function(p4)
			-- upvalues: p2 (copy)
			return p2.inputs(p4).layoutOrder
		end,
		testId = function(p4)
			-- upvalues: p2 (copy)
			return p2.inputs(p4).testId
		end,
		expandButtonText = GetLocalizationStoreFunction().getText("CommonUI.Controls.Action.ShowMore"),
		isCompact = function(p4): boolean
			-- upvalues: clipViewportHeight (copy), p2 (copy), isMeasured (copy), Signal1 (copy), Signal3 (copy)
			local ClipViewportHeightResult: number = clipViewportHeight(p4)
			local CompactHeight: number = p2.inputs(p4).compactHeight
			
			return CompactHeight ~= nil and (CompactHeight > 0 and (isMeasured(p4) and (ClipViewportHeightResult > 0 and (Signal1(p4) or 0) > ClipViewportHeightResult + 1))) and not Signal3(p4)
		end,
		shouldReserveCompactHeight = function(p4): boolean
			-- upvalues: p2 (copy), Signal3 (copy), isMeasured (copy), clipViewportHeight (copy), Signal1 (copy)
			local CompactHeight: number = p2.inputs(p4).compactHeight
			local IsCompactHeightAbove: boolean = CompactHeight ~= nil and CompactHeight > 0
			
			if IsCompactHeightAbove then
				local InputsResult = p2.inputs(p4)
				IsCompactHeightAbove = (InputsResult.content ~= nil or InputsResult.footer ~= nil) and (not Signal3(p4) and not isMeasured(p4))
			end
			if not IsCompactHeightAbove then
				local ClipViewportHeightResult: number = clipViewportHeight(p4)
				local CompactHeight1: number = p2.inputs(p4).compactHeight
				IsCompactHeightAbove = CompactHeight1 ~= nil and (if CompactHeight1 > 0 then isMeasured(p4) and (ClipViewportHeightResult > 0 and (Signal1(p4) or 0) > ClipViewportHeightResult + 1) and not Signal3(p4) else CompactHeight1 > 0 and not Signal3(p4))
			end
			return IsCompactHeightAbove
		end,
		useCompactViewport = function(p4): boolean
			-- upvalues: p2 (copy), Signal3 (copy), isMeasured (copy), clipViewportHeight (copy), Signal1 (copy), Signal4 (copy)
			local CompactHeight: number = p2.inputs(p4).compactHeight
			local IsCompactHeightAbove: boolean = CompactHeight ~= nil and CompactHeight > 0
			
			if IsCompactHeightAbove then
				local InputsResult = p2.inputs(p4)
				IsCompactHeightAbove = (InputsResult.content ~= nil or InputsResult.footer ~= nil) and (not Signal3(p4) and not isMeasured(p4))
			end
			if not IsCompactHeightAbove then
				local ClipViewportHeightResult: number = clipViewportHeight(p4)
				local CompactHeight1: number = p2.inputs(p4).compactHeight
				IsCompactHeightAbove = CompactHeight1 ~= nil and CompactHeight1 > 0 and (isMeasured(p4) and (ClipViewportHeightResult > 0 and (Signal1(p4) or 0) > ClipViewportHeightResult + 1)) and not Signal3(p4)
				
				if not IsCompactHeightAbove then
					local ClipViewportHeightResult1: number = clipViewportHeight(p4)
					local CompactHeight2: number = p2.inputs(p4).compactHeight
					IsCompactHeightAbove = CompactHeight2 ~= nil and (if CompactHeight2 > 0 then isMeasured(p4) and (ClipViewportHeightResult1 > 0 and (Signal1(p4) or 0) > ClipViewportHeightResult1 + 1) and (Signal3(p4) and not Signal4(p4)) else CompactHeight2 > 0 and (Signal3(p4) and not Signal4(p4)))
				end
			end
			return IsCompactHeightAbove
		end,
		targetViewportHeight = function(p4)
			-- upvalues: Signal3 (copy), Signal1 (copy), p2 (copy), isMeasured (copy), clipViewportHeight (copy), Signal4 (copy)
			if Signal3(p4) then
				return Signal1(p4) or 0
			end
			local CompactHeight: number = p2.inputs(p4).compactHeight
			local IsCompactHeightAbove: boolean = CompactHeight ~= nil and CompactHeight > 0
			
			if IsCompactHeightAbove then
				local InputsResult = p2.inputs(p4)
				IsCompactHeightAbove = (InputsResult.content ~= nil or InputsResult.footer ~= nil) and (not Signal3(p4) and not isMeasured(p4))
			end
			if not IsCompactHeightAbove then
				local ClipViewportHeightResult: number = clipViewportHeight(p4)
				local CompactHeight1: number = p2.inputs(p4).compactHeight
				IsCompactHeightAbove = CompactHeight1 ~= nil and CompactHeight1 > 0 and (isMeasured(p4) and (ClipViewportHeightResult > 0 and (Signal1(p4) or 0) > ClipViewportHeightResult + 1)) and not Signal3(p4)
				
				if not IsCompactHeightAbove then
					local ClipViewportHeightResult1: number = clipViewportHeight(p4)
					local CompactHeight2: number = p2.inputs(p4).compactHeight
					IsCompactHeightAbove = CompactHeight2 ~= nil and (if CompactHeight2 > 0 then isMeasured(p4) and (ClipViewportHeightResult1 > 0 and (Signal1(p4) or 0) > ClipViewportHeightResult1 + 1) and (Signal3(p4) and not Signal4(p4)) else CompactHeight2 > 0 and (Signal3(p4) and not Signal4(p4)))
				end
			end
			return if IsCompactHeightAbove then clipViewportHeight(p4) else 0
		end,
		isExpanding = function(p4): boolean
			-- upvalues: clipViewportHeight (copy), p2 (copy), isMeasured (copy), Signal1 (copy), Signal3 (copy), Signal4 (copy)
			local ClipViewportHeightResult: number = clipViewportHeight(p4)
			local CompactHeight: number = p2.inputs(p4).compactHeight
			
			return CompactHeight ~= nil and (CompactHeight > 0 and (isMeasured(p4) and (ClipViewportHeightResult > 0 and (Signal1(p4) or 0) > ClipViewportHeightResult + 1))) and (Signal3(p4) and not Signal4(p4))
		end,
		isReducedMotion = GetReducedMotionModule(),
		onHeaderHeight = Signal2,
		onContentHeight = Signal2_1,
		onExpand = function()
			-- upvalues: Signal2_2 (copy)
			Signal2_2(true)
		end,
		onExpansionComplete = function()
			-- upvalues: Signal3 (copy), Signal2_3 (copy)
			if Signal3(false) then
				Signal2_3(true)
			end
		end
	}
end