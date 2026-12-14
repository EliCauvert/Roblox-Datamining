local UserInputService = game:GetService("UserInputService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local LocalizationStringsModule = require(BuildExperience.LocalizationStrings)
local UseClosableFocusRootModule = require(BuildExperience.utils.useClosableFocusRoot)
local _ = require(BuildExperience.PromptQueue.PromptQueueUiTypes)
local PromptQueueDragModule = require(script.Parent.promptQueueDrag)
local Menu = FoundationModule.Menu
local UseMeasurableRefFunction = FoundationModule.Hooks.useMeasurableRef
local View = FoundationModule.View

local function noop() end

local function useLabels(Count)
	-- upvalues: UseLocalizationFunction (copy), LocalizationStringsModule (copy)
	return (UseLocalizationFunction({
		tasks = LocalizationStringsModule.PROMPT_QUEUE_TASKS,
		tasksPaused = LocalizationStringsModule.PROMPT_QUEUE_TASKS_PAUSED,
		count = {
			LocalizationStringsModule.PROMPT_QUEUE_COUNT,
			count = Count
		},
		resume = LocalizationStringsModule.PROMPT_QUEUE_RESUME,
		paused = LocalizationStringsModule.PROMPT_QUEUE_PAUSED,
		sendNow = LocalizationStringsModule.PROMPT_QUEUE_SEND_NOW,
		edit = LocalizationStringsModule.PROMPT_QUEUE_EDIT,
		remove = LocalizationStringsModule.PROMPT_QUEUE_REMOVE
	}))
end

local function _(Text: string): string
	return (string.gsub(Text, "%s*\n%s*", " "))
end

local _ = function(p1): string
	local Replaced = string.gsub(p1.text, "%s*\n%s*", " ")
	local AttachmentCount = p1.attachmentCount or 0
	
	return if string.match(Replaced, "^%s*$") == nil or AttachmentCount <= 0 then Replaced elseif AttachmentCount == 1 then "1 attachment" else `{AttachmentCount} attachments`
end

local _ = function(): number
	-- upvalues: UserInputService (copy)
	local NoTouchEnabled: boolean = UserInputService.MouseEnabled and not UserInputService.TouchEnabled
	
	return if NoTouchEnabled then 8 else 5
end

local _ = function(Input): boolean
	return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

local function itemRow(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), View (copy), Menu (copy)
	local Enums = FoundationModule.Enums
	local Item = p1.item
	local PromptQueuePanelName: string = `PromptQueuePanel.Item.{Item.id}`
	local AttachmentCount = Item.attachmentCount or 0
	local NoMatch = string.match(Item.text, "^%s*$") == nil
	local Replaced = string.gsub(Item.text, "%s*\n%s*", " ")
	local AttachmentCount1 = Item.attachmentCount or 0
	local Replaced1: string = if string.match(Replaced, "^%s*$") == nil or AttachmentCount1 <= 0 then Replaced elseif AttachmentCount1 == 1 then "1 attachment" else `{AttachmentCount1} attachments`
	local Element = ReactModule.createElement(View, {
		LayoutOrder = 1,
		tag = "row align-y-center gap-xsmall padding-x-medium",
		ref = p1.anchorRef,
		Size = UDim2.new(1, 0, 0, 32),
		testId = `{PromptQueuePanelName}.Line`
	}, {
		Body = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "grow row align-y-center",
			Size = UDim2.new(0, 0, 0, 32),
			testId = `{PromptQueuePanelName}.Body`
		}, {
			Leading = if NoMatch or AttachmentCount <= 0 then nil else ReactModule.createElement(FoundationModule.Icon, {
				LayoutOrder = 0,
				name = Enums.IconName.Image,
				size = Enums.IconSize.XSmall
			}),
			Text = if p1.isLoading then ReactModule.createElement(FoundationModule.Skeleton, {
				LayoutOrder = 1,
				Size = UDim2.new(0.6, 0, 0, 12),
				radius = Enums.Radius.Small,
				testId = `{PromptQueuePanelName}.Loading`
			}) else ReactModule.createElement(FoundationModule.Text, {
				LayoutOrder = 1,
				Text = Replaced1,
				tag = "fill auto-y text-body-small text-truncate-end text-align-x-left " .. (if p1.isBusy then "content-muted" else "content-default"),
				testId = `{PromptQueuePanelName}.Text`
			})
		}),
		Attachments = if NoMatch and AttachmentCount > 0 then ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = "row align-y-center gap-xxsmall auto-xy",
			testId = `{PromptQueuePanelName}.Attachments`
		}, {
			Icon = ReactModule.createElement(FoundationModule.Icon, {
				LayoutOrder = 1,
				name = Enums.IconName.Image,
				size = Enums.IconSize.XSmall
			}),
			Count = ReactModule.createElement(FoundationModule.Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-caption-medium content-muted",
				Text = tostring(AttachmentCount),
				testId = `{PromptQueuePanelName}.AttachmentCount`
			})
		}) else nil,
		Actions = if p1.isHovered and not p1.isDragged and not p1.isBusy then ReactModule.createElement(View, {
			LayoutOrder = 3,
			ZIndex = 3,
			tag = "row align-y-center gap-xsmall auto-xy",
			ref = p1.actionsRef,
			testId = `{PromptQueuePanelName}.Actions`
		}, {
			Edit = if p1.onEdit == nil then nil else ReactModule.createElement(FoundationModule.IconButton, {
				LayoutOrder = 1,
				isCircular = true,
				icon = Enums.IconName.Pencil,
				size = Enums.InputSize.XSmall,
				variant = Enums.ButtonVariant.Utility,
				isDisabled = p1.isEditDisabled,
				onActivated = p1.onEdit,
				testId = `{PromptQueuePanelName}.Edit`
			}),
			SendNow = if p1.onSteer == nil then nil else ReactModule.createElement(FoundationModule.IconButton, {
				LayoutOrder = 2,
				isCircular = true,
				icon = Enums.IconName.CircleArrowUp,
				size = Enums.InputSize.XSmall,
				variant = Enums.ButtonVariant.Utility,
				onActivated = p1.onSteer,
				testId = `{PromptQueuePanelName}.SendNow`
			}),
			Remove = if p1.onRemove == nil then nil else ReactModule.createElement(FoundationModule.IconButton, {
				LayoutOrder = 3,
				isCircular = true,
				icon = Enums.IconName.XSmall,
				size = Enums.InputSize.XSmall,
				variant = Enums.ButtonVariant.Utility,
				onActivated = p1.onRemove,
				testId = `{PromptQueuePanelName}.Remove`
			})
		}) else nil
	})
	local Frame = ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 2,
		[ReactModule.Event.InputBegan] = function(_, Input)
			-- upvalues: p1 (copy)
			if Input.UserInputType == Enum.UserInputType.MouseMovement then
				p1.onHoverChanged(true)
				
				return
			end
			local Current = p1.actionsRef.current
			
			if Current == nil or (Current.AbsolutePosition.X > Input.Position.X or Input.Position.X > Current.AbsolutePosition.X + Current.AbsoluteSize.X) then
				p1.onInputBegan(Input)
			end
		end,
		[ReactModule.Event.InputEnded] = function(_, Input)
			-- upvalues: p1 (copy)
			if Input.UserInputType == Enum.UserInputType.MouseMovement then
				p1.onHoverChanged(false)
			end
		end
	})
	local Element1 = ReactModule.createElement(Menu, {
		LayoutOrder = 2,
		ref = p1.menuFocusRootRef,
		testId = `--build-experience-menu-prompt-queue-item-{p3.item.id}`,
		anchorRef = p1.menuAnchorRef,
		align = if p1.isMenuAlignEnd then Enums.PopoverAlign.End else Enums.PopoverAlign.Start,
		isOpen = p1.isMenuOpen,
		items = p1.menuItems,
		onActivated = p1.onMenuActivated,
		onPressedOutside = p1.onMenuClosed,
		side = Enums.PopoverSide.Bottom,
		size = Enums.InputSize.Medium
	})
	
	return if p1.dragTop == nil then ReactModule.createElement(View, {
		LayoutOrder = p1.layoutOrder,
		Size = UDim2.new(1, 0, 0, 32),
		tag = if p1.isHeld then "radius-medium bg-shift-300" elseif p1.isPressed or p1.isMenuOpen then "radius-medium bg-shift-200" elseif p1.isHovered then "radius-medium bg-shift-100" else nil,
		testId = PromptQueuePanelName
	}, { Line = Element, Surface = Frame, Menu = Element1 }) else ReactModule.createElement(View, {
		Position = UDim2.fromOffset(0, p1.dragTop),
		Size = UDim2.new(1, 0, 0, 32),
		ZIndex = if p1.isDragged then 10 else 1,
		tag = if p1.isDragged then "radius-medium bg-shift-300" else nil,
		testId = PromptQueuePanelName
	}, { Line = Element, Surface = Frame, Menu = Element1 })
