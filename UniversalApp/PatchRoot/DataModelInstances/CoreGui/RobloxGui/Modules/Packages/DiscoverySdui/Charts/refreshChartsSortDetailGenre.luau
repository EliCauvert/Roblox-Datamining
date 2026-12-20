local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local PromiseModule = require(Parent.Promise)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
local IsInFlightModule = require(Parent.SduiPage.isInFlight)
local RefreshSduiPageFromApiModule = require(Parent.SduiPage.refreshSduiPageFromApi)
local ChartsScopeFieldsModule = require(script.Parent.chartsScopeFields)

local function _(p1, p2)
	-- upvalues: GetSduiClientPageScopeModule (copy), ChartsScopeFieldsModule (copy)
	local SduiClientPageScopeModule = GetSduiClientPageScopeModule(p1)
	
	if p2 then
		SduiClientPageScopeModule.set(ChartsScopeFieldsModule.SafeGenre, SduiClientPageScopeModule.get(ChartsScopeFieldsModule.DesiredGenre))
		
		return
	else
		SduiClientPageScopeModule.set(ChartsScopeFieldsModule.DesiredGenre, SduiClientPageScopeModule.get(ChartsScopeFieldsModule.SafeGenre))
	end
end

return function(p1)
	-- upvalues: IsInFlightModule (copy), GetSduiClientPageScopeModule (copy), ChartsScopeFieldsModule (copy), RefreshSduiPageFromApiModule (copy), PromiseModule (copy)
	local ConfigKey = p1.configKey
	local SelectedGenre = p1.selectedGenre
	
	if typeof(ConfigKey) ~= "string" or ConfigKey == "" then
		return nil
	elseif typeof(SelectedGenre) ~= "string" or SelectedGenre == "" then
		return nil
	elseif IsInFlightModule(ConfigKey) then
		return nil
	else
		GetSduiClientPageScopeModule(ConfigKey).set(ChartsScopeFieldsModule.DesiredGenre, SelectedGenre)
		
		return RefreshSduiPageFromApiModule({ configKey = ConfigKey, loadTimer = p1.loadTimer }):andThen(function(Result)
			-- upvalues: PromiseModule (upval), ConfigKey (copy), GetSduiClientPageScopeModule (upval), ChartsScopeFieldsModule (upval)
			if typeof(Result) ~= "table" then
				return PromiseModule.reject("ChartsSortDetail genre refresh non-table result")
			elseif Result.isOk then
				local SduiClientPageScopeModule = GetSduiClientPageScopeModule(ConfigKey)
				SduiClientPageScopeModule.set(ChartsScopeFieldsModule.SafeGenre, SduiClientPageScopeModule.get(ChartsScopeFieldsModule.DesiredGenre))
				
				return PromiseModule.resolve(Result)
			else
				return PromiseModule.reject(Result)
			end
		end):catch(function(Err)
			-- upvalues: ConfigKey (copy), GetSduiClientPageScopeModule (upval), ChartsScopeFieldsModule (upval), PromiseModule (upval)
			local SduiClientPageScopeModule = GetSduiClientPageScopeModule(ConfigKey)
			SduiClientPageScopeModule.set(ChartsScopeFieldsModule.DesiredGenre, SduiClientPageScopeModule.get(ChartsScopeFieldsModule.SafeGenre))
			
			return PromiseModule.reject(Err)
		end)
	end
end