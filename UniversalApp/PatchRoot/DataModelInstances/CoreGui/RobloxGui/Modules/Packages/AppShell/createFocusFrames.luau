local Parent = script:FindFirstAncestor("AppShell").Parent
local PreRenderFunction = require(Parent.EngineSignals.engineMembers).preRender
local SignalsModule = require(Parent.Signals)
local CreateSignalMapModule = require(Parent.Data.createSignalMap)
local FirstSelectableFunction = require(Parent.AppFocus.Selection).firstSelectable

local function _()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	
	return Signal, function(p1)
		-- upvalues: Signal2 (copy), Signal (copy)
		Signal2(p1)
		
		return function()
			-- upvalues: Signal (upval), p1 (copy), Signal2 (upval)
			if Signal(false) == p1 then
				Signal2(nil)
			end
		end
	end
end

local _ = function()
	-- upvalues: CreateSignalMapModule (copy)
	local SignalMapModule = CreateSignalMapModule({})
	
	return SignalMapModule.get, function(p1, Ancestor)
		-- upvalues: SignalMapModule (copy)
		SignalMapModule.set(p1, Ancestor)
		
		return function()
			-- upvalues: SignalMapModule (upval), p1 (copy), Ancestor (copy)
			if SignalMapModule.get(false)[p1] == Ancestor then
				SignalMapModule.set(p1, nil)
			end
		end
	end
end

local _ = function()
	-- upvalues: CreateSignalMapModule (copy)
	local SignalMapModule = CreateSignalMapModule({})
	
	return SignalMapModule.get, function(p1, p2)
		-- upvalues: SignalMapModule (copy)
		SignalMapModule.set(p1, p2)
		
		return function()
			-- upvalues: SignalMapModule (upval), p1 (copy), p2 (copy)
			if SignalMapModule.get(false)[p1] == p2 then
				SignalMapModule.set(p1, nil)
			end
		end
	end
end

