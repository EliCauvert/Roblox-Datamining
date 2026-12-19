local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local _ = script:FindFirstAncestor("SduiTemplatePreview")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FieldsModule = require(script.Parent.Fields)
local SearchPickerModule = require(script.Parent.SearchPicker)
local TemplatePickerModule = require(script.Parent.TemplatePicker)
local Dropdown = FoundationModule.Dropdown
local ScrollView = FoundationModule.ScrollView
local SegmentedControl = FoundationModule.SegmentedControl
local Text = FoundationModule.Text
local View = FoundationModule.View
local InputSize = FoundationModule.Enums.InputSize
local _UDim = UDim.new(1, 0)
local Scroll = {
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.fromScale(1, 0),
	ScrollingDirection = Enum.ScrollingDirection.Y,
	VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
}
local Segments = {
	{ id = "published", text = "Published (config-as-code)" },
	{ id = "draft", text = "Draft config" }
}

local function getDraftName(p1)
	return p1.name
end

local function getDraftLabel(p1)
	return if p1.enabled then p1.name else `{p1.name} (disabled)`
end

local function getDraftSearchText(p1): string
	return `{p1.name} {p1.ownerId}`
end

return TypedReactModule.memo(function(p1)
	-- upvalues: TypedReactModule (copy), View (copy), Text (copy), ScrollView (copy), Scroll (copy), SegmentedControl (copy), Segments (copy), InputSize (copy), FieldsModule (copy), _UDim (copy), SearchPickerModule (copy), getDraftName (copy), getDraftLabel (copy), getDraftSearchText (copy), Dropdown (copy), TemplatePickerModule (copy)
	local OnMappingSourceSelectedFunction = p1.onMappingSourceSelected
	local OnDraftSelectedFunction = p1.onDraftSelected
	local OnDisplayLocationSelectedFunction = p1.onDisplayLocationSelected
	local OnOverrideChangedFunction = p1.onOverrideChanged
	local OnActiveRctSelectedFunction = p1.onActiveRctSelected
	local ActiveRct = p1.activeRct
	local Elements = {}
	
	for LayoutOrder, pickableRct in p1.pickableRcts do
		local Override = p1.overrides[pickableRct]
		Elements[pickableRct] = TypedReactModule.createElement(View, {
			tag = if pickableRct == ActiveRct then "col size-full-0 auto-y padding-small radius-small bg-surface-300" else "col size-full-0 auto-y padding-small radius-small",
			onActivated = function()
				-- upvalues: OnActiveRctSelectedFunction (copy), pickableRct (copy)
				OnActiveRctSelectedFunction(pickableRct)
			end,
			LayoutOrder = LayoutOrder
		}, {
			Rct = TypedReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-medium text-align-x-left text-truncate-end content-emphasis",
				LayoutOrder = 1,
				Text = pickableRct
			}),
			Template = TypedReactModule.createElement(Text, {
				LayoutOrder = 2,
				Text = if Override == nil then "unresolved" else `→ {Override}`,
				tag = if Override == nil then "size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end content-system-alert" else "size-full-0 auto-y text-caption-small text-align-x-left text-truncate-end content-muted"
			})
		})
	end
	local IsDraft = p1.mappingSource == "draft"
	
	return TypedReactModule.createElement(ScrollView, { tag = "fill size-full-0", scroll = Scroll }, {
		List = TypedReactModule.createElement(View, { tag = "col gap-medium size-full-0 auto-y" }, {
			Environment = TypedReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-muted",
				LayoutOrder = 1,
				Text = `Environment: {p1.environment}`
			}),
			Mapping = TypedReactModule.createElement(SegmentedControl, {
				LayoutOrder = 2,
				segments = Segments,
				value = p1.mappingSource,
				onActivated = function(p2)
					-- upvalues: OnMappingSourceSelectedFunction (copy)
					OnMappingSourceSelectedFunction(if p2 == "draft" then "draft" else "published")
				end,
				size = InputSize.XSmall
			}),
			DraftOwner = if IsDraft then TypedReactModule.createElement(FieldsModule.CommittedTextInput, {
				label = "Draft config owner ID",
				placeholder = "all owners",
				layoutOrder = 3,
				value = p1.draftOwnerId,
				onCommit = p1.onDraftOwnerIdChanged,
				width = _UDim
			}) else nil,
			Drafts = if IsDraft then TypedReactModule.createElement(SearchPickerModule, {
				label = "Draft config",
				placeholder = "name or owner id",
				layoutOrder = 4,
				entries = p1.draftConfigs,
				getId = getDraftName,
				getLabel = getDraftLabel,
				getSearchText = getDraftSearchText,
				selectedId = p1.selectedDraftName,
				onSelect = function(p2)
					-- upvalues: OnDraftSelectedFunction (copy)
					OnDraftSelectedFunction(p2.name)
				end,
				onClear = function()
					-- upvalues: OnDraftSelectedFunction (copy)
					OnDraftSelectedFunction(nil)
				end
			}) else nil,
			Location = if #p1.displayLocations > 0 then TypedReactModule.createElement(Dropdown.Root, {
				label = "Display location",
				LayoutOrder = 5,
				key = p1.locationFocus.instanceKey,
				scrollingFrameRef = p1.locationFocus.onMenuScroller,
				ref = p1.locationFocus.onControlRef,
				maxHeight = p1.locationFocus.maxHeight,
				value = p1.displayLocation,
				items = p1.displayLocationChoices,
				onItemChanged = function(p2)
					-- upvalues: OnDisplayLocationSelectedFunction (copy)
					OnDisplayLocationSelectedFunction((tostring(p2)))
				end,
				size = InputSize.Small,
				width = _UDim
			}) else TypedReactModule.createElement(Text, {
				Text = "No display locations loaded; RCTs resolve through the template list only.",
				tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-muted",
				LayoutOrder = 5
			}),
			Unresolved = if ActiveRct == nil then nil else TypedReactModule.createElement(View, {
				tag = "col gap-medium size-full-0 auto-y",
				LayoutOrder = 6
			}, {
				Rcts = TypedReactModule.createElement(FieldsModule.Labeled, {
					label = "Unresolved RCTs: pick one, then its template",
					layoutOrder = 1
				}, TypedReactModule.createElement(View, { tag = "col gap-xsmall size-full-0 auto-y" }, Elements)),
				Picker = TypedReactModule.createElement(TemplatePickerModule, {
					layoutOrder = 2,
					key = ActiveRct,
					label = `Template for {ActiveRct}`,
					entries = p1.templates,
					selectedId = p1.overrides[ActiveRct],
					onSelect = function(p2)
						-- upvalues: OnOverrideChangedFunction (copy), ActiveRct (copy)
						OnOverrideChangedFunction(ActiveRct, p2)
					end
				})
			})
		})
	})
end)