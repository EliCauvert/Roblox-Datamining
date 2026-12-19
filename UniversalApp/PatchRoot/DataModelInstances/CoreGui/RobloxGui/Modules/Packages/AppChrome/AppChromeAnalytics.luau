local Parent = script:FindFirstAncestor("AppChrome").Parent
local AppChromeTelemetryModule = require(script.Parent.Generated.AppChromeTelemetry)
local SendAppNavIsVisibleChangedFunction = AppChromeTelemetryModule.sendAppNav_IsVisibleChanged
local SendAppNavIsVisibleChangedStatFunction = AppChromeTelemetryModule.sendAppNav_IsVisibleChangedStat
local SendAppNavPlacementChangedFunction = AppChromeTelemetryModule.sendAppNav_PlacementChanged
local SendAppNavSwitchTabFunction = AppChromeTelemetryModule.sendAppNav_SwitchTab
local SendAppNavSwitchTabStatFunction = AppChromeTelemetryModule.sendAppNav_SwitchTabStat
local config = { bottom = "Bottom", rail = "Left" }

return table.freeze({
	create = function(Callback)
		-- upvalues: Parent (copy), SendAppNavSwitchTabStatFunction (copy), SendAppNavSwitchTabFunction (copy), SendAppNavIsVisibleChangedStatFunction (copy), SendAppNavIsVisibleChangedFunction (copy), config (copy), SendAppNavPlacementChangedFunction (copy)
		local Config = nil
		local Config1 = nil
		local Previous_placement = nil
		local Device_tier = nil
		
		local function _()
			-- upvalues: Device_tier (ref), Callback (copy)
			if Device_tier == nil and Callback ~= nil then
				Device_tier = Callback()
			end
			return Device_tier
		end
		
		return {
			switchTabStart = function(PreviousPage, NextPage)
				-- upvalues: Config (ref), Parent (upval)
				Config = {
					previousPage = PreviousPage,
					nextPage = NextPage,
					startTime = require(Parent.Host.RuntimeHost).getRuntimeHost().clock.now()
				}
			end,
			switchTabEnd = function(Current_page)
				-- upvalues: Config (ref), Parent (upval), SendAppNavSwitchTabStatFunction (upval), Device_tier (ref), Callback (copy), SendAppNavSwitchTabFunction (upval)
				local Config1 = Config
				
				if Config1 == nil then return end
				Config = nil
				
				if Current_page ~= Config1.nextPage then return end
				local ScaledNowResult = (require(Parent.Host.RuntimeHost).getRuntimeHost().clock.now() - Config1.startTime) * 1000
				local config = {
					previous_page = Config1.previousPage,
					current_page = Current_page
				}
				
				if Device_tier == nil and Callback ~= nil then
					Device_tier = Callback()
				end
				config.device_tier = Device_tier
				SendAppNavSwitchTabStatFunction(ScaledNowResult, config)
				SendAppNavSwitchTabFunction({
					previous_page = Config1.previousPage,
					current_page = Current_page,
					duration = ScaledNowResult
				})
			end,
			visibilityStart = function(Value)
				-- upvalues: Config1 (ref), Parent (upval)
				Config1 = {
					value = Value,
					startTime = require(Parent.Host.RuntimeHost).getRuntimeHost().clock.now()
				}
			end,
			visibilityEnd = function(Is_visible)
				-- upvalues: Config1 (ref), Parent (upval), SendAppNavIsVisibleChangedStatFunction (upval), Device_tier (ref), Callback (copy), SendAppNavIsVisibleChangedFunction (upval)
				local Config = Config1
				
				if Config == nil then return end
				Config1 = nil
				
				if Is_visible ~= Config.value then return end
				local ScaledNowResult = (require(Parent.Host.RuntimeHost).getRuntimeHost().clock.now() - Config.startTime) * 1000
				local config = { is_visible = Is_visible }
				
				if Device_tier == nil and Callback ~= nil then
					Device_tier = Callback()
				end
				config.device_tier = Device_tier
				SendAppNavIsVisibleChangedStatFunction(ScaledNowResult, config)
				SendAppNavIsVisibleChangedFunction({ is_visible = Is_visible, duration = ScaledNowResult })
			end,
			placement = function(p1)
				-- upvalues: config (upval), Previous_placement (ref), SendAppNavPlacementChangedFunction (upval)
				local Entry = config[p1]
				
				if Entry ~= Previous_placement then
					SendAppNavPlacementChangedFunction({
						previous_placement = Previous_placement,
						current_placement = Entry
					})
					Previous_placement = Entry
					
					return
				end
			end
		}
	end
})