local Parent = script:FindFirstAncestor("AppChromeContributions").Parent
local SignalsModule = require(Parent.Signals)
local StickyShortcutBarModule = require(script.Parent.stickyShortcutBar)

local function sameItem(Back, Back1): boolean
	if Back == nil or Back1 == nil then
		return Back == Back1
	end
	if Back.event ~= Back1.event or Back.labelKey ~= Back1.labelKey or #Back.keyCodes ~= #Back1.keyCodes then
		return false
	end
	for i, keyCode in Back.keyCodes do
		if keyCode ~= Back1.keyCodes[i] then
			return false
		end
	end
	return true
end

local function sameItems(p1, p2): boolean
	-- upvalues: sameItem (copy)
	if not sameItem(p1.back, p2.back) or #p1.right ~= #p2.right then
		return false
	end
	for i, value in p1.right do
		if not sameItem(value, p2.right[i]) then
			return false
		end
	end
	return true
end

return function()
	-- upvalues: Parent (copy), StickyShortcutBarModule (copy), SignalsModule (copy), sameItems (copy)
	local FocusManager = require(Parent.AppFocus.createFocusManager).getFocusManager()
	local GetActiveEventMapFunction = FocusManager.getActiveEventMap
	local v1 = require(Parent.Adaptivity.Input.getInputStore)()
	local GetHoldsFunction = require(Parent.AppFocus.createButtonHoldStore).getButtonHoldStore().getHolds
	local GetPreferredInputFunction = v1.getPreferredInput
	local GetIsTvRemoteFunction = v1.getIsTvRemote
	local t = {}
	
	return {
		holdProgress = function(Key)
			-- upvalues: StickyShortcutBarModule (upval), t (copy), SignalsModule (upval), GetHoldsFunction (copy)
			if not StickyShortcutBarModule.isHoldEvent(Key) then
				return nil
			end
			local Entry = t[Key]
			
			if Entry == nil then
				Entry = SignalsModule.createComputed(function(p3)
					-- upvalues: GetHoldsFunction (upval), Key (copy)
					local Hold = GetHoldsFunction(p3)[Key]
					
					return if Hold then Hold(p3) else 0
				end)
				t[Key] = Entry
			end
			return Entry
		end,
		items = SignalsModule.createComputed(function(p3)
			-- upvalues: StickyShortcutBarModule (upval), GetActiveEventMapFunction (copy), GetPreferredInputFunction (copy), GetIsTvRemoteFunction (copy)
			return StickyShortcutBarModule.items(GetActiveEventMapFunction(p3), GetPreferredInputFunction(p3), GetIsTvRemoteFunction(p3))
		end, sameItems),
		press = function(p3)
			-- upvalues: FocusManager (copy), StickyShortcutBarModule (upval)
			local Selection = FocusManager.getSelection(false)
			
			if Selection ~= nil then
				FocusManager.service:dispatchSyntheticEvent(p3.event, Selection, {
					immediateDispatch = true,
					KeyCode = p3.keyCodes[1],
					UserInputState = StickyShortcutBarModule.pressInputState(p3.event),
					UserInputType = Enum.UserInputType.None
				})
				
				return
			end
		end
	}
end