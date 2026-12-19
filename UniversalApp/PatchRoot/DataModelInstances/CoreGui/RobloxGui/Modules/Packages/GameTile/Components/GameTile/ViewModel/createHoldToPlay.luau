local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local CreateHoldGestureModule = require(Parent.AppFocus.createHoldGesture)

return function(p1, p2)
	-- upvalues: Parent (copy), CreateHoldGestureModule (copy), GetInputStoreModule (copy)
	local GetFunction = require(Parent.GamePlayButton.Generated.StateStores.LauncherStateStore).get
	local PlayButtonDataModule = require(Parent.GamePlayButton.playButtonData)
	
	local function launchFromHold()
		-- upvalues: p1 (copy), GetFunction (copy), PlayButtonDataModule (copy)
		local PeekInputsResult = p1.peekInputs()
		local HoldGamePlayIntentFunction = PeekInputsResult.holdGamePlayIntent
		GetFunction().press({
			eventContext = "HoldToPlayLauncher",
			source = "hold",
			universeId = PeekInputsResult.universeId,
			state = PlayButtonDataModule.state(false, PeekInputsResult.universeId, { isPlayableWhenLoading = false }),
			gamePlayIntent = if HoldGamePlayIntentFunction then HoldGamePlayIntentFunction() else nil,
			pageName = if p1.entry then p1.entry.name else nil
		})
	end
	
	local v1 = nil
	local UniverseId = nil
	
	return {
		refresh = function()
			-- upvalues: v1 (ref), p1 (copy), p2 (copy), UniverseId (ref), PlayButtonDataModule (copy), CreateHoldGestureModule (upval), GetInputStoreModule (upval), launchFromHold (copy)
			local v2 = v1
			v1 = nil
			
			if v2 then
				v2.stop()
			end
			local PeekInputsResult = p1.peekInputs()
			
			if not p2.isSelected(false) or PeekInputsResult.shouldDisableHoldToPlay then
				UniverseId = nil
				
				return
			end
			local UniverseId1 = p1.peekInputs().universeId
			
			if UniverseId ~= UniverseId1 then
				UniverseId = UniverseId1
				PlayButtonDataModule.fetch(UniverseId1)
			end
			local GuiObjectResult = p2.guiObject(false)
			
			if GuiObjectResult ~= nil then
				local HoldGestureModule = CreateHoldGestureModule({
					action = "HoldToPlay",
					suppressPressFrom = "intent",
					target = GuiObjectResult,
					shouldSuppress = function(): boolean
						-- upvalues: GetInputStoreModule (upval)
						return GetInputStoreModule().getLastInput(false) == "Directional"
					end,
					onHold = launchFromHold
				})
				v1 = HoldGestureModule
				HoldGestureModule.setSelected(true)
				
				return
			end
		end,
		stop = function()
			-- upvalues: v1 (ref)
			local v2 = v1
			v1 = nil
			
			if v2 then
				v2.stop()
			end
		end,
		consumePress = function()
			-- upvalues: v1 (ref)
			local v2 = v1
			
			return v2 ~= nil and v2.consumePress()
		end
	}
end