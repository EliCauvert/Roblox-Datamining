local AppThemeKeys = script:FindFirstAncestor("AppThemeKeys")
local SignalsModule = require(AppThemeKeys.Parent.Signals)
local AppThemeKeysExperimentsModule = require(AppThemeKeys.Generated.AppThemeKeysExperiments)
local ParseStoredThemeModule = require(AppThemeKeys.parseStoredTheme)
local ForcedThemeNameModule = require(AppThemeKeys.forcedThemeName)
local ResolveStoredColorModeChoiceModule = require(AppThemeKeys.resolveStoredColorModeChoice)
local ResolveDefaultColorModeModule = require(AppThemeKeys.resolveDefaultColorMode)
local config = { systemLight = true, systemDark = true }

local function _(p1, p2)
	return if p1 == "Light" then "light" elseif p1 == "Dark" then "dark" else p2
end

return function(p1)
	-- upvalues: SignalsModule (copy), ParseStoredThemeModule (copy), ForcedThemeNameModule (copy), ResolveDefaultColorModeModule (copy), AppThemeKeysExperimentsModule (copy), ResolveStoredColorModeChoiceModule (copy), config (copy)
	local Host = p1.host
	local Keys = p1.keys
	local SystemTheme = p1.systemTheme
	local List = {}
	
	local function _(UserId)
		-- upvalues: List (copy)
		for i = #List, 1, -1 do
			if List[i].userId == UserId then
				return List[i]
			end
		end
		return nil
	end
	
	local function waitingChoice(ValuesUserId)
		-- upvalues: List (copy)
		local Entry = nil
		for i = #List, 1, -1 do
			Entry = List[i]
			
			if Entry.choice ~= nil and Entry.userId == ValuesUserId then
				return Entry.choice
			end
		end
		return nil
	end
	
	local function request(Light, Choice)
		-- upvalues: Keys (copy), List (copy), SystemTheme (copy)
		local config = {
			isAfterDraw = false,
			name = Light,
			userId = Keys.getValuesUserId(false),
			choice = Choice
		}
		table.insert(List, config)
		
		if not SystemTheme.setTheme(Light) then
			table.remove(List, table.find(List, config))
		end
	end
	
	local OnSetThemeResult = SystemTheme.onSetTheme(function(Name)
		-- upvalues: List (copy), Keys (copy), Host (copy), p1 (copy)
		local v1 = nil
		
		for i, value in List do
			if value.name == Name then
				v1 = value
				
				for _ = 1, i do
					table.remove(List, 1)
				end
				break
			end
		end
		local ValuesUserId = Keys.getValuesUserId(false)
		
		if v1 ~= nil and v1.userId ~= ValuesUserId then return end
		local UserIdResult = Host.identity.userId(false)
		
		if UserIdResult ~= nil and ValuesUserId == UserIdResult then
			Keys.setDeviceLevelTheme(Name)
		end
		if v1 == nil or v1.choice ~= nil or v1.isAfterDraw then
			for _, value1 in List do
				value1.isAfterDraw = true
			end
			p1.applyAtSafePoint()
		end
	end)
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: Keys (copy), SystemTheme (copy), ParseStoredThemeModule (upval), waitingChoice (copy), ForcedThemeNameModule (upval), Host (copy), ResolveDefaultColorModeModule (upval), AppThemeKeysExperimentsModule (upval), ResolveStoredColorModeChoiceModule (upval), request (copy)
		local ValuesUserId = Keys.getValuesUserId(p2)
		
		if ValuesUserId == nil or not SystemTheme.isAvailable() then return end
		local ParseDeviceLevelThemeResult = ParseStoredThemeModule.parseDeviceLevelTheme(Keys.getDeviceLevelTheme(false))
		local WaitingChoiceResult = waitingChoice(ValuesUserId)
		
		if ParseDeviceLevelThemeResult == nil and WaitingChoiceResult == nil and ForcedThemeNameModule(Host, false) == nil then
			local _, ResolveDefaultColorModeModuleResult2 = ResolveDefaultColorModeModule(Host, false)
			
			if ResolveDefaultColorModeModuleResult2 then
				AppThemeKeysExperimentsModule.DefaultTheme.logExposure()
			end
		end
		local WaitingChoiceResult1 = WaitingChoiceResult or ResolveStoredColorModeChoiceModule(false)
		
		if WaitingChoiceResult1 == nil then return end
		local SystemThemeResult = SystemTheme.systemTheme(false)
		local Light = if WaitingChoiceResult1 == "Light" then "light" elseif WaitingChoiceResult1 == "Dark" then "dark" else SystemThemeResult
		
		if Light ~= nil then
			request(Light, WaitingChoiceResult)
		end
	end)
	local SystemThemeResult = SystemTheme.systemTheme(false)
	local Effect1 = SignalsModule.createEffect(function(p2)
		-- upvalues: SystemTheme (copy), SystemThemeResult (ref), Keys (copy), List (copy), config (upval), ParseStoredThemeModule (upval), request (copy)
		local SystemThemeResult1 = SystemTheme.systemTheme(p2)
		
		if SystemThemeResult1 == SystemThemeResult then return end
		SystemThemeResult = SystemThemeResult1
		local ValuesUserId = Keys.getValuesUserId(false)
		local v2 = nil
		
		for i = #List, 1, -1 do
			if List[i].userId ~= ValuesUserId then
				continue
			end
			v2 = List[i]
			break
		end
		local IsEntry = config[if v2 == nil then ParseStoredThemeModule.parseDeviceLevelTheme(Keys.getDeviceLevelTheme(false)) or "" else v2.name] == true
		
		if SystemThemeResult1 ~= nil and IsEntry then
			request(SystemThemeResult1, if v2 == nil then nil else v2.choice)
		end
	end)
	
	return {
		choose = function(Choice)
			-- upvalues: SystemTheme (copy), Keys (copy), p1 (copy), request (copy)
			if SystemTheme.isAvailable() then
				local SystemThemeResult = SystemTheme.systemTheme(false)
				local Light = if Choice == "Light" then "light" elseif Choice == "Dark" then "dark" else SystemThemeResult
				
				if Light ~= nil then
					request(Light, Choice)
				end
				return
			elseif Choice ~= "System" and Keys.getValuesUserId(false) ~= nil then
				Keys.setAuthenticatedTheme(if Choice == "Light" then "light" else "dark")
				p1.applyAtSafePoint()
			end
		end,
		stop = function()
			-- upvalues: Effect1 (copy), Effect (copy), OnSetThemeResult (copy)
			Effect1()
			Effect()
			OnSetThemeResult()
		end
	}
end