end

local function menuItemsOf(Labels, IsNotIsPending, p1, IsDisabled, p2)
	-- upvalues: FoundationModule (copy)
	local List = {}
	
	if IsNotIsPending then
		table.insert(List, {
			id = "send-now",
			icon = FoundationModule.Enums.IconName.CircleArrowUp,
			text = Labels.sendNow
		})
	end
	if p1 then
		table.insert(List, {
			id = "edit",
			icon = FoundationModule.Enums.IconName.Pencil,
			text = Labels.edit,
			isDisabled = IsDisabled
		})
	end
	if p2 then
		table.insert(List, {
			id = "remove",
			icon = FoundationModule.Enums.IconName.XSmall,
			text = Labels.remove
		})
	end
	return List
end

local _ = function(p1, p2, p3): boolean
	return p1 ~= nil and (not p2 and (p3 ~= nil and p1.itemId == p3.id))
end

local _ = function(p1, p2, p3, p4)
	if p2 then
		return if p3 then p1.tasksPaused else p1.tasks
	elseif p4 == nil then
		return ""
	else
		local Replaced = string.gsub(p4.text, "%s*\n%s*", " ")
		local AttachmentCount = p4.attachmentCount or 0
		
		return if string.match(Replaced, "^%s*$") == nil or AttachmentCount <= 0 then Replaced elseif AttachmentCount == 1 then "1 attachment" else `{AttachmentCount} attachments`
	end
