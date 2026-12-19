local SelectionModule = require(script.Parent.Parent.Selection)
local AutoFocusGateModule = require(script.Parent.autoFocusGate)
local PrecedenceModule = require(script.Parent.precedence)

return {
	apply = function(_, p1)
		-- upvalues: PrecedenceModule (copy)
		if p1.owner then
			local Owner = p1.owner
			local Selection = p1.selection
			
			if not Owner.isOriginTaken and not PrecedenceModule.holds(Owner, Selection) then
				Owner.isOriginTaken = true
				Owner.origin = Selection
			end
		end
	end,
	record = function(p1, Origin)
		-- upvalues: PrecedenceModule (copy)
		if not p1.isOriginTaken and not PrecedenceModule.holds(p1, Origin) then
			p1.isOriginTaken = true
			p1.origin = Origin
		end
	end,
	onClose = function(p1, p2, p3)
		-- upvalues: PrecedenceModule (copy), SelectionModule (copy), AutoFocusGateModule (copy)
		if not p3 then return end
		local Origin = p2.origin
		local Owner = if Origin == nil then nil else PrecedenceModule.findOwner(p1, false, Origin)
		
		if Origin ~= nil and SelectionModule.isLive(Origin) and (Owner == nil or PrecedenceModule.holds(Owner, Origin)) then
			p1.focusInto(Origin)
			
			return
		end
		local Owner1 = PrecedenceModule.findOwner(p1, false, nil)
		
		if Owner1 ~= nil and not Owner1.isOriginTaken and Origin ~= nil then
			Owner1.isOriginTaken = true
			Owner1.origin = Origin
		end
		local AtOnceTargetResult = if Owner1 then AutoFocusGateModule.atOnceTarget(p1, Owner1, PrecedenceModule.targetsOf(Owner1, false), false) else nil
		
		if AtOnceTargetResult == nil then
			p1.clearSelection()
			
			return
		else
			p1.autoFocusInto(AtOnceTargetResult)
		end
	end
}