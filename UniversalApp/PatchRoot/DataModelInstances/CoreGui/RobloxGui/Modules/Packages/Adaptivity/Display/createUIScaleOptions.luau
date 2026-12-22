local SignalsModule = require(script:FindFirstAncestor("Adaptivity").Parent.Signals)

local function _()
	local GuiService = game:GetService("GuiService")
	local Success, Result = pcall(function()
		-- upvalues: GuiService (copy)
		return GuiService:GetUIScaleOptions()
	end)
	
	return if Success then Result else nil
end

local function equal(p1, p2): boolean
	if p1.savedHundredths ~= p2.savedHundredths or p1.autoHundredths ~= p2.autoHundredths or p1.selectedIndex ~= p2.selectedIndex or p1.defaultIndex ~= p2.defaultIndex or #p1.values ~= #p2.values then
		return false
	end
	for i, value in p1.values do
		if value ~= p2.values[i] or p1.enabled[i] ~= p2.enabled[i] then
			return false
		end
	end
	return true
end

local _ = function(Text: string, p3)
	local Match, Match2 = string.match(Text, "^(%d+):(%d+)$")
	local Number: number? = tonumber(Match)
	local Number1: number? = tonumber(Match2)
	
	return if Number == nil or Number1 == nil or not p3.enabled[Number] or p3.values[Number] ~= Number1 then nil else Number1
end

return function(Object)
	-- upvalues: SignalsModule (copy), equal (copy)
	local CreateSignalFunction = SignalsModule.createSignal
	local GuiService = game:GetService("GuiService")
	local Success, Result = pcall(function()
		-- upvalues: GuiService (copy)
		return GuiService:GetUIScaleOptions()
	end)
	local Signal, Signal2 = CreateSignalFunction(if Success then Result else nil)
	
	local function refresh()
		-- upvalues: Signal (copy), equal (upval), Signal2 (copy)
		local GuiService = game:GetService("GuiService")
		local Success, Result = pcall(function()
			-- upvalues: GuiService (copy)
			return GuiService:GetUIScaleOptions()
		end)
		local Result1 = if Success then Result else nil
		local SignalResult = Signal(false)
		
		if Result1 ~= nil and (SignalResult == nil or not equal(Result1, SignalResult)) then
			Signal2(Result1)
			
			return
		end
	end
	
	return table.freeze({
		getOptions = Signal,
		connect = function()
			-- upvalues: Signal (copy), equal (upval), Signal2 (copy), refresh (copy), Object (copy)
			local GuiService = game:GetService("GuiService")
			local Success, Result = pcall(function()
				-- upvalues: GuiService (copy)
				return GuiService:GetUIScaleOptions()
			end)
			local Result1 = if Success then Result else nil
			local SignalResult = Signal(false)
			
			if Result1 ~= nil and (SignalResult == nil or not equal(Result1, SignalResult)) then
				Signal2(Result1)
			end
			local List = {}
			local Connection = nil
			
			local function _()
				-- upvalues: Connection (ref), refresh (upval)
				if Connection ~= nil then
					Connection:Disconnect()
					Connection = nil
				end
				local CurrentCamera = game:GetService("Workspace").CurrentCamera
				
				if CurrentCamera ~= nil then
					Connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
				end
			end
			
			table.insert(List, Object:GetPropertyChangedSignal("UIScaleMultiplierHundredths"):Connect(refresh))
			table.insert(List, game:GetService("Workspace"):GetPropertyChangedSignal("CurrentCamera"):Connect(function()
				-- upvalues: Connection (ref), refresh (upval), Signal (upval), equal (upval), Signal2 (upval)
				if Connection ~= nil then
					Connection:Disconnect()
					Connection = nil
				end
				local CurrentCamera = game:GetService("Workspace").CurrentCamera
				
				if CurrentCamera ~= nil then
					Connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
				end
				local GuiService = game:GetService("GuiService")
				local Success, Result = pcall(function()
					-- upvalues: GuiService (copy)
					return GuiService:GetUIScaleOptions()
				end)
				local Result1 = if Success then Result else nil
				local SignalResult = Signal(false)
				
				if Result1 ~= nil then
					if SignalResult ~= nil and equal(Result1, SignalResult) then return end
					Signal2(Result1)
				end
			end))
			
			if Connection ~= nil then
				Connection:Disconnect()
				Connection = nil
			end
			local CurrentCamera = game:GetService("Workspace").CurrentCamera
			
			if CurrentCamera ~= nil then
				Connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
			end
			return function()
				-- upvalues: List (copy), Connection (ref)
				for _, Connection1 in List do
					Connection1:Disconnect()
				end
				if Connection ~= nil then
					Connection:Disconnect()
					Connection = nil
				end
			end
		end,
		selectMode = function(p3)
			local GuiService = game:GetService("GuiService")
			local Success, Result = pcall(function()
				-- upvalues: GuiService (copy)
				return GuiService:GetUIScaleOptions()
			end)
			local Result1 = if Success then Result else nil
			
			if Result1 == nil then return end
			local IsManual = p3 == "Manual"
			
			if IsManual == (Result1.savedHundredths ~= 0) then return end
			local Value = if IsManual then Result1.values[Result1.defaultIndex] else 0
			
			if Value ~= nil and (not IsManual or Value > 0) then
				game:GetService("GuiService"):SetUIScaleMultiplier(Value)
			end
		end,
		selectOption = function(Text: string)
			local GuiService = game:GetService("GuiService")
			local Success, Result = pcall(function()
				-- upvalues: GuiService (copy)
				return GuiService:GetUIScaleOptions()
			end)
			local Result1 = if Success then Result else nil
			
			if Result1 == nil or Result1.savedHundredths == 0 then return end
			local Match, Match2 = string.match(Text, "^(%d+):(%d+)$")
			local Number: number? = tonumber(Match)
			local Number1: number? = tonumber(Match2)
			local Number2 = if Number == nil or Number1 == nil or not Result1.enabled[Number] or Result1.values[Number] ~= Number1 then nil else Number1
			
			if Number2 ~= nil and Number2 ~= Result1.savedHundredths then
				game:GetService("GuiService"):SetUIScaleMultiplier(Number2)
			end
		end
	})
end