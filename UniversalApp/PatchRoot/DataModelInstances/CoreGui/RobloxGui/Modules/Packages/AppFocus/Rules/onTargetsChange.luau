local SelectionModule = require(script.Parent.Parent.Selection)
local AutoFocusGateModule = require(script.Parent.autoFocusGate)
local PrecedenceModule = require(script.Parent.precedence)

local function surfaceOf(Entry)
	-- upvalues: SelectionModule (copy)
	local Entry1 = Entry[1]
	
	if Entry1 == nil then
		return nil
	end
	for _, value in Entry do
		if value ~= Entry1 and SelectionModule.isInside(Entry1, value) then
			Entry1 = value
		end
	end
	return Entry1
end

return {
	apply = function(p1, p2)
		-- upvalues: SelectionModule (copy), surfaceOf (copy), AutoFocusGateModule (copy), PrecedenceModule (copy)
		local Targets = p2.targets
		local Selection = p2.selection
		local LandedTarget = p1.landedTarget
		
		if LandedTarget ~= nil and p2.owner == p1.lastOwner and not p2.shouldRefocus and Selection ~= nil and SelectionModule.isLiveInsideAny(Selection, { LandedTarget }) then return end
		local SurfaceOfResult = surfaceOf(Targets)
		local Inverted = not SelectionModule.isLiveInsideAny(Selection, if SurfaceOfResult then { SurfaceOfResult } else {})
		
		if not p2.isHeld and not AutoFocusGateModule.inForeignOverlay(p2) and (p2.didTargetsChange and p2.isDirectional and Inverted or p2.shouldRefocus) and (not p2.isCursorEnabled and Selection ~= nil and #Targets > 0 and not SelectionModule.isLiveInsideAny(Selection, { Targets[1] })) then
			if p2.shouldFocusAtOnce then
				p1.autoFocusInto(Targets[1])
			elseif not p2.shouldRefocus or PrecedenceModule.holds(p2.owner, Selection) then
				p1.clearSelection()
			end
			p2.selection = p1.selection.live()
			p2.didMove = true
			
			return
		elseif p2.shouldFocusAtOnce and not SelectionModule.isLiveInsideAny(Selection, Targets) then
			p1.autoFocusInto(Targets[1])
			p2.selection = p1.selection.live()
			p2.didMove = true
		end
	end
}