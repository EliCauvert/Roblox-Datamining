local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local Popover = FoundationModule.Popover
local SearchInput = FoundationModule.SearchInput
local Text = FoundationModule.Text
local View = FoundationModule.View
local InputSize = FoundationModule.Enums.InputSize
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local PopoverSide = FoundationModule.Enums.PopoverSide

return function(p1)
	-- upvalues: TypedReactModule (copy), View (copy), Text (copy), Popover (copy), SearchInput (copy), InputSize (copy), PopoverSide (copy), PopoverAlign (copy)
	local UseStateResult, UseStateResult2 = TypedReactModule.useState("")
	local UseStateResult1, UseStateResult2_1 = TypedReactModule.useState(false)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(0)
	local UseBindingResult1, UseBindingResult2_1 = TypedReactModule.useBinding(0)
	local UseRefResult = TypedReactModule.useRef(nil)
	local GetSearchText = p1.getSearchText or p1.getLabel
	local OnSelectFunction = p1.onSelect
	local OnClearFunction = p1.onClear
	local Label = ""
	
	for _, entry in p1.entries do
		if p1.getId(entry) == p1.selectedId then
			Label = p1.getLabel(entry)
		end
	end
	local UseStateResult3 = if UseStateResult1 then UseStateResult else Label
	local UseRefResult1 = TypedReactModule.useRef(UseStateResult3)
	UseRefResult1.current = UseStateResult3
	local UseResult = TypedReactModule.useCallback(function()
		-- upvalues: UseStateResult2_1 (copy), UseStateResult2 (copy)
		UseStateResult2_1(false)
		UseStateResult2("")
	end, { UseStateResult2_1, UseStateResult2 })
	local Elements = {}
	local NoMatches = nil
	
	if UseStateResult1 then
		local Lowered = string.lower(UseStateResult)
		local List = {}
		
		for _, entry1 in p1.entries do
			if string.find(string.lower(GetSearchText(entry1)), Lowered, 1, true) ~= nil then
				table.insert(List, entry1)
			end
		end
		for i = 1, math.min(#List, 50) do
			local Entry = List[i]
			local Id = p1.getId(Entry)
			local Detail = if p1.getDetail == nil then nil else p1.getDetail(Entry)
			local config = {
				tag = if Id == p1.selectedId then "col size-full-0 auto-y padding-x-medium padding-y-small bg-surface-300" else "col size-full-0 auto-y padding-x-medium padding-y-small",
				onActivated = function()
					-- upvalues: UseResult (copy), OnSelectFunction (copy), Entry (copy)
					UseResult()
					OnSelectFunction(Entry)
				end
			}
			config.LayoutOrder = i
			Elements[Id] = TypedReactModule.createElement(View, config, {
				Label = TypedReactModule.createElement(Text, {
					tag = "size-full-0 auto-y text-body-small text-align-x-left text-truncate-end content-default",
					LayoutOrder = 1,
					Text = p1.getLabel(Entry)
				}),
				Detail = if Detail == nil then nil else TypedReactModule.createElement(Text, {
					tag = "size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end content-muted",
					LayoutOrder = 2,
					Text = Detail
				})
			})
		end
		NoMatches = if #List == 0 then "No matches" elseif #List > 50 then `Showing {50} of {#List}; refine the search` else nil
	end
	local UseResult1 = TypedReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy)
		UseBindingResult2(Frame.AbsoluteSize.X)
	end, { UseBindingResult2 })
	local UseResult2 = TypedReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult1 (copy), UseStateResult1 (copy), p1 (copy), OnClearFunction (copy), UseStateResult2 (copy), UseStateResult2_1 (copy)
		if Current == UseRefResult1.current then return end
		if UseStateResult1 or Current ~= "" or p1.selectedId == nil or OnClearFunction == nil then
			UseStateResult2(Current)
			UseStateResult2_1(true)
			
			return
		else
			OnClearFunction()
		end
	end, {
		UseStateResult1,
		p1.selectedId,
		OnClearFunction,
		UseStateResult2,
		UseStateResult2_1
	})
	local UseResult3 = TypedReactModule.useCallback(function()
		-- upvalues: UseStateResult2 (copy), UseStateResult2_1 (copy)
		UseStateResult2("")
		UseStateResult2_1(true)
	end, { UseStateResult2, UseStateResult2_1 })
	Elements.Layout = TypedReactModule.createElement("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		[TypedReactModule.Change.AbsoluteContentSize] = TypedReactModule.useCallback(function(p2)
			-- upvalues: UseBindingResult2_1 (copy)
			UseBindingResult2_1(p2.AbsoluteContentSize.Y)
		end, { UseBindingResult2_1 })
	})
	
	if NoMatches ~= nil then
		Elements.Footer = TypedReactModule.createElement(View, {
			tag = "size-full-0 auto-y padding-x-medium padding-y-small",
			LayoutOrder = 51
		}, {
			Text = TypedReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end content-muted",
				Text = NoMatches
			})
		})
	end
	return TypedReactModule.createElement(View, {
		tag = "col gap-xsmall size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder
	}, {
		Label = if p1.label == nil then nil else TypedReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end content-muted",
			LayoutOrder = 1,
			Text = p1.label
		}),
		Picker = TypedReactModule.createElement(Popover.Root, { isOpen = UseStateResult1 }, {
			Input = TypedReactModule.createElement(View, {
				tag = "size-full-0 auto-y",
				LayoutOrder = 2,
				ref = UseRefResult,
				onAbsoluteSizeChanged = UseResult1
			}, {
				Search = TypedReactModule.createElement(SearchInput, {
					text = UseStateResult3,
					placeholder = p1.placeholder or "Search",
					size = InputSize.Small,
					width = UDim.new(1, 0),
					onChanged = UseResult2,
					onFocusGained = UseResult3
				})
			}),
			Anchor = TypedReactModule.createElement(Popover.Anchor, { anchorRef = UseRefResult }),
			Content = TypedReactModule.createElement(Popover.Content, {
				side = PopoverSide.Bottom,
				align = PopoverAlign.Start,
				onPressedOutside = UseResult
			}, {
				List = TypedReactModule.createElement("ScrollingFrame", {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					ScrollBarThickness = 6,
					Size = TypedReactModule.joinBindings({ width = UseBindingResult, height = UseBindingResult1 }):map(function(p2): UDim2
						return UDim2.fromOffset(math.max(p2.width, 240), (math.min(p2.height, 320)))
					end),
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.new()
				}, Elements)
			})
		})
	})
end