end

local function headerLabelNode(p1)
	-- upvalues: ReactModule (copy), FoundationModule (copy)
	return if p1.notice == nil then if p1.isLoading then ReactModule.createElement(FoundationModule.Skeleton, {
		LayoutOrder = 1,
		testId = "PromptQueuePanel.Header.Loading",
		Size = UDim2.new(0.6, 0, 0, 12),
		radius = FoundationModule.Enums.Radius.Small
	}) else ReactModule.createElement(FoundationModule.Text, {
		LayoutOrder = 1,
		testId = "PromptQueuePanel.Header",
		Text = p1.text,
		tag = "fill auto-y text-truncate-end text-align-x-left " .. (if p1.isOpen then "text-title-small content-emphasis" else "text-body-small content-default")
	}) else ReactModule.createElement(FoundationModule.Text, {
		LayoutOrder = 1,
		tag = "fill auto-y text-truncate-end text-align-x-left text-body-small content-muted",
		testId = "PromptQueuePanel.Notice",
		Text = p1.notice
	})
end

local function trailingNode(p1)
	-- upvalues: FoundationModule (copy), ReactModule (copy), View (copy)
	local Enums = FoundationModule.Enums
	
	return if p1.isPaused then if p1.onResume == nil then ReactModule.createElement(FoundationModule.Text, {
		LayoutOrder = 2,
		tag = "auto-xy text-caption-medium content-muted",
		testId = "PromptQueuePanel.PausedLabel",
		Text = p1.labels.paused
	}) else ReactModule.createElement(View, {
		LayoutOrder = 2,
		tag = "auto-xy row align-y-center",
		testId = "PromptQueuePanel.Resume",
		onActivated = if p1.isBusy then nil else p1.onResume
	}, {
		Label = if p1.busy == nil or p1.busy.kind ~= "resume" then ReactModule.createElement(FoundationModule.Text, {
			testId = "PromptQueuePanel.Resume.Label",
			Text = p1.labels.resume,
			tag = "auto-xy text-title-small " .. (if p1.isBusy then "content-muted" else "content-emphasis")
		}) else ReactModule.createElement(FoundationModule.Skeleton, {
			testId = "PromptQueuePanel.Resume.Loading",
			Size = UDim2.fromOffset(48, 12),
			radius = Enums.Radius.Small
		})
	}) elseif p1.isDispatching then ReactModule.createElement(FoundationModule.Skeleton, {
		LayoutOrder = 2,
		testId = "PromptQueuePanel.Count.Loading",
		Size = UDim2.fromOffset(40, 12),
		radius = Enums.Radius.Small
	}) else ReactModule.createElement(FoundationModule.Text, {
		LayoutOrder = 2,
		tag = "auto-xy text-caption-medium content-muted",
		testId = "PromptQueuePanel.Count",
		Text = p1.labels.count
	})
end