return function()
	-- upvalues: SignalsModule (copy), CreateSignalMapModule (copy), FirstSelectableFunction (copy), PreRenderFunction (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local Signal3, Signal2_2 = SignalsModule.createSignal(0)
	
	local function bump()
		-- upvalues: Signal2_2 (copy), Signal3 (copy), Signal2_1 (copy), Signal1 (copy)
		Signal2_2(Signal3(false) + 1)
		Signal2_1(Signal1(false) + 1)
	end
	
	local function onSelectableAdded(Descendant)
		-- upvalues: Signal2_2 (copy), Signal3 (copy), Signal2_1 (copy), Signal1 (copy)
		if Descendant:IsA("GuiObject") and Descendant.Selectable then
			Signal2_2(Signal3(false) + 1)
			Signal2_1(Signal1(false) + 1)
		end
	end
	
	local function _(Ancestor, Gui)
		-- upvalues: Signal2_2 (copy), Signal3 (copy), Signal2_1 (copy), Signal1 (copy), bump (copy)
		if Gui:IsA("GuiObject") and Gui.Selectable then
			Signal2_2(Signal3(false) + 1)
			Signal2_1(Signal1(false) + 1)
			
			if Gui:IsDescendantOf(Ancestor) then
				Gui.AncestryChanged:Once(bump)
			end
		end
	end
	
	local _ = function()
		-- upvalues: CreateSignalMapModule (upval), onSelectableAdded (copy), Signal2_2 (copy), Signal3 (copy), Signal2_1 (copy), Signal1 (copy), bump (copy)
		local SignalMapModule = CreateSignalMapModule({})
		
		local function v55(p1, Ancestor)
			-- upvalues: SignalMapModule (copy)
			SignalMapModule.set(p1, Ancestor)
			
			return function()
				-- upvalues: SignalMapModule (upval), p1 (copy), Ancestor (copy)
				if SignalMapModule.get(false)[p1] == Ancestor then
					SignalMapModule.set(p1, nil)
				end
			end
		end
		
		return SignalMapModule.get, function(p1, Ancestor)
			-- upvalues: v55 (copy), onSelectableAdded (upval), Signal2_2 (upval), Signal3 (upval), Signal2_1 (upval), Signal1 (upval), bump (upval)
			local Callback = v55(p1, Ancestor)
			local DescendantAddedConnection = Ancestor.DescendantAdded:Connect(onSelectableAdded)
			local DescendantRemovingConnection = Ancestor.DescendantRemoving:Connect(function(Descendant)
				-- upvalues: Ancestor (copy), Signal2_2 (upval), Signal3 (upval), Signal2_1 (upval), Signal1 (upval), bump (upval)
				if Descendant:IsA("GuiObject") and Descendant.Selectable then
					Signal2_2(Signal3(false) + 1)
					Signal2_1(Signal1(false) + 1)
					
					if Descendant:IsDescendantOf(Ancestor) then
						Descendant.AncestryChanged:Once(bump)
					end
				end
			end)
			
			return function()
				-- upvalues: DescendantAddedConnection (copy), DescendantRemovingConnection (copy), Callback (copy)
				DescendantAddedConnection:Disconnect()
				DescendantRemovingConnection:Disconnect()
				Callback()
			end
		end
	end
	
	local SignalMapModule = CreateSignalMapModule({})
	local Get = SignalMapModule.get
	
	local function SetHeaderBar(p1, Ancestor)
		-- upvalues: SignalMapModule (copy)
		SignalMapModule.set(p1, Ancestor)
		
		return function()
			-- upvalues: SignalMapModule (upval), p1 (copy), Ancestor (copy)
			if SignalMapModule.get(false)[p1] == Ancestor then
				SignalMapModule.set(p1, nil)
			end
		end
	end
	
	local Signal4, Signal2_3 = SignalsModule.createSignal(nil)
	
	local function SetNavigationBar(p1)
		-- upvalues: Signal2_3 (copy), Signal4 (copy)
		Signal2_3(p1)
		
		return function()
			-- upvalues: Signal4 (upval), p1 (copy), Signal2_3 (upval)
			if Signal4(false) == p1 then
				Signal2_3(nil)
			end
		end
	end
	
	local Signal5, Signal2_4 = SignalsModule.createSignal(nil)
	
	local function SetAuxiliary(p1)
		-- upvalues: Signal2_4 (copy), Signal5 (copy)
		Signal2_4(p1)
		
		return function()
			-- upvalues: Signal5 (upval), p1 (copy), Signal2_4 (upval)
			if Signal5(false) == p1 then
				Signal2_4(nil)
			end
		end
	end
	
	local SignalMapModule1 = CreateSignalMapModule({})
	local Get1 = SignalMapModule1.get
	
	local function SetEntry(p1, Ancestor)
		-- upvalues: SignalMapModule1 (copy)
		SignalMapModule1.set(p1, Ancestor)
		
		return function()
			-- upvalues: SignalMapModule1 (upval), p1 (copy), Ancestor (copy)
			if SignalMapModule1.get(false)[p1] == Ancestor then
				SignalMapModule1.set(p1, nil)
			end
		end
	end
	
	local SignalMapModule2 = CreateSignalMapModule({})
	local Get2 = SignalMapModule2.get
	
	local function SetTethered(p1, Ancestor)
		-- upvalues: SignalMapModule2 (copy)
		SignalMapModule2.set(p1, Ancestor)
		
		return function()
			-- upvalues: SignalMapModule2 (upval), p1 (copy), Ancestor (copy)
			if SignalMapModule2.get(false)[p1] == Ancestor then
				SignalMapModule2.set(p1, nil)
			end
		end
	end
	
	local SignalMapModule3 = CreateSignalMapModule({})
	
	local function v36(p1, Ancestor)
		-- upvalues: SignalMapModule3 (copy)
		SignalMapModule3.set(p1, Ancestor)
		
		return function()
			-- upvalues: SignalMapModule3 (upval), p1 (copy), Ancestor (copy)
			if SignalMapModule3.get(false)[p1] == Ancestor then
				SignalMapModule3.set(p1, nil)
			end
		end
	end
	
	local GetFunction = SignalMapModule3.get
	
	local function SetDefault(p1, Ancestor)
		-- upvalues: v36 (copy), onSelectableAdded (copy), Signal2_2 (copy), Signal3 (copy), Signal2_1 (copy), Signal1 (copy), bump (copy)
		local Callback = v36(p1, Ancestor)
		local DescendantAddedConnection = Ancestor.DescendantAdded:Connect(onSelectableAdded)
		local DescendantRemovingConnection = Ancestor.DescendantRemoving:Connect(function(Descendant)
			-- upvalues: Ancestor (copy), Signal2_2 (upval), Signal3 (upval), Signal2_1 (upval), Signal1 (upval), bump (upval)
			if Descendant:IsA("GuiObject") and Descendant.Selectable then
				Signal2_2(Signal3(false) + 1)
				Signal2_1(Signal1(false) + 1)
				
				if Descendant:IsDescendantOf(Ancestor) then
					Descendant.AncestryChanged:Once(bump)
				end
			end
		end)
		
		return function()
			-- upvalues: DescendantAddedConnection (copy), DescendantRemovingConnection (copy), Callback (copy)
			DescendantAddedConnection:Disconnect()
			DescendantRemovingConnection:Disconnect()
			Callback()
		end
	end
	
	local SignalMapModule4 = CreateSignalMapModule({})
	
	local function v39(p1, Ancestor)
		-- upvalues: SignalMapModule4 (copy)
		SignalMapModule4.set(p1, Ancestor)
		
		return function()
			-- upvalues: SignalMapModule4 (upval), p1 (copy), Ancestor (copy)
			if SignalMapModule4.get(false)[p1] == Ancestor then
				SignalMapModule4.set(p1, nil)
			end
		end
	end
	
	local Get3 = SignalMapModule4.get
	
	local function SetScreenDefault(p1, Ancestor)
		-- upvalues: v39 (copy), onSelectableAdded (copy), Signal2_2 (copy), Signal3 (copy), Signal2_1 (copy), Signal1 (copy), bump (copy)
		local Callback = v39(p1, Ancestor)
		local DescendantAddedConnection = Ancestor.DescendantAdded:Connect(onSelectableAdded)
		local DescendantRemovingConnection = Ancestor.DescendantRemoving:Connect(function(Descendant)
			-- upvalues: Ancestor (copy), Signal2_2 (upval), Signal3 (upval), Signal2_1 (upval), Signal1 (upval), bump (upval)
			if Descendant:IsA("GuiObject") and Descendant.Selectable then
				Signal2_2(Signal3(false) + 1)
				Signal2_1(Signal1(false) + 1)
				
				if Descendant:IsDescendantOf(Ancestor) then
					Descendant.AncestryChanged:Once(bump)
				end
			end
		end)
		
		return function()
			-- upvalues: DescendantAddedConnection (copy), DescendantRemovingConnection (copy), Callback (copy)
			DescendantAddedConnection:Disconnect()
			DescendantRemovingConnection:Disconnect()
			Callback()
		end
	end
	
	local Signal6, Signal2_5 = SignalsModule.createSignal(nil)
	
	local function SetNotification(p1)
		-- upvalues: Signal2_5 (copy), Signal6 (copy)
		Signal2_5(p1)
		
		return function()
			-- upvalues: Signal6 (upval), p1 (copy), Signal2_5 (upval)
			if Signal6(false) == p1 then
				Signal2_5(nil)
			end
		end
	end
	
	local Signal7, Signal2_6 = SignalsModule.createSignal(nil)
	
	local function SetNotificationTarget(p1)
		-- upvalues: Signal2_6 (copy), Signal7 (copy)
		Signal2_6(p1)
		
		return function()
			-- upvalues: Signal7 (upval), p1 (copy), Signal2_6 (upval)
			if Signal7(false) == p1 then
				Signal2_6(nil)
			end
		end
	end
	
	local Signal8, Signal2_7 = SignalsModule.createSignal(nil)
	
	local function SetCompanion(p1)
		-- upvalues: Signal2_7 (copy), Signal8 (copy)
		Signal2_7(p1)
		
		return function()
			-- upvalues: Signal8 (upval), p1 (copy), Signal2_7 (upval)
			if Signal8(false) == p1 then
				Signal2_7(nil)
			end
		end
	end
	
	local SignalMapModule5 = CreateSignalMapModule({})
	local GetFunction1 = SignalMapModule5.get
	
	local function SetPending(p1, p2)
		-- upvalues: SignalMapModule5 (copy)
		SignalMapModule5.set(p1, p2)
		
		return function()
			-- upvalues: SignalMapModule5 (upval), p1 (copy), p2 (copy)
			if SignalMapModule5.get(false)[p1] == p2 then
				SignalMapModule5.set(p1, nil)
			end
		end
	end
	
	local SignalMapModule6 = CreateSignalMapModule({})
	local GetFunction2 = SignalMapModule6.get
	
	return {
		root = Signal,
		headerBars = Get,
		navigationBar = Signal4,
		auxiliary = Signal5,
		entries = Get1,
		tethered = Get2,
		defaults = GetFunction,
		screenDefaults = Get3,
		notification = Signal6,
		notificationTarget = Signal7,
		companion = Signal8,
		selectableVersion = Signal1,
		hasControl = function(p1, Enabled): boolean
			-- upvalues: Signal3 (copy), GetFunction (copy), FirstSelectableFunction (upval)
			if Enabled ~= false and Enabled ~= nil then
				Signal3(Enabled)
			end
			local GetResultEntry = GetFunction(Enabled)[p1]
			
			return GetResultEntry ~= nil and FirstSelectableFunction(GetResultEntry) ~= nil
		end,
		isPending = function(p1, p2)
			-- upvalues: GetFunction1 (copy)
			local GetResultEntry = GetFunction1(p2)[p1]
			
			return GetResultEntry ~= nil and GetResultEntry(p2)
		end,
		layoutStep = function()
			-- upvalues: PreRenderFunction (upval)
			return PreRenderFunction()
		end,
		shown = function(p1, p2)
			-- upvalues: GetFunction2 (copy)
			local GetResultEntry = GetFunction2(p2)[p1]
			
			return GetResultEntry ~= nil and GetResultEntry(p2)
		end,
		setShown = function(p1, p2)
			-- upvalues: SignalMapModule6 (copy)
			SignalMapModule6.set(p1, p2)
			
			return function()
				-- upvalues: SignalMapModule6 (upval), p1 (copy), p2 (copy)
				if SignalMapModule6.get(false)[p1] == p2 then
					SignalMapModule6.set(p1, nil)
				end
			end
		end,
		setPending = SetPending,
		setRoot = function(p1)
			-- upvalues: Signal2 (copy)
			Signal2(p1)
		end,
		setHeaderBar = SetHeaderBar,
		setNavigationBar = SetNavigationBar,
		setAuxiliary = SetAuxiliary,
		setEntry = SetEntry,
		setTethered = SetTethered,
		setDefault = SetDefault,
		setScreenDefault = SetScreenDefault,
		setNotification = SetNotification,
		setNotificationTarget = SetNotificationTarget,
		setCompanion = SetCompanion
	}
end