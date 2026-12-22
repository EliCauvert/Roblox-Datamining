local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SduiNodeModule = require(Parent.SduiRenderer.View.React.SduiNode)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local DragHandleModule = require(script.Parent.DragHandle)
local ErrorsPaneModule = require(script.Parent.ErrorsPane)
local FieldsModule = require(script.Parent.Fields)
local HydrationPaneModule = require(script.Parent.HydrationPane)
local InputPaneModule = require(script.Parent.InputPane)
local JsonDocumentPaneModule = require(script.Parent.JsonDocumentPane)
local MappingsPaneModule = require(script.Parent.MappingsPane)
local PreviewErrorBoundaryModule = require(script.Parent.PreviewErrorBoundary)
local TopBarModule = require(script.Parent.TopBar)
local ScrollView = FoundationModule.ScrollView
local SegmentedControl = FoundationModule.SegmentedControl
local Text = FoundationModule.Text
local View = FoundationModule.View
local InputSize = FoundationModule.Enums.InputSize
local _UDim = UDim.new(0, 120)
local list = {
	"template", "entries", "input", "hydration", "mappings", "errors"
}
local Scroll = {
	AutomaticCanvasSize = Enum.AutomaticSize.XY,
	CanvasSize = UDim2.fromScale(0, 0),
	ScrollingDirection = Enum.ScrollingDirection.XY,
	VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
	HorizontalScrollBarInset = Enum.ScrollBarInset.ScrollBar
}
local config = { MinSize = Vector2.new(400, 0) }

local function _(p1)
	local Number: number? = tonumber(p1)
	
	return if Number == nil or Number < 1 then nil else math.floor(Number)
end

local _ = function(p1): string
	return if p1 == nil then "" else tostring(p1)
end

