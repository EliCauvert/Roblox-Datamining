local Parent = script:FindFirstAncestor("AppShell").Parent
local BoundsModule = require(Parent.Geometry.Bounds)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local Frozen = table.freeze({ top = 0, bottom = 0 })

return function(p1)
	-- upvalues: SignalsModule (copy), Frozen (copy), GetRuntimeHostFunction (copy), BoundsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(0)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal(nil)
	local Signal4, Signal2_3 = SignalsModule.createSignal(0)
	local Signal5, Signal2_4 = SignalsModule.createSignal(0)
	local Signal6, Signal2_5 = SignalsModule.createSignal(0)
	local InsetsSourcePlacement = nil
	local Signal7, Signal2_6 = SignalsModule.createSignal(0)
	local Signal8, Signal2_7 = SignalsModule.createSignal(false)
	local Frozen1 = Frozen
	local Tbl = nil
	local GetContentBleed = p1 and p1.getContentBleed
	
	local function readBleed()
		-- upvalues: Frozen1 (ref)
		return Frozen1
	end
	
	local Signal9, Signal2_8 = SignalsModule.createSignal(nil)
	local GetViewportSize = p1 and p1.getViewportSize
	local GetViewportOrigin = p1 and p1.getViewportOrigin
	local GetScreenBottomReservedHeight = p1 and p1.getScreenBottomReservedHeight or Signal7
	local GetPanelInset = p1 and p1.getPanelInset
	
	return {
		getHeight = Signal,
		getContentBounds = SignalsModule.createComputed(function(p2)
			-- upvalues: GetViewportSize (ref), GetRuntimeHostFunction (upval), GetViewportOrigin (copy), GetPanelInset (copy), Signal (copy), GetContentBleed (copy), GetScreenBottomReservedHeight (copy), Frozen1 (ref)
			if GetViewportSize == nil then
				GetViewportSize = GetRuntimeHostFunction().getDisplayStore().getViewportSize
			end
			local ViewportSize = GetViewportSize(p2)
			local ViewportOrigin = if GetViewportOrigin then GetViewportOrigin(p2) else Vector2.zero
			local PanelInset = if GetPanelInset then GetPanelInset(p2) else 0
			
			return {
				min = ViewportOrigin + Vector2.new(0, PanelInset + Signal(p2) - (if GetContentBleed then GetContentBleed().top else 0)),
				max = ViewportOrigin + Vector2.new(ViewportSize.X - PanelInset, ViewportSize.Y - PanelInset - GetScreenBottomReservedHeight(p2) + (if GetContentBleed then GetContentBleed() else Frozen1).bottom)
			}
		end, BoundsModule.equals),
		getScrollAwayHeight = Signal1,
		getLiveHeight = Signal3,
		getBottomInset = Signal4,
		getVisibleBottomInset = function(p2)
			-- upvalues: Signal4 (copy), GetContentBleed (copy), Frozen1 (ref)
			return Signal4(p2) - (if GetContentBleed then GetContentBleed() else Frozen1).bottom
		end,
		getLeftInset = Signal5,
		getPanelInset = Signal6,
		getInsetsSourcePlacement = function()
			-- upvalues: InsetsSourcePlacement (ref)
			return InsetsSourcePlacement
		end,
		getScreenBottomReservedHeight = Signal7,
		getScrollAway = Signal8,
		getContentBleed = GetContentBleed or readBleed,
		getSpotlightField = SignalsModule.createComputed(function(p2)
			-- upvalues: Signal9 (copy)
			local SignalResult = Signal9(p2)
			
			return if SignalResult then SignalResult(p2) else nil
		end),
		setHeight = function(p2)
			-- upvalues: Signal2 (copy)
			Signal2(p2)
		end,
		setScrollAwayHeight = function(p2)
			-- upvalues: Signal2_1 (copy)
			Signal2_1(p2)
		end,
		setLiveHeight = function(p2)
			-- upvalues: Signal2_2 (copy)
			Signal2_2(p2)
		end,
		setBottomInset = function(p2)
			-- upvalues: Signal2_3 (copy)
			Signal2_3(p2)
		end,
		setLeftInset = function(p2)
			-- upvalues: Signal2_4 (copy)
			Signal2_4(p2)
		end,
		setPanelInset = Signal2_5,
		setInsetsSourcePlacement = function(Value)
			-- upvalues: InsetsSourcePlacement (ref)
			InsetsSourcePlacement = Value
		end,
		setScreenBottomReservedHeight = function(p2)
			-- upvalues: Signal2_6 (copy)
			Signal2_6(p2)
		end,
		setScrollAway = function(p2)
			-- upvalues: Signal2_7 (copy)
			Signal2_7(p2)
		end,
		setContentBleed = function(p2)
			-- upvalues: Frozen1 (ref), Tbl (ref)
			if Frozen1.top == p2.top and Frozen1.bottom == p2.bottom then return end
			Frozen1 = table.freeze({ top = p2.top, bottom = p2.bottom })
			
			if Tbl then
				for _, value in table.clone(Tbl) do
					value(Frozen1)
				end
			end
		end,
		onContentBleed = function(Value)
			-- upvalues: Tbl (ref)
			local Tbl1 = Tbl or {}
			Tbl = Tbl1
			table.insert(Tbl1, Value)
			
			return function()
				-- upvalues: Tbl1 (copy), Value (copy)
				local FoundIndex: number? = table.find(Tbl1, Value)
				
				if FoundIndex then
					table.remove(Tbl1, FoundIndex)
				end
			end
		end,
		setSpotlightFieldSource = function(p3)
			-- upvalues: Signal2_8 (copy)
			Signal2_8(function()
				-- upvalues: p3 (copy)
				return p3
			end)
		end
	}
end