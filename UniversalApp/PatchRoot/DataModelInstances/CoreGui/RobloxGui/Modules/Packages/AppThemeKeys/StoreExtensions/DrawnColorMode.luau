local AppThemeKeys = script:FindFirstAncestor("AppThemeKeys")
local Parent = AppThemeKeys.Parent
local SignalsModule = require(Parent.Signals)
local ThemeDriverModule = require(AppThemeKeys.ThemeDriver)
local ParseStoredThemeModule = require(AppThemeKeys.parseStoredTheme)
local ResolveColorModeChoiceModule = require(AppThemeKeys.resolveColorModeChoice)
local ResolveStoredColorModeChoiceModule = require(AppThemeKeys.resolveStoredColorModeChoice)
local config = { systemLight = "Light", systemDark = "Dark" }

return {
	api = function(p1, Host)
		-- upvalues: AppThemeKeys (copy), Parent (copy), ParseStoredThemeModule (copy), ResolveStoredColorModeChoiceModule (copy), ResolveColorModeChoiceModule (copy), SignalsModule (copy), ThemeDriverModule (copy), config (copy)
		local GetResult = require(AppThemeKeys.Generated.StateStores.ThemeKeysStateStore).get()
		local GetResult1 = require(Parent.DesignTokens.SystemTheme).get()
		local ParseLaunchColorModeResult = ParseStoredThemeModule.parseLaunchColorMode(GetResult.getLaunchColorMode(false))
		
		if ParseLaunchColorModeResult == nil then
			ParseLaunchColorModeResult = ResolveStoredColorModeChoiceModule(false) or "Dark"
			GetResult.setLaunchColorMode(ParseLaunchColorModeResult)
		end
		p1.setDrawnChoice(ParseLaunchColorModeResult)
		
		local function _(): boolean
			-- upvalues: ResolveColorModeChoiceModule (upval), p1 (copy), ResolveStoredColorModeChoiceModule (upval), GetResult (copy)
			local ResolveColorModeChoiceModuleResult = ResolveColorModeChoiceModule(false)
			
			if ResolveColorModeChoiceModuleResult == nil then
				return false
			end
			p1.setDrawnChoice(ResolveColorModeChoiceModuleResult)
			local ResolveStoredColorModeChoiceModuleResult = ResolveStoredColorModeChoiceModule(false)
			
			if ResolveStoredColorModeChoiceModuleResult ~= nil then
				GetResult.setLaunchColorMode(ResolveStoredColorModeChoiceModuleResult)
			end
			return true
		end
		
		local Effect = SignalsModule.createEffect(function(p2)
			-- upvalues: ResolveStoredColorModeChoiceModule (upval), GetResult (copy)
			local ResolveStoredColorModeChoiceModuleResult = ResolveStoredColorModeChoiceModule(p2)
			
			if ResolveStoredColorModeChoiceModuleResult ~= nil then
				GetResult.setLaunchColorMode(ResolveStoredColorModeChoiceModuleResult)
			end
		end)
		local PageColorModeOverride = nil
		local Effect1 = SignalsModule.createEffect(function(p2)
			-- upvalues: GetResult (copy), PageColorModeOverride (ref), ResolveColorModeChoiceModule (upval), p1 (copy), ResolveStoredColorModeChoiceModule (upval)
			local PageColorModeOverride1 = GetResult.getPageColorModeOverride(p2)
			
			if PageColorModeOverride1 ~= PageColorModeOverride then
				PageColorModeOverride = PageColorModeOverride1
				local ResolveColorModeChoiceModuleResult = ResolveColorModeChoiceModule(false)
				
				if ResolveColorModeChoiceModuleResult == nil then return end
				p1.setDrawnChoice(ResolveColorModeChoiceModuleResult)
				local ResolveStoredColorModeChoiceModuleResult = ResolveStoredColorModeChoiceModule(false)
				
				if ResolveStoredColorModeChoiceModuleResult ~= nil then
					GetResult.setLaunchColorMode(ResolveStoredColorModeChoiceModuleResult)
				end
			end
		end)
		local ValuesUserId = GetResult.getValuesUserId(false)
		local IsSignedOut = Host.identity.signInState(false) == "signedOut"
		local Flag = false
		local ValuesUserId1 = nil
		local Effect2 = SignalsModule.createEffect(function(p2)
			-- upvalues: Host (copy), GetResult (copy), ValuesUserId1 (ref), ValuesUserId (ref), Flag (ref), IsSignedOut (ref), ResolveColorModeChoiceModule (upval), p1 (copy), ResolveStoredColorModeChoiceModule (upval)
			local SignInStateResult = Host.identity.signInState(p2)
			local ValuesUserId2 = GetResult.getValuesUserId(p2)
			
			if SignInStateResult == "signedOut" then
				ValuesUserId1 = nil
			end
			if ValuesUserId2 ~= ValuesUserId then
				if ValuesUserId ~= nil and not Flag then
					ValuesUserId1 = ValuesUserId
				end
				if ValuesUserId2 == nil or ValuesUserId2 ~= ValuesUserId1 then
					Flag = Flag or (ValuesUserId ~= nil or IsSignedOut)
				else
					Flag = false
					ValuesUserId1 = nil
				end
				ValuesUserId = ValuesUserId2
			end
			local IsNotSignedIn: boolean = SignInStateResult ~= "unknown" and (SignInStateResult ~= "signedIn" or ValuesUserId2 == Host.identity.userId(p2))
			
			if Flag and IsNotSignedIn then
				local ResolveColorModeChoiceModuleResult = ResolveColorModeChoiceModule(false)
				local Flag1 = nil
				
				if ResolveColorModeChoiceModuleResult == nil then
					Flag1 = false
				else
					p1.setDrawnChoice(ResolveColorModeChoiceModuleResult)
					local ResolveStoredColorModeChoiceModuleResult = ResolveStoredColorModeChoiceModule(false)
					
					if ResolveStoredColorModeChoiceModuleResult ~= nil then
						GetResult.setLaunchColorMode(ResolveStoredColorModeChoiceModuleResult)
					end
					Flag1 = true
				end
				if Flag1 then
					Flag = false
					ValuesUserId1 = nil
				end
			end
			IsSignedOut = IsSignedOut or SignInStateResult == "signedOut"
		end)
		local OnHideResult = Host.lifecycle.onHide(function()
			-- upvalues: ResolveStoredColorModeChoiceModule (upval), GetResult (copy)
			local ResolveStoredColorModeChoiceModuleResult = ResolveStoredColorModeChoiceModule(false)
			
			if ResolveStoredColorModeChoiceModuleResult ~= nil then
				GetResult.setLaunchColorMode(ResolveStoredColorModeChoiceModuleResult)
			end
		end)
		local ThemeDriverModuleResult = ThemeDriverModule({
			host = Host,
			keys = GetResult,
			systemTheme = GetResult1,
			applyAtSafePoint = function()
				-- upvalues: ResolveColorModeChoiceModule (upval), p1 (copy), ResolveStoredColorModeChoiceModule (upval), GetResult (copy)
				local ResolveColorModeChoiceModuleResult = ResolveColorModeChoiceModule(false)
				
				if ResolveColorModeChoiceModuleResult == nil then return end
				p1.setDrawnChoice(ResolveColorModeChoiceModuleResult)
				local ResolveStoredColorModeChoiceModuleResult = ResolveStoredColorModeChoiceModule(false)
				
				if ResolveStoredColorModeChoiceModuleResult ~= nil then
					GetResult.setLaunchColorMode(ResolveStoredColorModeChoiceModuleResult)
				end
			end
		})
		
		return {
			getColorMode = SignalsModule.createComputed(function(p2)
				-- upvalues: p1 (copy), GetResult1 (copy), config (upval)
				local DrawnChoice = p1.getDrawnChoice(p2)
				
				if DrawnChoice == "Light" or DrawnChoice == "Dark" then
					return DrawnChoice
				else
					local SystemThemeResult = GetResult1.systemTheme(p2)
					
					return if SystemThemeResult == nil then "Light" else config[SystemThemeResult] or "Light"
				end
			end),
			chooseColorMode = ThemeDriverModuleResult.choose,
			stop = function()
				-- upvalues: ThemeDriverModuleResult (copy), OnHideResult (copy), Effect2 (copy), Effect1 (copy), Effect (copy)
				ThemeDriverModuleResult.stop()
				OnHideResult()
				Effect2()
				Effect1()
				Effect()
			end
		}
	end
}