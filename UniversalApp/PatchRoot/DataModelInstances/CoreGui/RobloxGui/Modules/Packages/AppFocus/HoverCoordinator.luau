local Parent = script:FindFirstAncestor("AppFocus").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local HoverCoordinatorModule = {
	new = function(p1)
		-- upvalues: SignalsModule (copy)
		local Signal, Signal2 = SignalsModule.createSignal(nil)
		local self = setmetatable({}, { __mode = "v" })
		local v1 = nil
		
		local function setHovered(p2)
			-- upvalues: Signal (copy), Signal2 (copy), self (copy)
			local SignalResult = Signal(false)
			
			if SignalResult == p2 then return end
			Signal2(p2)
			local SelfEntry = if SignalResult == nil then nil else self[SignalResult]
			
			if SelfEntry ~= nil then
				SelfEntry.set(false)
			end
			local SelfEntry1 = if p2 == nil then nil else self[p2]
			
			if SelfEntry1 ~= nil then
				SelfEntry1.set(true)
			end
		end
		
		local v2 = nil
		v2 = {
			getHoveredKey = Signal,
			isHovered = function(_, Key)
				-- upvalues: self (copy), SignalsModule (upval), Signal (copy)
				local SelfEntry = self[Key]
				
				if SelfEntry == nil then
					local Signal1, Signal2 = SignalsModule.createSignal(Signal(false) == Key)
					local v3 = nil
					v3 = {
						read = function(p2)
							-- upvalues: v3 (ref), Signal1 (copy)
							return Signal1(p2)
						end,
						set = Signal2
					}
					self[Key] = v3
					
					return v3.read
				else
					return SelfEntry.read
				end
			end,
			requestHover = function(_, p2)
				-- upvalues: Signal (copy), v1 (ref), setHovered (copy)
				if Signal(false) == p2 or v1 == p2 then return end
				if Signal(false) == nil or v1 ~= nil then
					v1 = nil
					setHovered(p2)
					
					return
				else
					v1 = p2
				end
			end,
			cancelHover = function(_, p2)
				-- upvalues: Signal (copy), v1 (ref), setHovered (copy)
				if Signal(false) == p2 then
					local v3 = v1
					v1 = nil
					setHovered(v3)
					
					return
				elseif v1 == p2 then
					v1 = nil
				end
			end,
			reset = function(_)
				-- upvalues: v1 (ref), Signal (copy), Signal2 (copy), self (copy)
				v1 = nil
				local SignalResult = Signal(false)
				
				if SignalResult == nil then return end
				Signal2(nil)
				local SelfEntry = if SignalResult == nil then nil else self[SignalResult]
				
				if SelfEntry ~= nil then
					SelfEntry.set(false)
				end
			end,
			dispose = p1.lifecycle.onExperienceLeave(function()
				-- upvalues: v2 (ref), v1 (ref), Signal (copy), Signal2 (copy), self (copy)
				v1 = nil
				local SignalResult = Signal(false)
				
				if SignalResult == nil then return end
				Signal2(nil)
				local SelfEntry = if SignalResult == nil then nil else self[SignalResult]
				
				if SelfEntry ~= nil then
					SelfEntry.set(false)
				end
			end)
		}
		
		return v2
	end
}
local AppFocusHoverCoordinator = HostScopedModule("AppFocus.hoverCoordinator", HoverCoordinatorModule.new)

function HoverCoordinatorModule.get()
	-- upvalues: AppFocusHoverCoordinator (copy)
	return AppFocusHoverCoordinator.get()
end

return HoverCoordinatorModule