return function(Frame: Frame)
	-- upvalues: FoundationModule (copy), UserInputService (copy), ReactModule (copy), UseMeasurableRefFunction (copy), UseClosableFocusRootModule (copy), FocusNavigationUtilsModule (copy), PromptQueueDragModule (copy), useLabels (copy), menuItemsOf (copy), itemRow (copy), trailingNode (copy), View (copy), headerLabelNode (copy), noop (copy)
	local PromptQueue = Frame.promptQueue
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local MaxVisibleRows = Frame.maxVisibleRows
	
	if not MaxVisibleRows then
		local NoTouchEnabled: boolean = UserInputService.MouseEnabled and not UserInputService.TouchEnabled
		MaxVisibleRows = if NoTouchEnabled then 8 else 5
	end
	local XXSmall = UseTokensResult.Gap.XXSmall
	local NewMaxVisibleRows = 32 * MaxVisibleRows + XXSmall * (MaxVisibleRows - 1)
	local OnMove = PromptQueue.onMove
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(nil)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(false)
	local UseStateResult4, UseStateResult2_3 = ReactModule.useState(nil)
	local UseStateResult5, UseStateResult2_4 = ReactModule.useState(nil)
	local UseRefResult = ReactModule.useRef(false)
	local UseRefResult1 = ReactModule.useRef(0)
	
	local function _(p1)
		-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseStateResult2_4 (copy)
		if p1 == nil and UseRefResult.current then
			UseRefResult1.current = os.clock()
		end
		UseRefResult.current = p1 ~= nil
		UseStateResult2_4(p1)
	end
	
	local UseStateResult6, UseStateResult2_5 = ReactModule.useState(nil)
	local UseMeasurableRefResult = UseMeasurableRefFunction(Vector2.zero, Vector2.zero)
	local UseStateResult7, UseStateResult2_6 = ReactModule.useState(false)
	local UseClosableFocusRootModuleResult = UseClosableFocusRootModule({
		surfaceIdentifier = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isOpen = UseStateResult5 ~= nil,
		onClose = ReactModule.useCallback(function()
			-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseStateResult2_4 (copy)
			if UseRefResult.current then
				UseRefResult1.current = os.clock()
			end
			UseRefResult.current = false
			UseStateResult2_4(nil)
		end, {})
	})
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseRefResult3 = ReactModule.useRef(nil)
	local UseRefResult4 = ReactModule.useRef(false)
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseRefResult6 = ReactModule.useRef(0)
	local UseRefResult7 = ReactModule.useRef(nil)
	local UseRefResult8 = ReactModule.useRef({})
	local UseRefResult9 = ReactModule.useRef({})
	local List = {}
	local List1 = {}
	local v1 = 0
	
	for i, item in PromptQueue.items do
		table.insert(List, item)
		table.insert(List1, item.id)
		
		if item.isPinned == true then
			v1 = i
		end
	end
	local Joined = table.concat(List1, ",")
	local UseRefResult10 = ReactModule.useRef(List1)
	UseRefResult10.current = List1
	local UseRefResult11 = ReactModule.useRef(OnMove)
	UseRefResult11.current = OnMove
	local UseRefResult12 = ReactModule.useRef(false)
	local UseRefResult13 = ReactModule.useRef(false)
	UseRefResult13.current = PromptQueue.busy ~= nil
	UseRefResult12.current = PromptQueue.onSteer ~= nil or PromptQueue.onEdit ~= nil or PromptQueue.onRemove ~= nil
	
	local function endPress()
		-- upvalues: UseRefResult6 (copy), UseRefResult5 (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseRefResult4 (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy)
		UseRefResult6.current += 1
		UseRefResult5.current = nil
		UseRefResult2.current = nil
		UseRefResult3.current = nil
		UseRefResult4.current = false
		UseStateResult2_1(nil)
		UseStateResult2_2(false)
		UseStateResult2_5(nil)
		UseStateResult2_3(nil)
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult2 (copy), PromptQueueDragModule (upval), UseRefResult10 (copy), UseRefResult6 (copy), UseRefResult5 (copy), UseRefResult3 (copy), UseRefResult4 (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy), UseStateResult5 (copy), UseRefResult (copy), UseRefResult1 (copy), UseStateResult2_4 (copy)
		local Current = UseRefResult2.current
		
		if Current ~= nil and not PromptQueueDragModule.matchesList(Current, UseRefResult10.current) then
			UseRefResult6.current += 1
			UseRefResult5.current = nil
			UseRefResult2.current = nil
			UseRefResult3.current = nil
			UseRefResult4.current = false
			UseStateResult2_1(nil)
			UseStateResult2_2(false)
			UseStateResult2_5(nil)
			UseStateResult2_3(nil)
		end
		local Current1 = UseRefResult5.current
		
		if Current1 ~= nil and not table.find(UseRefResult10.current, Current1.itemId) then
			UseRefResult6.current += 1
			UseRefResult5.current = nil
			UseRefResult2.current = nil
			UseRefResult3.current = nil
			UseRefResult4.current = false
			UseStateResult2_1(nil)
			UseStateResult2_2(false)
			UseStateResult2_5(nil)
			UseStateResult2_3(nil)
		end
		if UseStateResult5 ~= nil and not table.find(UseRefResult10.current, UseStateResult5) then
			if UseRefResult.current then
				UseRefResult1.current = os.clock()
			end
			UseRefResult.current = false
			UseStateResult2_4(nil)
		end
	end, { Joined, UseStateResult5 })
	
	local function beginDrag(ItemId, Input)
		-- upvalues: UseRefResult11 (copy), UseRefResult2 (copy), UseRefResult10 (copy), PromptQueueDragModule (upval), XXSmall (copy), v1 (ref), UseRefResult3 (copy), UseRefResult4 (copy)
		if UseRefResult11.current == nil or UseRefResult2.current ~= nil then return end
		local t = {}
		
		for i = 1, #UseRefResult10.current do
			t[i] = 32
		end
		local StartDragResult = PromptQueueDragModule.startDrag(UseRefResult10.current, t, XXSmall, ItemId, Input.Position.Y, v1 + 1)
		
		if StartDragResult ~= nil then
			UseRefResult2.current = StartDragResult
			UseRefResult3.current = Input
			UseRefResult4.current = false
			
			return
		end
	end
	
	local function onRowInputBegan(ItemId, Input)
		-- upvalues: UseRefResult5 (copy), UseRefResult2 (copy), UseRefResult13 (copy), UseRefResult (copy), UseRefResult1 (copy), UseRefResult6 (copy), UseStateResult2_5 (copy), beginDrag (copy), UseStateResult2_2 (copy)
		if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch or UseRefResult5.current ~= nil or UseRefResult2.current ~= nil or UseRefResult13.current then return end
		if UseRefResult.current or os.clock() - UseRefResult1.current < 0.15 then return end
		UseRefResult6.current += 1
		local Current = UseRefResult6.current
		local Current1 = {
			isArmed = false,
			itemId = ItemId,
			input = Input,
			startY = Input.Position.Y
		}
		UseRefResult5.current = Current1
		UseStateResult2_5(ItemId)
		
		local function arm()
			-- upvalues: Current (copy), UseRefResult6 (upval), UseRefResult5 (upval), Current1 (copy), beginDrag (upval), ItemId (copy), UseRefResult2 (upval), Input (copy), UseStateResult2_2 (upval)
			if Current ~= UseRefResult6.current or UseRefResult5.current ~= Current1 or Current1.isArmed then return end
			beginDrag(ItemId, Current1.input)
			
			if UseRefResult2.current == nil then return end
			Current1.isArmed = true
			
			if Input.UserInputType == Enum.UserInputType.Touch then
				UseStateResult2_2(true)
			end
		end
		
		if Input.UserInputType == Enum.UserInputType.Touch then
			task.delay(0.4, arm)
			
			return
		end
		if Current == UseRefResult6.current and UseRefResult5.current == Current1 then
			if Current1.isArmed then return end
			beginDrag(ItemId, Current1.input)
			
			if UseRefResult2.current == nil then return end
			Current1.isArmed = true
			
			if Input.UserInputType == Enum.UserInputType.Touch then
				UseStateResult2_2(true)
			end
		end
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UserInputService (upval), UseRefResult5 (copy), UseRefResult6 (copy), UseRefResult2 (copy), UseRefResult3 (copy), UseRefResult4 (copy), UseStateResult2_1 (copy), UseStateResult2_2 (copy), UseStateResult2_5 (copy), UseStateResult2_3 (copy), PromptQueueDragModule (upval), UseRefResult7 (copy), UseRefResult11 (copy), UseRefResult10 (copy), UseRefResult12 (copy), UseRefResult8 (copy), UseMeasurableRefResult (copy), UseStateResult2_6 (copy), UseRefResult (copy), UseRefResult1 (copy), UseStateResult2_4 (copy), endPress (copy)
		local List = {}
		table.insert(List, UserInputService.InputChanged:Connect(function(Input)
			-- upvalues: UseRefResult5 (upval), UseRefResult6 (upval), UseRefResult2 (upval), UseRefResult3 (upval), UseRefResult4 (upval), UseStateResult2_1 (upval), UseStateResult2_2 (upval), UseStateResult2_5 (upval), UseStateResult2_3 (upval), PromptQueueDragModule (upval)
			local Current = UseRefResult5.current
			
			if Current == nil then return end
			local IsUserInputTypeMatch: boolean = Current.input.UserInputType == Enum.UserInputType.MouseButton1 and Input.UserInputType == Enum.UserInputType.MouseMovement
			
			if Input ~= Current.input and not IsUserInputTypeMatch then return end
			local Y = Input.Position.Y
			
			if Current.isArmed then
				local Current1 = UseRefResult2.current
				
				if Current1 == nil then return end
				if not UseRefResult4.current then
					if math.abs(Y - Current1.startPointerY) < 6 then return end
					UseRefResult4.current = true
				end
				local MoveDragResult = PromptQueueDragModule.moveDrag(Current1, Y)
				UseRefResult2.current = MoveDragResult
				UseStateResult2_1(MoveDragResult)
				
				return
			elseif math.abs(Y - Current.startY) >= 6 then
				UseRefResult6.current += 1
				UseRefResult5.current = nil
				UseRefResult2.current = nil
				UseRefResult3.current = nil
				UseRefResult4.current = false
				UseStateResult2_1(nil)
				UseStateResult2_2(false)
				UseStateResult2_5(nil)
				UseStateResult2_3(nil)
			end
		end))
		table.insert(List, UserInputService.InputEnded:Connect(function(Input)
			-- upvalues: UseRefResult5 (upval), UseRefResult4 (upval), UseRefResult7 (upval), PromptQueueDragModule (upval), UseRefResult2 (upval), UseRefResult11 (upval), UseRefResult10 (upval), UseRefResult6 (upval), UseRefResult3 (upval), UseStateResult2_1 (upval), UseStateResult2_2 (upval), UseStateResult2_5 (upval), UseStateResult2_3 (upval), UseRefResult12 (upval), UseRefResult8 (upval), UseMeasurableRefResult (upval), UseStateResult2_6 (upval), UseRefResult (upval), UseRefResult1 (upval), UseStateResult2_4 (upval)
			local Current = UseRefResult5.current
			
			if Current == nil then return end
			local IsUserInputTypeMatch: boolean = Current.input.UserInputType == Enum.UserInputType.MouseButton1 and Input.UserInputType == Enum.UserInputType.MouseButton1
			
			if Input ~= Current.input and not IsUserInputTypeMatch then return end
			local Current1 = UseRefResult4.current
			local Current2 = UseRefResult7.current
			local IsUserInputStateMatch = Input.UserInputState == Enum.UserInputState.Cancel or Current2 ~= nil and PromptQueueDragModule.isOutsideList(Input.Position.X, Current2.AbsolutePosition.X, Current2.AbsoluteSize.X, 96)
			local Current3 = UseRefResult2.current
			local CurrentFunction: (any, any) -> () = UseRefResult11.current
			
			if Current1 and not IsUserInputStateMatch and CurrentFunction ~= nil and Current3 ~= nil then
				local FinishDragResult, FinishDragResult2 = PromptQueueDragModule.finishDrag(Current3, UseRefResult10.current)
				
				if FinishDragResult ~= nil and FinishDragResult2 ~= nil then
					CurrentFunction(FinishDragResult, FinishDragResult2)
				end
			end
			local IsUserInputTypeMatch1 = Current.input.UserInputType == Enum.UserInputType.Touch
			local ItemId = if Current1 or IsUserInputStateMatch then nil else Current.itemId
			UseRefResult6.current += 1
			UseRefResult5.current = nil
			UseRefResult2.current = nil
			UseRefResult3.current = nil
			UseRefResult4.current = false
			UseStateResult2_1(nil)
			UseStateResult2_2(false)
			UseStateResult2_5(nil)
			UseStateResult2_3(nil)
			
			if ItemId ~= nil and IsUserInputTypeMatch1 and UseRefResult12.current then
				local CurrentEntry = UseRefResult8.current[ItemId]
				local Current4 = if CurrentEntry == nil then nil else CurrentEntry.current
				
				if Current4 ~= nil then
					local X: number = Current4.AbsolutePosition.X
					local X1: number = Current4.AbsoluteSize.X
					local ClampedValue = math.clamp(Input.Position.X, X, X + X1)
					UseMeasurableRefResult.current:SetPosition(Vector2.new(ClampedValue, Current4.AbsolutePosition.Y + Current4.AbsoluteSize.Y))
					UseStateResult2_6(X + X1 / 2 < ClampedValue)
				end
				if ItemId == nil and UseRefResult.current then
					UseRefResult1.current = os.clock()
				end
				UseRefResult.current = ItemId ~= nil
				UseStateResult2_4(ItemId)
			end
		end))
		table.insert(List, UserInputService.WindowFocusReleased:Connect(endPress))
		
		return function()
			-- upvalues: List (copy), UseRefResult6 (upval), UseRefResult5 (upval), UseRefResult2 (upval), UseRefResult3 (upval)
			for _, Connection in List do
				Connection:Disconnect()
			end
			UseRefResult6.current += 1
			UseRefResult5.current = nil
			UseRefResult2.current = nil
			UseRefResult3.current = nil
		end
	end, {})
	local CountItems = #PromptQueue.items
	local UseLabelsResult = useLabels(CountItems)
	local IsIsDispatching = PromptQueue.isDispatching == true
	
	if CountItems == 0 and not IsIsDispatching then
		return nil
	end
	local Busy = PromptQueue.busy
	local HasBusy = Busy ~= nil
	local UseStateResult8 = if UseStateResult1 == nil or not PromptQueueDragModule.matchesList(UseStateResult1, List1) then nil else UseStateResult1
	local DragLayout = if UseStateResult8 == nil then nil else PromptQueueDragModule.computeDragLayout(UseStateResult8.heights, UseStateResult8.gap, UseStateResult8.draggedIndex, UseStateResult8.targetIndex, UseStateResult8.draggedTop)
	local OnEditFunction = PromptQueue.onEdit
	local OnSteerFunction = PromptQueue.onSteer
	local HasPaused = PromptQueue.paused ~= nil
	local t = {}
	
	for LayoutOrder, Item in List do
		local Id = Item.id
		local IsNotIsPending: boolean = OnSteerFunction ~= nil and (Item.isPinned ~= true and Item.isPending ~= true)
		local OnRemoveFunction = PromptQueue.onRemove
		local MenuItemsOfResult = menuItemsOf(UseLabelsResult, IsNotIsPending, OnEditFunction ~= nil, PromptQueue.isEditDisabled == true, OnRemoveFunction ~= nil)
		
		local function remove()
			-- upvalues: OnRemoveFunction (copy), Id (copy)
			if OnRemoveFunction ~= nil then
				OnRemoveFunction(Id)
			end
		end
		
		local CurrentEntry = UseRefResult8.current[Id]
		
		if CurrentEntry == nil then
			CurrentEntry = { current = nil }
			UseRefResult8.current[Id] = CurrentEntry
		end
		local CurrentEntry1 = UseRefResult9.current[Id]
		
		if CurrentEntry1 == nil then
			CurrentEntry1 = { current = nil }
			UseRefResult9.current[Id] = CurrentEntry1
		end
		t[`Item-{Id}`] = itemRow({
			anchorRef = CurrentEntry,
			actionsRef = CurrentEntry1,
			layoutOrder = LayoutOrder,
			item = Item,
			isEditDisabled = PromptQueue.isEditDisabled == true,
			isBusy = HasBusy,
			isLoading = Busy ~= nil and Busy.itemId == Id,
			dragTop = if DragLayout == nil then nil else DragLayout[LayoutOrder],
			isDragged = UseStateResult8 ~= nil and UseStateResult8.draggedIndex == LayoutOrder,
			isHovered = UseStateResult4 == Id and (not UseStateResult3 and (UseStateResult8 == nil and not HasBusy)),
			isPressed = UseStateResult6 == Id,
			isHeld = UseStateResult3 and UseStateResult6 == Id,
			menuAnchorRef = UseMeasurableRefResult,
			isMenuAlignEnd = UseStateResult7,
			isMenuOpen = UseStateResult5 == Id,
			menuFocusRootRef = if UseStateResult5 == Id then UseClosableFocusRootModuleResult else nil,
			menuItems = MenuItemsOfResult,
			onMenuActivated = function(p1)
				-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseStateResult2_4 (copy), OnSteerFunction (copy), Id (copy), OnEditFunction (copy), OnRemoveFunction (copy)
				if UseRefResult.current then
					UseRefResult1.current = os.clock()
				end
				UseRefResult.current = false
				UseStateResult2_4(nil)
				
				if p1 == "send-now" and OnSteerFunction ~= nil then
					OnSteerFunction(Id)
					
					return
				end
				if p1 == "edit" and OnEditFunction ~= nil then
					OnEditFunction(Id)
					
					return
				end
				if p1 == "remove" and OnRemoveFunction ~= nil then
					OnRemoveFunction(Id)
				end
			end,
			onMenuClosed = function()
				-- upvalues: UseRefResult (copy), UseRefResult1 (copy), UseStateResult2_4 (copy)
				if UseRefResult.current then
					UseRefResult1.current = os.clock()
				end
				UseRefResult.current = false
				UseStateResult2_4(nil)
			end,
			onRemove = if OnRemoveFunction == nil then nil else remove,
			onEdit = if OnEditFunction == nil then nil else function()
				-- upvalues: OnEditFunction (copy), Id (copy)
				OnEditFunction(Id)
			end,
			onSteer = if OnSteerFunction == nil or not IsNotIsPending then nil else function()
				-- upvalues: OnSteerFunction (copy), Id (copy)
				OnSteerFunction(Id)
			end,
			onInputBegan = function(Input)
				-- upvalues: onRowInputBegan (copy), Id (copy)
				onRowInputBegan(Id, Input)
			end,
			onHoverChanged = function(p1)
				-- upvalues: UseStateResult2_3 (copy), Id (copy)
				UseStateResult2_3(function(Id1)
					-- upvalues: p1 (copy), Id (upval)
					return if p1 then Id elseif Id1 == Id then nil else Id1
				end)
			end
		})
	end
	local Enums = FoundationModule.Enums
	local Notice = PromptQueue.notice
	local NoNotice: boolean = CountItems == 1 and (not HasPaused and (not IsIsDispatching and Notice == nil))
	
	local function OnActivated()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(function(p1): boolean
			return not p1
		end)
	end
	
	local Element = ReactModule.createElement(FoundationModule.Icon, {
		LayoutOrder = 3,
		name = if UseStateResult then Enums.IconName.ChevronSmallDown else Enums.IconName.ChevronSmallUp,
		size = Enums.IconSize.XSmall
	})
	local Item1 = PromptQueue.items[1]
	local IsItemIdMatch: boolean = Busy ~= nil and (not UseStateResult and (Item1 ~= nil and Busy.itemId == Item1.id))
	local TasksPaused = nil
	
	if UseStateResult then
		TasksPaused = if HasPaused then UseLabelsResult.tasksPaused else UseLabelsResult.tasks
	elseif Item1 == nil then
		TasksPaused = ""
	else
		local Replaced = string.gsub(Item1.text, "%s*\n%s*", " ")
		local AttachmentCount = Item1.attachmentCount or 0
		TasksPaused = if string.match(Replaced, "^%s*$") == nil or AttachmentCount <= 0 then Replaced elseif AttachmentCount == 1 then "1 attachment" else `{AttachmentCount} attachments`
	end
	local TrailingNodeResult = trailingNode({
		isPaused = HasPaused,
		isDispatching = IsIsDispatching,
		isBusy = HasBusy,
		busy = Busy,
		onResume = PromptQueue.onResume,
		labels = UseLabelsResult
	})
	local Element1 = if CountItems == 0 then nil else ReactModule.createElement(View, {
		LayoutOrder = 1,
		tag = "row align-y-center gap-small padding-x-medium radius-medium",
		testId = "PromptQueuePanel.Toggle",
		Size = UDim2.new(1, 0, 0, 32),
		onActivated = OnActivated
	}, {
		Label = headerLabelNode({
			notice = Notice,
			isLoading = IsItemIdMatch,
			text = TasksPaused,
			isOpen = UseStateResult
		}),
		Count = TrailingNodeResult,
		Chevron = Element
	})
	local config = { Header = if NoNotice then nil else Element1 }
	
	if CountItems == 0 then
		config.Dispatching = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "row align-y-center padding-x-medium",
			testId = "PromptQueuePanel.Dispatching",
			Size = UDim2.new(1, 0, 0, 32)
		}, {
			Bar = ReactModule.createElement(FoundationModule.Skeleton, {
				testId = "PromptQueuePanel.Dispatching.Loading",
				Size = UDim2.new(0.5, 0, 0, 12),
				radius = Enums.Radius.Small
			})
		})
	end
	if (UseStateResult or NoNotice) and CountItems > 0 then
		local TotalHeight: number = PromptQueueDragModule.computeTotalHeight(table.create(#List1, 32), XXSmall)
		local IsNewMaxVisibleRowsBelow = NewMaxVisibleRows < TotalHeight
		config.Scroller = ReactModule.createElement("ScrollingFrame", {
			LayoutOrder = 2,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, (math.min(TotalHeight, NewMaxVisibleRows))),
			CanvasSize = UDim2.new(0, 0, 0, TotalHeight),
			ScrollBarThickness = if IsNewMaxVisibleRowsBelow then 3 else 0,
			ScrollBarImageColor3 = UseTokensResult.Color.Content.Muted.Color3,
			ScrollBarImageTransparency = UseTokensResult.Color.Content.Muted.Transparency,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollingEnabled = not UseStateResult3 and UseStateResult8 == nil
		}, {
			Rows = ReactModule.createElement(View, {
				testId = "PromptQueuePanel.Rows",
				ref = UseRefResult7,
				Size = UDim2.new(1, 0, 0, TotalHeight),
				tag = if UseStateResult8 == nil then "col gap-xxsmall" else nil
			}, t)
		})
	end
	return if Frame.opensUpward == true then ReactModule.createElement(View, {
		testId = "PromptQueuePanel",
		LayoutOrder = Frame.LayoutOrder,
		Size = UDim2.new(1, 0, 0, 32 + UseTokensResult.Padding.XXSmall * 2),
		ZIndex = if UseStateResult then 2 else 1
	}, {
		List = ReactModule.createElement(View, {
			tag = "col size-full-0 auto-y padding-y-xxsmall radius-large stroke-standard stroke-default bg-surface-100",
			testId = "PromptQueuePanel.List",
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			onActivated = noop,
			stateLayer = {
				affordance = FoundationModule.Enums.StateLayerAffordance.None
			}
		}, config)
	}) else ReactModule.createElement(View, {
		tag = "col gap-xsmall size-full-0 auto-y",
		testId = "PromptQueuePanel",
		LayoutOrder = Frame.LayoutOrder
	}, {
		List = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "col size-full-0 auto-y padding-y-xxsmall radius-large stroke-standard stroke-default",
			testId = "PromptQueuePanel.List"
		}, config)
	})
end