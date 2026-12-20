local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FieldsModule = require(script.Parent.Fields)
local SearchPickerModule = require(script.Parent.SearchPicker)
local TemplatePickerModule = require(script.Parent.TemplatePicker)
local Dropdown = FoundationModule.Dropdown
local SegmentedControl = FoundationModule.SegmentedControl
local Text = FoundationModule.Text
local View = FoundationModule.View
local InputSize = FoundationModule.Enums.InputSize
local Segments = {
	{ id = "template", text = "Template" },
	{ id = "mock", text = "Mock API" }
}
local Choices = {}

for _, Id in require(script:FindFirstAncestor("SduiTemplatePreview").PreviewEnvironments).ORDER do
	table.insert(Choices, { id = Id, text = Id })
end
local _UDim = UDim.new(0, 220)
local _UDim1 = UDim.new(0, 140)
local _UDim2 = UDim.new(0, 160)

local function getMockId(p1)
	return p1.id
end

local function getMockLabel(p1)
	return p1.name
end

local function getMockDetail(p1): string
	return `{p1.pageIdentifier}  •  owner {p1.ownerId}`
end

local function getMockSearchText(p1): string
	return `{p1.name} {p1.pageIdentifier} {p1.ownerId}`
end

local function ChoiceDropdown(p1)
	-- upvalues: TypedReactModule (copy), Dropdown (copy), InputSize (copy), _UDim (copy)
	local OnChangeFunction = p1.onChange
	local Focus = p1.focus
	
	return TypedReactModule.createElement(Dropdown.Root, {
		label = "",
		key = Focus.instanceKey,
		scrollingFrameRef = Focus.onMenuScroller,
		ref = Focus.onControlRef,
		maxHeight = Focus.maxHeight,
		placeholder = p1.label,
		value = p1.value,
		items = p1.choices,
		onItemChanged = function(p2)
			-- upvalues: OnChangeFunction (copy)
			OnChangeFunction((tostring(p2)))
		end,
		size = InputSize.Small,
		width = p1.width or _UDim,
		LayoutOrder = p1.layoutOrder
	})
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), TemplatePickerModule (copy), SearchPickerModule (copy), getMockId (copy), getMockLabel (copy), getMockDetail (copy), getMockSearchText (copy), View (copy), SegmentedControl (copy), Segments (copy), InputSize (copy), ChoiceDropdown (copy), Choices (copy), _UDim1 (copy), FieldsModule (copy), _UDim2 (copy), Text (copy)
	local OnMockSelectedFunction = p1.onMockSelected
	local OnModeSelectedFunction = p1.onModeSelected
	local OnEntrySelectedFunction = p1.onEntrySelected
	
	return TypedReactModule.createElement(View, {
		tag = "col gap-xsmall size-full-0 auto-y padding-x-large padding-y-medium"
	}, {
		Controls = TypedReactModule.createElement(View, {
			tag = "row align-y-center gap-medium size-full-0 auto-y",
			LayoutOrder = 1
		}, {
			Mode = TypedReactModule.createElement(SegmentedControl, {
				LayoutOrder = 1,
				segments = Segments,
				value = p1.mode,
				onActivated = function(p2)
					-- upvalues: OnModeSelectedFunction (copy)
					OnModeSelectedFunction(if p2 == "mock" then "mock" else "template")
				end,
				size = InputSize.Small
			}),
			Environment = TypedReactModule.createElement(ChoiceDropdown, {
				label = "Environment",
				layoutOrder = 2,
				focus = p1.environmentFocus,
				choices = Choices,
				value = p1.environment,
				onChange = p1.onEnvironmentSelected,
				width = _UDim1
			}),
			Picker = TypedReactModule.createElement(View, { tag = "fill auto-y", LayoutOrder = 3 }, if p1.mode == "template" then TypedReactModule.createElement(TemplatePickerModule, {
				entries = p1.templateIndex,
				selectedId = p1.selectedTemplateId,
				onSelect = p1.onTemplateSelected
			}) else TypedReactModule.createElement(SearchPickerModule, {
				placeholder = "Search mock API configs by name, page, owner",
				entries = p1.mockConfigs,
				getId = getMockId,
				getLabel = getMockLabel,
				getDetail = getMockDetail,
				getSearchText = getMockSearchText,
				selectedId = p1.selectedMockId,
				onSelect = function(p2)
					-- upvalues: OnMockSelectedFunction (copy)
					OnMockSelectedFunction(p2.id)
				end,
				onClear = function()
					-- upvalues: OnMockSelectedFunction (copy)
					OnMockSelectedFunction(nil)
				end
			})),
			Owner = TypedReactModule.createElement(FieldsModule.CommittedTextInput, {
				label = "",
				placeholder = "Owner ID (all)",
				layoutOrder = 4,
				value = p1.ownerId,
				onCommit = p1.onOwnerIdChanged,
				width = _UDim2
			}),
			RootRct = if #p1.rctChoices > 0 then TypedReactModule.createElement(ChoiceDropdown, {
				label = "Render as RCT",
				layoutOrder = 5,
				focus = p1.rootRctFocus,
				choices = p1.rctChoices,
				value = p1.rootRct,
				onChange = p1.onRctSelected
			}) else nil,
			Entry = if #p1.entryChoices > 0 then TypedReactModule.createElement(ChoiceDropdown, {
				label = "Page entry",
				layoutOrder = 6,
				focus = p1.entryFocus,
				choices = p1.entryChoices,
				value = tostring(p1.entryIndex),
				onChange = function(p2)
					-- upvalues: OnEntrySelectedFunction (copy)
					local Number: number? = tonumber(p2)
					
					if Number ~= nil then
						OnEntrySelectedFunction(Number)
					end
				end
			}) else nil
		}),
		Status = TypedReactModule.createElement(Text, {
			tag = "size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end content-muted",
			LayoutOrder = 2,
			Text = p1.statusText
		})
	})
end)