local Parent = script:FindFirstAncestor("AppShell").Parent
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SignalsReactModule = require(Parent.SignalsReact)
local UseMeasureBeforeShowModule = require(Parent.LayoutCore.View.React.useMeasureBeforeShow)
local BleedBeyondEdgeModule = require(script.Parent.bleedBeyondEdge)
local UseEntryHandleModule = require(script.Parent.useEntryHandle)
local UseFocusFrameRefModule = require(script.Parent.useFocusFrameRef)
local UseOverlayFunction = TypedFoundationHooksReactModule.useOverlay
local UseTokensFunction = TypedFoundationHooksReactModule.useTokens
local _Vector2 = Vector2.new(120, 160)

local function CompanionCard(p1)
	-- upvalues: UseTokensFunction (copy), SignalsReactModule (copy), TypedReactModule (copy), BleedBeyondEdgeModule (copy), _Vector2 (copy), UseFocusFrameRefModule (copy), UseEntryHandleModule (copy), UseMeasureBeforeShowModule (copy), FoundationModule (copy)
	local Layout = p1.layout
	local Entry = p1.surface.entry
	local Companion = p1.surface.companion
	local Medium = UseTokensFunction().Padding.Medium
	local UseSignalBindingResult = SignalsReactModule.useSignalBinding(TypedReactModule.useCallback(function(p2)
		-- upvalues: Companion (copy), Layout (copy), Medium (copy), BleedBeyondEdgeModule (upval), _Vector2 (upval)
		local PresentationResult = Companion.presentation(p2)
		local SafeAreaResult = Layout.safeArea(p2)
		local Largest = math.max(0, Medium - SafeAreaResult.right)
		local Largest1 = math.max(0, Medium - SafeAreaResult.top)
		local Largest2 = math.max(0, Medium - SafeAreaResult.bottom)
		
		if PresentationResult == "expanded" and Layout.companionFillsViewport(p2) then
			local BleedBeyondEdgeModuleResult = BleedBeyondEdgeModule(SafeAreaResult)
			
			return {
				anchorPoint = Vector2.zero,
				position = UDim2.fromOffset(0, -BleedBeyondEdgeModuleResult.top),
				size = UDim2.new(1, 0, 1, BleedBeyondEdgeModuleResult.top + BleedBeyondEdgeModuleResult.bottom),
				screenPosition = UDim2.fromOffset(0, BleedBeyondEdgeModuleResult.top),
				screenSize = UDim2.new(1, 0, 1, -(BleedBeyondEdgeModuleResult.top + BleedBeyondEdgeModuleResult.bottom))
			}
		else
			return {
				anchorPoint = Vector2.new(1, 0),
				position = UDim2.new(1, -Largest, 0, Largest1),
				size = if PresentationResult == "expanded" then UDim2.new(0, 416, 1, -(Largest1 + Largest2)) else UDim2.fromOffset(_Vector2.X, _Vector2.Y),
				screenPosition = UDim2.new(),
				screenSize = UDim2.fromScale(1, 1)
			}
		end
	end, { Layout, Medium, Companion }))
	local FocusFrames = Layout.focusFrames
	local UseFocusFrameRefModuleResult = UseFocusFrameRefModule(TypedReactModule.useCallback(function(p2)
		-- upvalues: FocusFrames (copy)
		return FocusFrames.setCompanion(p2)
	end, { FocusFrames }))
	local Transient = Layout.shell.registry.getTransient(Entry.name, Entry.element)
	local UseEntryHandleModuleResult = UseEntryHandleModule(Layout, Entry, { sheet = true })
	local UseMeasureBeforeShowModuleResult = UseMeasureBeforeShowModule(Layout.reveal(Entry))
	
	return TypedReactModule.createElement("Frame", {
		Active = true,
		AnchorPoint = UseSignalBindingResult:map(function(p2)
			return p2.anchorPoint
		end),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UseSignalBindingResult:map(function(p2)
			return p2.position
		end),
		Size = UseSignalBindingResult:map(function(p2)
			return p2.size
		end),
		ref = UseFocusFrameRefModuleResult,
		[TypedReactModule.Tag] = "data-testid=CompanionCard"
	}, {
		Body = TypedReactModule.createElement(FoundationModule.View, {
			tag = "bg-surface-100",
			ClipsDescendants = true,
			Size = UDim2.fromScale(1, 1),
			cornerRadius = if SignalsReactModule.useSignalState(TypedReactModule.useCallback(function(p2)
				-- upvalues: Companion (copy), Layout (copy)
				return Companion.presentation(p2) == "expanded" and Layout.companionFillsViewport(p2)
			end, { Companion, Layout })) then 0 else 8
		}, {
			Screen = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Position = TypedReactModule.useMemo(function()
					-- upvalues: UseSignalBindingResult (copy)
					return UseSignalBindingResult:map(function(p2)
						return p2.screenPosition
					end)
				end, { UseSignalBindingResult }),
				Size = TypedReactModule.useMemo(function()
					-- upvalues: UseSignalBindingResult (copy)
					return UseSignalBindingResult:map(function(p2)
						return p2.screenSize
					end)
				end, { UseSignalBindingResult }),
				Visible = UseMeasureBeforeShowModuleResult.visible,
				ref = UseMeasureBeforeShowModuleResult.ref,
				[TypedReactModule.Tag] = "data-testid=CompanionScreen"
			}, {
				Screen = if Transient then p1.renderEntry(UseEntryHandleModuleResult, Transient) else nil
			})
		})
	})
end

return TypedReactModule.memo(function(p1)
	-- upvalues: SignalsReactModule (copy), UseOverlayFunction (copy), ReactRobloxModule (copy), TypedReactModule (copy), CompanionCard (copy)
	local Layout = p1.layout
	local UseSignalStateResult = SignalsReactModule.useSignalState(if p1.layer == "app" then Layout.appCompanion else Layout.contextCompanion)
	local UseOverlayResult = UseOverlayFunction()
	
	return if UseSignalStateResult == nil or UseOverlayResult == nil then nil else ReactRobloxModule.createPortal(TypedReactModule.createElement("Frame", {
		Active = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Selectable = false,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 3,
		[TypedReactModule.Tag] = "data-testid=CompanionLayer"
	}, {
		Card = TypedReactModule.createElement(CompanionCard, {
			key = UseSignalStateResult.entry.key,
			layout = Layout,
			renderEntry = p1.renderEntry,
			layer = p1.layer,
			surface = UseSignalStateResult
		})
	}), UseOverlayResult)
end)