local PrecedenceModule = require(script.Parent.precedence)

local function giveBack(p1)
	if not p1.isHandedOff then return end
	p1.isHandedOff = false
	local SavedSelectedObject = p1.savedSelectedObject
	p1.savedSelectedObject = nil
	
	if SavedSelectedObject == nil or p1.playerGuiInterface.getSelection() ~= nil then return end
	if SavedSelectedObject:IsDescendantOf(game:GetService("Players")) then
		p1.playerGuiInterface.setSelection(SavedSelectedObject)
	end
end

local function anyScopeTakesFocus(p1): boolean
	-- upvalues: PrecedenceModule (copy)
	local Selection = p1.coreGuiInterface.getSelection()
	
	for _, value in p1.scopes.list do
		if PrecedenceModule.autoFocusOf(value, false) or PrecedenceModule.holds(value, Selection) then
			return true
		end
	end
	return false
end

return {
	take = function(p2)
		if p2.isHandedOff then return end
		p2.isHandedOff = true
		p2.savedSelectedObject = p2.playerGuiInterface.getSelection()
		
		if p2.savedSelectedObject ~= nil then
			p2.playerGuiInterface.setSelection(nil)
		end
	end,
	onClose = function(p2)
		-- upvalues: anyScopeTakesFocus (copy), giveBack (copy)
		if not anyScopeTakesFocus(p2) then
			giveBack(p2)
		end
	end
}