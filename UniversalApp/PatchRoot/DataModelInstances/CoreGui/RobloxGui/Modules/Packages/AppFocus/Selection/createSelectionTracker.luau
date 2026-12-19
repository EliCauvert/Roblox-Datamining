local SignalsModule = require(script:FindFirstAncestor("AppFocus").Parent.Signals)
local ParentModule = require(script.Parent)

return function(p1, p2)
	-- upvalues: SignalsModule (copy), ParentModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Connection = nil
	local Tbl = {}
	local Tbl1 = {}
	local v1 = nil
	
	local function _(p3)
		-- upvalues: Tbl (copy)
		for i in table.clone(Tbl) do
			i(p3)
		end
	end
	
	local function track(Selection)
		-- upvalues: Connection (ref), Signal2 (copy), v1 (ref), ParentModule (upval), Signal (copy), Tbl (copy)
		if Connection ~= nil then
			Connection:Disconnect()
			Connection = nil
		end
		Signal2(Selection)
		v1.isTrackedInOwner = Selection ~= nil and (v1.ownerRoot ~= nil and ParentModule.isLiveInsideAny(Selection, { v1.ownerRoot }))
		
		if Selection ~= nil then
			local Connection1 = nil
			Connection1 = Selection.AncestryChanged:Connect(function()
				-- upvalues: ParentModule (upval), Selection (copy), Connection1 (ref), Connection (upval), Signal (upval), Tbl (upval), Signal2 (upval)
				if not ParentModule.isLive(Selection) then
					Connection1:Disconnect()
					
					if Connection == Connection1 then
						Connection = nil
					end
					if Signal(false) == Selection then
						for i in table.clone(Tbl) do
							i(Selection)
						end
						Signal2(nil)
					end
				end
			end)
			Connection = Connection1
		end
	end
	
	v1 = {
		autoFocused = nil,
		ownerRoot = nil,
		isTrackedInOwner = false,
		get = Signal,
		live = p1.getSelection,
		commit = function()
			-- upvalues: track (copy), p1 (copy)
			track(p1.getSelection())
		end,
		onRemoved = function(Key)
			-- upvalues: Tbl (copy)
			Tbl[Key] = true
			
			return function()
				-- upvalues: Tbl (upval), Key (copy)
				Tbl[Key] = nil
			end
		end,
		onChanged = function(Key)
			-- upvalues: Tbl1 (copy)
			Tbl1[Key] = true
			
			return function()
				-- upvalues: Tbl1 (upval), Key (copy)
				Tbl1[Key] = nil
			end
		end,
		destroy = function() end
	}
	track(p1.getSelection())
	local SubscribeResult = p2.focusedGuiObject:subscribe(function(_)
		-- upvalues: p1 (copy), Signal (copy), ParentModule (upval), Tbl (copy), v1 (ref), track (copy), Tbl1 (copy)
		local Selection = p1.getSelection()
		local SignalResult = Signal(false)
		
		if Selection == nil and SignalResult ~= nil and not ParentModule.isLive(SignalResult) then
			for i in table.clone(Tbl) do
				i(SignalResult)
			end
		end
		if Selection ~= v1.autoFocused then
			v1.autoFocused = nil
		end
		track(Selection)
		
		for i1 in table.clone(Tbl1) do
			i1(Selection)
		end
	end)
	
	function v1.destroy()
		-- upvalues: SubscribeResult (copy), Connection (ref)
		SubscribeResult:unsubscribe()
		
		if Connection ~= nil then
			Connection:Disconnect()
		end
	end
	
	return v1
end