return function(p1)
	-- upvalues: UseViewModelModule (copy), TypedReactModule (copy), JsonDocumentPaneModule (copy), InputPaneModule (copy), HydrationPaneModule (copy), MappingsPaneModule (copy), ErrorsPaneModule (copy), View (copy), Text (copy), FieldsModule (copy), _UDim (copy), TopBarModule (copy), SegmentedControl (copy), list (copy), InputSize (copy), DragHandleModule (copy), config (copy), PreviewErrorBoundaryModule (copy), ScrollView (copy), Scroll (copy), SduiNodeModule (copy)
	local ViewModel = p1.viewModel
	local UseViewModelModuleResult = UseViewModelModule(ViewModel)
	local UseViewModelModuleResultResult = UseViewModelModuleResult(ViewModel.dropdownFocus)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(340)
	local UseRefResult = TypedReactModule.useRef(340)
	local UseResult = TypedReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy), UseBindingResult2 (copy)
		local ClampedValue = math.clamp(UseRefResult.current + p2, 240, 720)
		UseRefResult.current = ClampedValue
		UseBindingResult2(ClampedValue)
	end, { UseBindingResult2 })
	local UseViewModelModuleResultResult1 = UseViewModelModuleResult(ViewModel.mode)
	local UseViewModelModuleResultResult2 = UseViewModelModuleResult(ViewModel.pane)
	local UseViewModelModuleResultResult3 = UseViewModelModuleResult(ViewModel.canvasSize)
	local UseViewModelModuleResultResult4 = UseViewModelModuleResult(ViewModel.errors)
	local UseViewModelModuleResultResult5 = UseViewModelModuleResult(ViewModel.previewRoot)
	local UseViewModelModuleResultResult6 = UseViewModelModuleResult(ViewModel.previewKey)
	local UseViewModelModuleResultResult7 = UseViewModelModuleResult(ViewModel.stickyHeader)
	local YOffset: number = UseViewModelModuleResult(ViewModel.topInset)
	local Element = if UseViewModelModuleResultResult2 == "template" then TypedReactModule.createElement(JsonDocumentPaneModule, {
		rowsLabel = "Template",
		emptyLabel = "Pick a template above, or write its Hub JSON here.",
		editorLabel = "Template Hub JSON: { <componentName> = { props, shared } }",
		editedRowKey = "edited",
		rows = UseViewModelModuleResult(ViewModel.templateRows),
		onReset = ViewModel.onTemplateReset,
		text = UseViewModelModuleResult(ViewModel.templateText),
		parseError = UseViewModelModuleResult(ViewModel.templateParseError),
		onTextChanged = ViewModel.onTemplateTextChanged,
		onTextCommitted = ViewModel.onTemplateTextCommitted
	}) elseif UseViewModelModuleResultResult2 == "entries" then TypedReactModule.createElement(JsonDocumentPaneModule, {
		rowsLabel = "Page entries and the template each RCT resolves to",
		emptyLabel = "Pick a mock API config above, or write page entries here.",
		editorLabel = "Page entries JSON: [ { pageEntry = { identifier, robloxComponent }, inputData } ]",
		placeholder = "[ { \"pageEntry\": { \"identifier\": \"a\", \"robloxComponent\": \"MyRct\" }, \"inputData\": { \"staticContent\": {} } } ]",
		editedRowKey = "edited",
		rows = UseViewModelModuleResult(ViewModel.entryRows),
		onReset = ViewModel.onEntriesReset,
		text = UseViewModelModuleResult(ViewModel.entriesText),
		parseError = UseViewModelModuleResult(ViewModel.entriesParseError),
		onTextChanged = ViewModel.onEntriesTextChanged,
		onTextCommitted = ViewModel.onEntriesTextCommitted
	}) elseif UseViewModelModuleResultResult2 == "input" then TypedReactModule.createElement(InputPaneModule, {
		rows = UseViewModelModuleResult(ViewModel.inputRows),
		text = UseViewModelModuleResult(ViewModel.inputText),
		parseError = UseViewModelModuleResult(ViewModel.inputParseError),
		onTextChanged = ViewModel.onInputTextChanged,
		onTextCommitted = ViewModel.onInputTextCommitted
	}) elseif UseViewModelModuleResultResult2 == "hydration" then TypedReactModule.createElement(HydrationPaneModule, {
		reads = UseViewModelModuleResult(ViewModel.hydrationReads),
		text = UseViewModelModuleResult(ViewModel.hydrationText),
		parseError = UseViewModelModuleResult(ViewModel.hydrationParseError),
		onTextChanged = ViewModel.onHydrationTextChanged,
		onTextCommitted = ViewModel.onHydrationTextCommitted,
		onReadAdded = ViewModel.onHydrationReadAdded
	}) elseif UseViewModelModuleResultResult2 == "mappings" then TypedReactModule.createElement(MappingsPaneModule, {
		locationFocus = UseViewModelModuleResultResult.displayLocation,
		environment = UseViewModelModuleResult(ViewModel.environment),
		mappingSource = UseViewModelModuleResult(ViewModel.mappingSource),
		onMappingSourceSelected = ViewModel.onMappingSourceSelected,
		draftConfigs = UseViewModelModuleResult(ViewModel.draftConfigs),
		draftOwnerId = UseViewModelModuleResult(ViewModel.draftOwnerId),
		onDraftOwnerIdChanged = ViewModel.onDraftOwnerIdChanged,
		selectedDraftName = UseViewModelModuleResult(ViewModel.selectedDraftName),
		onDraftSelected = ViewModel.onDraftSelected,
		displayLocations = UseViewModelModuleResult(ViewModel.displayLocations),
		displayLocationChoices = UseViewModelModuleResult(ViewModel.displayLocationChoices),
		displayLocation = UseViewModelModuleResult(ViewModel.displayLocation),
		onDisplayLocationSelected = ViewModel.onDisplayLocationSelected,
		pickableRcts = UseViewModelModuleResult(ViewModel.pickableRcts),
		activeRct = UseViewModelModuleResult(ViewModel.activeRct),
		onActiveRctSelected = ViewModel.onActiveRctSelected,
		templates = UseViewModelModuleResult(ViewModel.templateIndex),
		overrides = UseViewModelModuleResult(ViewModel.overrides),
		onOverrideChanged = ViewModel.onOverrideChanged
	}) else TypedReactModule.createElement(ErrorsPaneModule, { entries = UseViewModelModuleResultResult4 })
	local _UDim1: UDim = if UseViewModelModuleResultResult3.width == nil then UDim.new(1, 0) else UDim.new(0, UseViewModelModuleResultResult3.width)
	local Width = UseViewModelModuleResultResult3.width
	local config1 = {
		label = "",
		placeholder = "width",
		layoutOrder = 2,
		value = if Width == nil then "" else tostring(Width),
		onCommit = function(p2)
			-- upvalues: ViewModel (copy), UseViewModelModuleResultResult3 (copy)
			local Number: number? = tonumber(p2)
			ViewModel.onCanvasSizeChanged({
				width = if Number == nil or Number < 1 then nil else math.floor(Number),
				height = UseViewModelModuleResultResult3.height
			})
		end,
		width = _UDim
	}
	local Height = UseViewModelModuleResultResult3.height
	
	return TypedReactModule.createElement(View, {
		tag = "col size-full-0 auto-y clip bg-surface-0 data-testid=SduiTemplatePreviewView"
	}, {
		CanvasBar = TypedReactModule.createElement(View, {
			tag = "row align-y-center gap-medium size-full-0 auto-y padding-x-large padding-y-small",
			LayoutOrder = 1
		}, {
			Label = TypedReactModule.createElement(Text, {
				Text = "Canvas size (px, blank fills)",
				tag = "auto-xy text-caption-small content-muted",
				LayoutOrder = 1
			}),
			Width = TypedReactModule.createElement(FieldsModule.CommittedTextInput, config1),
			Times = TypedReactModule.createElement(Text, {
				Text = "×",
				tag = "auto-xy text-caption-small content-muted",
				LayoutOrder = 3
			}),
			Height = TypedReactModule.createElement(FieldsModule.CommittedTextInput, {
				label = "",
				placeholder = "height",
				layoutOrder = 4,
				value = if Height == nil then "" else tostring(Height),
				onCommit = function(p2)
					-- upvalues: ViewModel (copy), UseViewModelModuleResultResult3 (copy)
					local Number: number? = tonumber(p2)
					ViewModel.onCanvasSizeChanged({
						width = UseViewModelModuleResultResult3.width,
						height = if Number == nil or Number < 1 then nil else math.floor(Number)
					})
				end,
				width = _UDim
			})
		}),
		TopBar = TypedReactModule.createElement(TopBarModule, {
			environmentFocus = UseViewModelModuleResultResult.environment,
			rootRctFocus = UseViewModelModuleResultResult.rootRct,
			entryFocus = UseViewModelModuleResultResult.entry,
			mode = UseViewModelModuleResultResult1,
			onModeSelected = ViewModel.onModeSelected,
			environment = UseViewModelModuleResult(ViewModel.environment),
			onEnvironmentSelected = ViewModel.onEnvironmentSelected,
			ownerId = if UseViewModelModuleResultResult1 == "template" then UseViewModelModuleResult(ViewModel.templateOwnerId) else UseViewModelModuleResult(ViewModel.mockOwnerId),
			onOwnerIdChanged = if UseViewModelModuleResultResult1 == "template" then ViewModel.onTemplateOwnerIdChanged else ViewModel.onMockOwnerIdChanged,
			templateIndex = UseViewModelModuleResult(ViewModel.templateIndex),
			selectedTemplateId = UseViewModelModuleResult(ViewModel.selectedTemplateId),
			onTemplateSelected = ViewModel.onTemplateSelected,
			mockConfigs = UseViewModelModuleResult(ViewModel.mockConfigs),
			selectedMockId = UseViewModelModuleResult(ViewModel.selectedMockId),
			onMockSelected = ViewModel.onMockSelected,
			rctChoices = UseViewModelModuleResult(ViewModel.rctChoices),
			rootRct = UseViewModelModuleResult(ViewModel.rootRct),
			onRctSelected = ViewModel.onRctSelected,
			entryChoices = UseViewModelModuleResult(ViewModel.entryChoices),
			entryIndex = UseViewModelModuleResult(ViewModel.entryIndex),
			onEntrySelected = ViewModel.onEntrySelected,
			statusText = UseViewModelModuleResult(ViewModel.statusText)
		}),
		Body = TypedReactModule.createElement(View, {
			tag = "row size-full-0 clip",
			LayoutOrder = 3,
			Size = UDim2.new(1, 0, 0, 640)
		}, {
			EditPane = TypedReactModule.createElement(View, {
				tag = "col gap-small padding-x-large",
				LayoutOrder = 1,
				Size = UseBindingResult:map(function(XOffset): UDim2
					return UDim2.new(0, XOffset, 1, 0)
				end)
			}, {
				Tabs = TypedReactModule.createElement(SegmentedControl, {
					LayoutOrder = 1,
					segments = UseViewModelModuleResult(ViewModel.paneTabs),
					value = UseViewModelModuleResultResult2,
					onActivated = function(p2)
						-- upvalues: list (upval), ViewModel (copy)
						for _, value in list do
							if value == p2 then
								ViewModel.onPaneSelected(value)
							end
						end
					end,
					size = InputSize.XSmall
				}),
				Editor = TypedReactModule.createElement(View, { tag = "col fill size-full-0", LayoutOrder = 2 }, Element)
			}),
			Handle = TypedReactModule.createElement(DragHandleModule, { layoutOrder = 2, onDrag = UseResult }),
			Canvas = TypedReactModule.createElement(View, {
				tag = "col fill",
				LayoutOrder = 3,
				Size = UDim2.fromScale(0, 1)
			}, {
				Constraint = TypedReactModule.createElement("UISizeConstraint", config),
				Sticky = if UseViewModelModuleResultResult7 == nil then nil else TypedReactModule.createElement(View, {
					tag = "col auto-y data-testid=StickyHeader",
					LayoutOrder = 1,
					Size = UDim2.new(_UDim1, UDim.new(0, 0))
				}, TypedReactModule.createElement(PreviewErrorBoundaryModule, {
					key = UseViewModelModuleResultResult6,
					onCaught = ViewModel.onRenderFailed
				}, TypedReactModule.createElement(UseViewModelModuleResultResult7.component.react(), { viewModel = UseViewModelModuleResultResult7.viewModel }))),
				Scroller = TypedReactModule.createElement(ScrollView, {
					tag = "fill size-full-0",
					LayoutOrder = 2,
					scroll = Scroll,
					scrollingFrameRef = ViewModel.onCanvasScroller
				}, {
					Stack = TypedReactModule.createElement("UIListLayout", {
						FillDirection = Enum.FillDirection.Vertical,
						SortOrder = Enum.SortOrder.LayoutOrder
					}),
					TopInset = if YOffset > 0 then TypedReactModule.createElement("Frame", {
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						LayoutOrder = 1,
						Size = UDim2.new(1, 0, 0, YOffset)
					}) else nil,
					Preview = TypedReactModule.createElement(View, {
						tag = "data-testid=PreviewFrame",
						ClipsDescendants = true,
						LayoutOrder = 2,
						AutomaticSize = if UseViewModelModuleResultResult3.height == nil then Enum.AutomaticSize.Y else Enum.AutomaticSize.None,
						Size = UDim2.new(_UDim1, if UseViewModelModuleResultResult3.height == nil then UDim.new(0, 0) else UDim.new(0, UseViewModelModuleResultResult3.height))
					}, {
						Boundary = TypedReactModule.createElement(PreviewErrorBoundaryModule, {
							key = UseViewModelModuleResultResult6,
							onCaught = ViewModel.onRenderFailed
						}, if UseViewModelModuleResultResult5 == nil then nil else TypedReactModule.createElement(SduiNodeModule, {
							key = UseViewModelModuleResultResult6,
							node = UseViewModelModuleResultResult5
						}))
					})
				})
			})
		})
	})
end