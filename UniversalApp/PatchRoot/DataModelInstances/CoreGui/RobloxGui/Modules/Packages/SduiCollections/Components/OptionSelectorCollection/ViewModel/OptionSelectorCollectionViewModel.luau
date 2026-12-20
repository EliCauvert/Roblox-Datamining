local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local SduiComponentTypeModule = require(Parent.SduiBuilder.Generated.SduiComponentType)
local DeclaresFocusModule = require(Parent.PageRuntime.declaresFocus)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local SignalsModule = require(Parent.Signals)
local OptionSelectorCarouselPropsModule = require(Components.OptionSelectorCollection.ViewModel.optionSelectorCarouselProps)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType
local Items = {}

return function(p1)
	-- upvalues: Components (copy), Parent (copy), SignalsModule (copy), SduiErrorType (copy), SduiComponentTypeModule (copy), Items (copy), GetStoreModule (copy), OptionSelectorCarouselPropsModule (copy), DeclaresFocusModule (copy)
	local Definition = require(Components.SduiVariableItemWidthCarousel).definition
	local Definition1 = require(Parent.SduiSharedContent.Components.PlaceholderWrapper).definition
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).sduiContext
	end
	
	local function v12(p2, p3, p4)
		-- upvalues: p1 (copy)
		local OnOptionActivatedFunction = p1.peekInputs().onOptionActivated
		
		return if OnOptionActivatedFunction then OnOptionActivatedFunction(p2, p3, p4) else nil
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy), v12 (copy)
		return if p1.inputs(p2).onOptionActivated == nil then nil else v12
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).optionItemConfigs
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).optionsData
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).collectionComponent
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).placeholderTransitionDurationSeconds
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).placeholderCollectionComponent
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).index
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).selectionOrderBase
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).startRow
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).inherited
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	local _ = function(p2)
		-- upvalues: Signal (copy), p1 (copy)
		return Signal(p2) or p1.inputs(p2).selectedOption
	end
	
	local Count = 0
	local v1 = nil
	local Flag = false
	p1.whileAttached(function(p2)
		-- upvalues: p1 (copy), Flag (ref), v1 (ref), Signal2 (copy)
		p2.effectOnChange(function(p3)
			-- upvalues: p1 (upval)
			return p1.inputs(p3).selectedOption
		end, function(p3)
			-- upvalues: Flag (upval), v1 (upval), Signal2 (upval)
			if Flag and p3 == v1 then
				return nil
			else
				Flag = true
				v1 = p3
				Signal2(nil)
				
				return nil
			end
		end)
	end)
	
	local function onOptionActivated(SelectedOption)
		-- upvalues: p1 (copy), SduiErrorType (upval), SduiComponentTypeModule (upval), Signal (copy), v12 (copy), Signal2 (copy), Count (ref)
		local SduiContext = p1.inputs(false).sduiContext
		
		if typeof(SelectedOption) ~= "string" or SelectedOption == "" then
			SduiContext.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "optionId",
				name = SduiComponentTypeModule.OptionSelectorCollection,
				message = `Invalid or missing option id: {SelectedOption}`
			}, SduiContext.appPage)
			
			return
		end
		if (Signal(false) or p1.inputs(false).selectedOption) == SelectedOption then return end
		local Callback = if p1.inputs(false).onOptionActivated == nil then nil else v12
		local CallbackResult = if Callback then Callback(nil, nil, { selectedOption = SelectedOption }) else nil
		
		if CallbackResult == nil then return end
		Signal2(SelectedOption)
		Count += 1
		local Count1: number = Count
		
		if typeof(CallbackResult) == "table" and typeof(CallbackResult.finally) == "function" then
			CallbackResult:finally(function()
				-- upvalues: Count (upval), Count1 (copy), Signal2 (upval)
				if Count == Count1 then
					Signal2(nil)
				end
			end):catch(function() end)
			
			return
		else
			SduiContext.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "onOptionActivated did not return a refresh promise",
				propName = "onOptionActivated",
				name = SduiComponentTypeModule.OptionSelectorCollection
			}, SduiContext.appPage)
			Signal2(nil)
		end
	end
	
	local function optionSelector(p2)
		-- upvalues: p1 (copy), Signal (copy), SduiErrorType (upval), SduiComponentTypeModule (upval), Items (upval), onOptionActivated (copy)
		local OptionItemConfigs = p1.inputs(p2).optionItemConfigs
		local OptionsData = p1.inputs(p2).optionsData
		local SignalResult = Signal(p2) or p1.inputs(p2).selectedOption
		
		if not OptionItemConfigs or not OptionsData then
			local OptionsData1: string = if OptionItemConfigs then "optionsData" else "optionItemConfigs"
			local SduiContext = p1.inputs(p2).sduiContext
			SduiContext.dependencies.logger.reportError(SduiErrorType.InvalidProps, {
				componentType = SduiComponentTypeModule.OptionSelectorCollection,
				message = `Missing {OptionsData1} prop`,
				propName = OptionsData1
			}, SduiContext.appPage)
			
			return { items = Items, tags = {} }
		end
		local Items1 = {}
		local Tags = {}
		
		for i, optionItemConfig in OptionItemConfigs do
			local Options = OptionsData[i]
			local Id = if Options then Options.id else nil
			local AnchorTag = if Options then Options.anchorTag else nil
			Tags[i] = if AnchorTag == "" then nil else AnchorTag
			local Copy = table.clone(optionItemConfig)
			local Copy1 = table.clone(optionItemConfig.props or {})
			Copy1.isChecked = Id ~= nil and Id == SignalResult
			
			function Copy1.onActivated()
				-- upvalues: onOptionActivated (upval), Id (copy)
				onOptionActivated(Id)
			end
			
			Copy.props = Copy1
			table.insert(Items1, Copy)
		end
		return { items = Items1, tags = Tags }
	end
	
	local function title(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).title
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).headerComponent
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).itemHeight
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).itemPadding
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).scrollButtonsEnabled
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).optionImpressionEventName
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).skipOptionItemImpressionsLog
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).analyticsContext
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).componentConfig
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).debugName
	end
	
	local _ = function(p3)
		-- upvalues: p1 (copy)
		return p1.inputs(p3).paddingBetweenOptionSelectorAndCollection
	end
	
	local StoreModule = GetStoreModule()
	
	local _ = function(p3)
		-- upvalues: StoreModule (copy)
		return StoreModule.getTokens(p3).Size.Size_400
	end
	
	local Child = p1.createChild(Definition, function(p3)
		-- upvalues: optionSelector (copy), OptionSelectorCarouselPropsModule (upval), p1 (copy)
		local OptionSelectorResult = optionSelector(p3)
		
		return OptionSelectorCarouselPropsModule({
			sduiContext = p1.inputs(p3).sduiContext,
			analyticsContext = p1.inputs(p3).analyticsContext,
			componentConfig = p1.inputs(p3).componentConfig,
			debugName = p1.inputs(p3).debugName,
			index = p1.inputs(p3).index,
			selectionOrderBase = p1.inputs(p3).selectionOrderBase,
			startRow = p1.inputs(p3).startRow,
			inherited = p1.inputs(p3).inherited
		}, OptionSelectorResult.items, OptionSelectorResult.tags, {
			title = p1.inputs(p3).title,
			headerComponent = p1.inputs(p3).headerComponent,
			itemHeight = p1.inputs(p3).itemHeight,
			itemPadding = p1.inputs(p3).itemPadding,
			scrollButtonsEnabled = p1.inputs(p3).scrollButtonsEnabled,
			optionImpressionEventName = p1.inputs(p3).optionImpressionEventName,
			skipOptionItemImpressionsLog = p1.inputs(p3).skipOptionItemImpressionsLog
		})
	end)
	local Child1 = p1.createChild(Definition1, function(p3)
		-- upvalues: Signal (copy), p1 (copy)
		return {
			layoutOrder = 2,
			mountRealDuringPlaceholder = false,
			isPlaceholder = Signal(p3) ~= nil,
			transitionDurationSeconds = p1.inputs(p3).placeholderTransitionDurationSeconds,
			real = p1.inputs(p3).collectionComponent,
			placeholder = p1.inputs(p3).placeholderCollectionComponent
		}
	end)
	p1.defaultFocus({
		from = SignalsModule.createComputed(function(p3)
			-- upvalues: Child (copy), Child1 (copy)
			local List = {}
			
			for _, value in { Child, Child1 } do
				local ViewModel = value(p3)
				
				if ViewModel ~= nil then
					table.insert(List, { viewModel = ViewModel })
				end
			end
			return List
		end),
		eligible = DeclaresFocusModule
	})
	
	return {
		layoutOrder = function(p4)
			-- upvalues: p1 (copy)
			return p1.inputs(p4).layoutOrder
		end,
		paddingBetweenOptionSelectorAndCollection = function(p4)
			-- upvalues: p1 (copy), StoreModule (copy)
			return p1.inputs(p4).paddingBetweenOptionSelectorAndCollection or StoreModule.getTokens(p4).Size.Size_400
		end,
		title = title,
		optionRow = Child,
		placeholderWrapper = Child1,
		getCollection = function(p4)
			-- upvalues: Signal (copy), p1 (copy)
			return if Signal(p4) == nil then p1.inputs(p4).collectionComponent else p1.inputs(p4).placeholderCollectionComponent
		end
	}
end