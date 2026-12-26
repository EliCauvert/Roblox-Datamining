-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local View = FoundationModule.View
local UseCallbackFunction = ReactModule.useCallback
local _ = require(MomentsCommon.Types)

return function(p1)
	-- upvalues: ReactModule (copy), UseCallbackFunction (copy), View (copy), FoundationModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseCallbackResult = UseCallbackFunction(function(_, Current)
		-- upvalues: p1 (copy), UseRefResult1 (copy)
		if p1.containerRef and p1.containerRef.current then
			UseRefResult1.current = Current
		end
	end, { p1.containerRef })
	local UseCallbackResult1 = UseCallbackFunction(function(_, Current)
		-- upvalues: UseRefResult1 (copy), p1 (copy)
		if UseRefResult1.current == Current and p1.onActivated then
			p1.onActivated()
		end
		if p1.onDragEnd then
			p1.onDragEnd()
		end
	end, { p1.onActivated, p1.onDragEnd })
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactModule (upval), UseRefResult (copy), UseCallbackResult (copy), UseCallbackResult1 (copy)
		if p1.draggable then
			return ReactModule.createElement("UIDragDetector", {
				BoundingBehavior = Enum.UIDragDetectorBoundingBehavior.EntireObject,
				BoundingUI = p1.boundingUI,
				DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane,
				ref = UseRefResult,
				ReferenceUIInstance = p1.boundingUI,
				ResponseStyle = Enum.UIDragDetectorResponseStyle.Scale,
				[ReactModule.Event.DragStart] = UseCallbackResult,
				[ReactModule.Event.DragEnd] = UseCallbackResult1
			})
		else
			return nil
		end
	end, {
		p1.boundingUI,
		p1.draggable,
		UseCallbackResult,
		UseCallbackResult1
	})
	
	return ReactModule.createElement(View, {
		tag = "auto-xy anchor-center-center bg-contrast padding-medium position-center-center radius-medium",
		ref = p1.containerRef,
		onActivated = p1.onActivated,
		Position = p1.textOverlayEdit.position,
		Rotation = p1.textOverlayEdit.rotation,
		scale = p1.textOverlayEdit.scale * (p1.additionalScale or 1),
		sizeConstraint = { MaxSize = Vector2.new(300, math.huge) },
		stateLayer = {
			affordance = FoundationModule.Enums.StateLayerAffordance.None
		},
		ZIndex = p1.textOverlayEdit.zIndex
	}, {
		UIDragDetector = UseMemoResult,
		TextInput = ReactModule.createElement("TextBox", {
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundTransparency = 1,
			ClearTextOnFocus = false,
			ClipsDescendants = true,
			Font = p1.textOverlayEdit.textOverlayStyle.font,
			Interactable = p1.editable == true,
			Text = p1.textOverlayEdit.text,
			TextColor3 = p1.textOverlayEdit.textOverlayStyle.fontColor,
			TextSize = p1.textOverlayEdit.textOverlayStyle.fontSize,
			TextXAlignment = p1.textOverlayEdit.textOverlayStyle.textXAlignment,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextWrapped = true,
			Size = p1.size,
			ZIndex = p1.textOverlayEdit.zIndex,
			ref = p1.textBoxRef,
			[ReactModule.Change.Text] = p1.onTextChanged
		})
	})
end