local Parent = script:FindFirstAncestor("DesignTokens").Parent
local SignalsModule = require(Parent.Signals)
local HostScopedModule = require(Parent.Host.hostScoped)
local MessageBusModule = require(Parent.MessageBus.messageBus)
local DesignTokensErrorsModule = require(script.Parent.Generated.DesignTokensErrors)
local config = {
	light = "light",
	dark = "dark",
	systemLight = "systemLight",
	systemDark = "systemDark"
}
local config1 = { systemLight = "systemLight", systemDark = "systemDark" }

local function findItem(SystemTheme)
	for _, enum in Enum:GetEnums() do
		if tostring(enum) == "SystemThemeValue" then
			for _, enumItem in enum:GetEnumItems() do
				if enumItem.Name == SystemTheme or enumItem.Value == SystemTheme then
					return enumItem
				end
			end
		end
	end
	return nil
end

local function _(p1, p2)
	-- upvalues: DesignTokensErrorsModule (copy)
	local Success, Result = pcall(p2)
	
	if Success then
		return Result
	else
		DesignTokensErrorsModule.report("systemTheme", (tostring(Result)))
		
		return p1
	end
end

local function isAvailable()
	-- upvalues: DesignTokensErrorsModule (copy)
	local Success, Result = pcall(function()
		local SystemThemeService = game:GetService("SystemThemeService")
		
		return SystemThemeService ~= nil and SystemThemeService:isSystemThemeAvailable()
	end)
	
	if Success then
		return Result
	else
		DesignTokensErrorsModule.report("systemTheme", (tostring(Result)))
		
		return false
	end
end

local _ = function()
	-- upvalues: DesignTokensErrorsModule (copy), config1 (copy)
	local Success, Result = pcall(function()
		local SystemThemeService = game:GetService("SystemThemeService")
		
		return SystemThemeService ~= nil and SystemThemeService:isSystemThemeAvailable()
	end)
	local v1 = nil
	
	if Success then
		v1 = Result
	else
		DesignTokensErrorsModule.report("systemTheme", (tostring(Result)))
		v1 = false
	end
	if not v1 then
		return nil
	end
	local Success1, Result1 = pcall(function()
		-- upvalues: config1 (upval)
		local SystemThemeService = game:GetService("SystemThemeService")
		
		return if SystemThemeService == nil then nil else config1[SystemThemeService:getSystemTheme().Name]
	end)
	
	if Success1 then
		return Result1
	else
		DesignTokensErrorsModule.report("systemTheme", (tostring(Result1)))
		
		return nil
	end
end

local function setTheme(p1)
	-- upvalues: findItem (copy), DesignTokensErrorsModule (copy)
	local Success, Result = pcall(function(): boolean
		-- upvalues: findItem (upval), p1 (copy)
		local SystemThemeService = game:GetService("SystemThemeService")
		local Item = findItem(p1)
		
		if SystemThemeService == nil or Item == nil then
			return false
		else
			SystemThemeService:setTheme(Item)
			
			return true
		end
	end)
	
	if Success then
		return Result
	else
		DesignTokensErrorsModule.report("systemTheme", (tostring(Result)))
		
		return false
	end
end

return HostScopedModule("DesignTokens.SystemTheme", function(_)
	-- upvalues: SignalsModule (copy), DesignTokensErrorsModule (copy), config1 (copy), MessageBusModule (copy), findItem (copy), config (copy), isAvailable (copy), setTheme (copy)
	local CreateSignalFunction = SignalsModule.createSignal
	local Success, Result = pcall(function()
		local SystemThemeService = game:GetService("SystemThemeService")
		
		return SystemThemeService ~= nil and SystemThemeService:isSystemThemeAvailable()
	end)
	local v1 = nil
	
	if Success then
		v1 = Result
	else
		DesignTokensErrorsModule.report("systemTheme", (tostring(Result)))
		v1 = false
	end
	local v2 = nil
	if v1 then
		local Success1, Result1 = pcall(function()
			-- upvalues: config1 (upval)
			local SystemThemeService = game:GetService("SystemThemeService")
			
			return if SystemThemeService == nil then nil else config1[SystemThemeService:getSystemTheme().Name]
		end)
		
		if Success1 then
			v2 = Result1
		else
			DesignTokensErrorsModule.report("systemTheme", (tostring(Result1)))
			v2 = nil
		end
	else
		v2 = nil
	end
	local Signal, Signal2 = CreateSignalFunction(v2)
	local Tbl = {}
	
	local function onSetTheme(Callback1)
		-- upvalues: MessageBusModule (upval), findItem (upval), config (upval), DesignTokensErrorsModule (upval), Tbl (copy)
		local Success, Result = pcall(function()
			-- upvalues: MessageBusModule (upval), findItem (upval), config (upval), Callback1 (copy)
			return MessageBusModule.subscribe(MessageBusModule.getMessageId("SystemTheme", "systemThemeSetTheme"), function(p1)
				-- upvalues: findItem (upval), config (upval), Callback1 (upval)
				local Item = findItem(if type(p1) == "table" then p1.SystemTheme else nil)
				local Entry = if Item == nil then nil else config[Item.Name]
				
				if Entry ~= nil then
					Callback1(Entry)
				end
			end)
		end)
		local Callback = nil
		
		if Success then
			Callback = Result
		else
			DesignTokensErrorsModule.report("systemTheme", (tostring(Result)))
			Callback = nil
		end
		if Callback == nil then
			return function() end
		else
			local function disconnectOnce()
				-- upvalues: Tbl (upval), disconnectOnce (copy), Callback (copy)
				if Tbl[disconnectOnce] ~= nil then
					Tbl[disconnectOnce] = nil
					Callback()
					
					return
				end
			end
			
			Tbl[disconnectOnce] = true
			
			return disconnectOnce
		end
	end
	
	local Success2, Result2 = pcall(function()
		-- upvalues: config1 (upval), Signal2 (copy)
		local SystemThemeService = game:GetService("SystemThemeService")
		
		if SystemThemeService == nil or not SystemThemeService:isSystemThemeAvailable() then
			return nil
		else
			local OnLuaThemeUpdatedConnection = SystemThemeService.OnLuaThemeUpdated:Connect(function(Theme)
				-- upvalues: config1 (upval), Signal2 (upval)
				local Entry = config1[Theme.Name]
				
				if Entry ~= nil then
					Signal2(Entry)
				end
			end)
			
			return function()
				-- upvalues: OnLuaThemeUpdatedConnection (copy)
				OnLuaThemeUpdatedConnection:Disconnect()
			end
		end
	end)
	local Callback = nil
	
	if Success2 then
		Callback = Result2
	else
		DesignTokensErrorsModule.report("systemTheme", (tostring(Result2)))
		Callback = nil
	end
	return {
		isAvailable = isAvailable,
		systemTheme = Signal,
		setTheme = setTheme,
		onSetTheme = onSetTheme,
		dispose = function()
			-- upvalues: Tbl (copy), Callback (copy)
			for i in table.clone(Tbl) do
				i()
			end
			if Callback ~= nil then
				Callback()
			end
		end
	}
end)