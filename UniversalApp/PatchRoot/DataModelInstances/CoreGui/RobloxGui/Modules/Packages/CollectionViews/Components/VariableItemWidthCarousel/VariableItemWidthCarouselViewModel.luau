local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local Parent1 = Components.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: Parent1 (copy), GetInputStoreModule (copy), SignalsModule (copy)
	local VariablePagingModule = require(Parent1.variablePaging)
	local CreateItemSourcesModule = require(Parent1.createItemSources)
	local HeaderChildModule = require(Parent1.headerChild)
	local HeaderMenuChildModule = require(Parent1.headerMenuChild)
	local InputStoreModule = GetInputStoreModule()
	
	local function subtitle(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).subtitle
	end
	
	local function forwardActivateHeader(_)
		-- upvalues: p1 (copy)
		local OnActivateHeaderFunction: () -> () = p1.peekInputs().onActivateHeader
		
		if OnActivateHeaderFunction then
			OnActivateHeaderFunction()
		end
	end
	
	local function forwardActivateInfoIcon(p2)
		-- upvalues: p1 (copy)
		local OnActivateInfoIconFunction: (any) -> () = p1.peekInputs().onActivateInfoIcon
		
		if OnActivateInfoIconFunction then
			OnActivateInfoIconFunction(p2)
		end
	end
	
	local function onActivateHeader(p2)
		-- upvalues: p1 (copy), forwardActivateHeader (copy)
		return if p1.inputs(p2).onActivateHeader == nil then nil else forwardActivateHeader
	end
	
	local function _(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).hideHeaderButton
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).scrollButtonsEnabled
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).sideMargin
	end
	
	local function itemPadding(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).itemPadding
	end
	
	local ItemPadding = nil
	local Config = nil
	
	local function itemLayout(p2)
		-- upvalues: p1 (copy), Config (ref), ItemPadding (ref)
		local ItemPadding1 = p1.inputs(p2).itemPadding
		
		if Config == nil or ItemPadding ~= ItemPadding1 then
			ItemPadding = ItemPadding1
			Config = {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, ItemPadding1),
				SortOrder = Enum.SortOrder.LayoutOrder
			}
		end
		return Config
	end
	
	local ItemHeight = nil
	local Config1 = nil
	
	local function canvas(p2)
		-- upvalues: p1 (copy), Config1 (ref), ItemHeight (ref)
		local ItemHeight1 = p1.inputs(p2).itemHeight
		
		if Config1 == nil or ItemHeight ~= ItemHeight1 then
			ItemHeight = ItemHeight1
			Config1 = { size = UDim2.new(0, 0, 0, ItemHeight1) }
		end
		return Config1
	end
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).scrollSpeed
	end
	
	local function hideHeaderButton(p2): boolean
		-- upvalues: p1 (copy), InputStoreModule (copy)
		return p1.inputs(p2).items.count < 1 or (p1.inputs(p2).hideHeaderButton == true or InputStoreModule.getPreferredInput(p2) == "Directional")
	end
	
	local function scrollButtonsEnabled(p2)
		-- upvalues: p1 (copy), InputStoreModule (copy)
		return p1.inputs(p2).scrollButtonsEnabled == true and (InputStoreModule.getUsesSpatialLayout(p2) or InputStoreModule.getShowsHoverControls(p2) and InputStoreModule.getPreferredInput(p2) ~= "Directional")
	end
	
	local ItemInputs = p1.peekInputs().itemInputs
	local ItemSourcesModule = CreateItemSourcesModule(p1, {
		items = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).items
		end,
		identity = function(p2, p3)
			-- upvalues: p1 (copy)
			return p1.peekInputs().itemIdentity(p2, p3)
		end,
		definition = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).itemDefinition
		end,
		inputs = if ItemInputs == nil then nil else function(p2, p3)
			-- upvalues: p1 (copy), ItemInputs (copy)
			return (p1.peekInputs().itemInputs or ItemInputs)(p2, p3)
		end
	})
	
	local function readItemWidths()
		-- upvalues: p1 (copy)
		local CalculateItemWidthFunction = p1.peekInputs().calculateItemWidth
		local config = { [0] = 0 }
		
		for i = 1, p1.inputs(false).items.count do
			config[i] = CalculateItemWidthFunction(i)
		end
		return config
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local config = {
		frame = nil,
		itemCount = 0,
		itemPadding = 0,
		scrollSpeed = nil,
		readItemWidths = readItemWidths
	}
	local VariablePagingModuleResult = VariablePagingModule(function()
		-- upvalues: config (copy), Signal (copy), p1 (copy)
		config.frame = Signal(false)
		config.itemCount = p1.inputs(false).items.count
		config.itemPadding = p1.inputs(false).itemPadding
		config.scrollSpeed = p1.inputs(false).scrollSpeed
		
		return config
	end)
	p1.whileAttached(function(p2)
		-- upvalues: Signal (copy), VariablePagingModuleResult (copy)
		p2.effect(function(p3)
			-- upvalues: Signal (upval), VariablePagingModuleResult (upval)
			Signal(p3)
			VariablePagingModuleResult.updateEnabled()
		end)
	end)
	
	local function tooltipInfoText(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).tooltipInfoText
	end
	
	local HeaderChildModuleResult = HeaderChildModule(p1, {
		title = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).title
		end,
		hideHeaderButton = hideHeaderButton,
		subtitle = subtitle,
		infoText = tooltipInfoText,
		onActivateInfoIcon = function(p2)
			-- upvalues: p1 (copy), forwardActivateInfoIcon (copy)
			return if p1.inputs(p2).onActivateInfoIcon == nil then nil else forwardActivateInfoIcon
		end,
		onActivateSubtitle = function()
			return nil
		end,
		onActivateHeader = onActivateHeader
	})
	
	return {
		LayoutOrder = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).layoutOrder
		end,
		Position = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).position
		end,
		containerRef = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).containerRef
		end,
		testId = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).testId
		end,
		subtitle = subtitle,
		tooltipInfoText = tooltipInfoText,
		header = HeaderChildModuleResult,
		headerMenu = HeaderMenuChildModule(p1, p1.inputs, subtitle, HeaderChildModuleResult),
		headerContentPadding = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).headerContentPadding
		end,
		itemHeight = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).itemHeight
		end,
		itemPadding = itemPadding,
		itemLayout = itemLayout,
		canvas = canvas,
		sideMargin = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).sideMargin or 0
		end,
		hasHeaderAction = function(p2): boolean
			-- upvalues: p1 (copy), forwardActivateHeader (copy)
			return (if p1.inputs(p2).onActivateHeader == nil then nil else forwardActivateHeader) ~= nil
		end,
		hideHeaderButton = hideHeaderButton,
		itemViewModels = ItemSourcesModule.itemViewModels,
		itemRecords = ItemSourcesModule.itemRecords,
		scrollButtonsEnabled = scrollButtonsEnabled,
		isLeftEnabled = VariablePagingModuleResult.isLeftEnabled,
		isRightEnabled = VariablePagingModuleResult.isRightEnabled,
		onScrollingFrameChanged = function(Current)
			-- upvalues: p1 (copy), Signal2 (copy)
			p1.peekInputs().scrollingFrameRef.current = Current
			Signal2(Current)
			local OnScrollingFrameRefCallbackFunction: (any) -> () = p1.peekInputs().onScrollingFrameRefCallback
			
			if OnScrollingFrameRefCallbackFunction then
				OnScrollingFrameRefCallbackFunction(Current)
			end
		end,
		onCanvasPositionChanged = function(ScrollFrame)
			-- upvalues: VariablePagingModuleResult (copy), p1 (copy)
			VariablePagingModuleResult.updateEnabled()
			local OnCanvasPositionChangedFunction: (any) -> () = p1.peekInputs().onCanvasPositionChanged
			
			if OnCanvasPositionChangedFunction then
				OnCanvasPositionChangedFunction(ScrollFrame.CanvasPosition)
			end
		end,
		onAbsoluteWindowSizeChanged = function(_)
			-- upvalues: VariablePagingModuleResult (copy)
			VariablePagingModuleResult.updateEnabled()
		end,
		onActivateHeader = function()
			-- upvalues: p1 (copy), forwardActivateHeader (copy)
			local ForwardActivateHeader: () -> () = if p1.inputs(false).onActivateHeader == nil then nil else forwardActivateHeader
			
			if ForwardActivateHeader then
				ForwardActivateHeader()
			end
		end,
		onActivateInfoIcon = forwardActivateInfoIcon,
		onScrollLeft = VariablePagingModuleResult.scrollLeft,
		onScrollRight = VariablePagingModuleResult.scrollRight
	}
end