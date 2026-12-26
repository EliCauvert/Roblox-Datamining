-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local Parent = script:FindFirstAncestor("Components").Parent
local Parent1 = Parent.Parent
local FoundationModule = require(Parent1.Foundation)
local ReactModule = require(Parent1.React)
local UseCallbackFunction = ReactModule.useCallback
local UseRefFunction = ReactModule.useRef
local UseStateFunction = ReactModule.useState
local UseEffectFunction = ReactModule.useEffect
local MapFunction = require(Parent1.Dash).map
local _ = require(Parent.Components.InlineLayout.InlineLayoutElements.RenderableInlineElement)
local HardBreakElementModule = require(Parent.Components.InlineLayout.InlineLayoutElements.HardBreakElement)
local HoverContextModule = require(Parent.Components.InlineLayout.InlineLayoutElements.HoverContext)
local RenderInMeasuredFrameModule = require(Parent.Utils.renderInMeasuredFrame)
local MarkdownCoreModule = require(Parent1.MarkdownCore)
local View = FoundationModule.View
local Flags = MarkdownCoreModule.Flags
local FFlagDebugInlineLayout = game:DefineFastFlag("FFlagDebugInlineLayout", false)

local function layoutElements(Elements, X)
	-- upvalues: Flags (copy), HardBreakElementModule (copy), RenderInMeasuredFrameModule (copy), FFlagDebugInlineLayout (copy), MapFunction (copy), ReactModule (copy), View (copy)
	if #Elements == 0 then
		return {}
	end
	local Count: number = if Flags.FFlagMarkdownAssistantParity then #Elements * 4 + 100 else 100
	local List = {}
	local List1 = {}
	local X1 = X
	local v1: string? = nil
	local Index = 1
	local Count1 = 0
	local Flag = false
	
	local function flushRow()
		-- upvalues: List (copy), List1 (ref), X1 (ref), X (copy)
		table.insert(List, List1)
		List1 = {}
		X1 = X
	end
	while (Index <= #Elements or v1) and Count1 < Count do
		local v2 = v1 or Elements[Index]
		
		if v2 == HardBreakElementModule then
			Index += 1
			table.insert(List, List1)
			List1 = {}
			X1 = X
			Flag = false
		else
			if #List1 == 0 and Flag and v2.trimStart then
				local TrimStartResult = v2:trimStart()
				
				if TrimStartResult == nil then
					v1 = nil
					Index += 1
					Count1 += 1
					continue
				else
					v2 = TrimStartResult
				end
			end
			local Width = v2:getWidth()
			local CountList1 = #List1
			
			if Width <= X1 then
				table.insert(List1, RenderInMeasuredFrameModule(v2:render(Index, CountList1), Width, CountList1))
				X1 -= Width
				v1 = nil
				Index += 1
			else
				local Parts, Parts2 = v2:split(X1)
				
				if Parts:getWidth() <= X1 then
					table.insert(List1, RenderInMeasuredFrameModule(Parts:render(Index, CountList1), Parts:getWidth(), CountList1))
					v1 = Parts2
				elseif #List1 == 0 then
					if v2.canForceSplit then
						Parts, Parts2 = v2:split(X1, true)
					end
					table.insert(List1, RenderInMeasuredFrameModule(Parts:render(Index, CountList1), Parts:getWidth(), CountList1))
					v1 = Parts2
				else
					v1 = v2
				end
				if Flags.FFlagMarkdownAssistantParity and v1 == nil then
					Index += 1
				end
				table.insert(List, List1)
				List1 = {}
				X1 = X
				Flag = true
			end
			Count1 += 1
		end
	end
	if Count1 == Count and FFlagDebugInlineLayout then
		warn("InlineLayout: trying to wrap text across multiple lines and iterations cap is reached. Layout may be imperfect", `Desired width: {X}, elements: {#Elements}`, debug.traceback())
	end
	if #List1 > 0 then
		table.insert(List, List1)
	end
	return MapFunction(List, function(p1, LayoutOrder)
		-- upvalues: ReactModule (upval), View (upval)
		return ReactModule.createElement(View, {
			tag = "auto-xy row align-x-left",
			key = tostring(LayoutOrder),
			LayoutOrder = LayoutOrder
		}, p1)
	end)
end

return function(p1)
	-- upvalues: UseRefFunction (copy), FoundationModule (copy), UseStateFunction (copy), UseCallbackFunction (copy), layoutElements (copy), UseEffectFunction (copy), ReactModule (copy), HoverContextModule (copy), View (copy)
	local UseRefResult = UseRefFunction(nil)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseStateResult, UseStateResult2 = UseStateFunction({})
	local UseCallbackResult = UseCallbackFunction(function()
		-- upvalues: UseRefResult (copy), UseStateResult2 (copy), layoutElements (upval), p1 (copy)
		if UseRefResult.current == nil then return end
		if UseRefResult.current.AbsoluteSize.X ~= 0 then
			UseStateResult2(layoutElements(p1.Elements, UseRefResult.current.AbsoluteSize.X))
		end
	end, { p1.Elements })
	UseEffectFunction(UseCallbackResult, { UseCallbackResult })
	
	return ReactModule.createElement(HoverContextModule.Provider, nil, ReactModule.createElement(View, {
		tag = "size-full-0 auto-y",
		onAbsoluteSizeChanged = UseCallbackResult,
		ref = UseRefResult,
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = p1.HorizontalAlignment or Enum.HorizontalAlignment.Left,
			Padding = p1.VerticalPadding or UDim.new(0, UseTokensResult.Gap.Small)
		}
	}, UseStateResult))
end