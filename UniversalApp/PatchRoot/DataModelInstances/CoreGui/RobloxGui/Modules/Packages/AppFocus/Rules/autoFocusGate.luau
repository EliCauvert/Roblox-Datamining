local SelectionModule = require(script:FindFirstAncestor("AppFocus").Parent.AppFocus.Selection)
local PrecedenceModule = require(script.Parent.precedence)

local function atOnceTarget(p1, Owner, Entry, Scope)
	-- upvalues: PrecedenceModule (copy), SelectionModule (copy)
	local Entry1 = Entry[1]
	
	return if Owner == nil or not PrecedenceModule.autoFocusOf(Owner, Scope) or p1.inputStore.getPreferredInput(Scope) ~= "Directional" and p1.inputStore.getLastInputMode(Scope) ~= "Focus" or p1.inputStore.getGamepadCursorEnabled(Scope) or Entry1 == nil or not SelectionModule.isLive(Entry1) then nil else Entry1
end

return {
	apply = function(p1, p2)
		-- upvalues: SelectionModule (copy), atOnceTarget (copy)
		local Owner = p2.owner
		
		for _, value in p1.scopes.list do
			table.insert(p2.ownedRoots, value.options.root)
		end
		local Inverted: boolean = SelectionModule.isLive(p2.selection) and not SelectionModule.isLiveInsideAny(p2.selection, p2.ownedRoots)
		p2.shouldRefocus = Owner ~= nil and (Owner.isRefocusPending and (#p2.targets > 0 and not Inverted))
		
		if p2.shouldRefocus then
			Owner.isRefocusPending = false
		end
		p2.shouldFocusAtOnce = not p2.isHeld and (if p2.didTargetsChange then atOnceTarget(p1, Owner, p2.targets, p2.scope) ~= nil and not Inverted else p2.shouldRefocus and (atOnceTarget(p1, Owner, p2.targets, p2.scope) ~= nil and not Inverted))
	end,
	atOnceTarget = atOnceTarget,
	inForeignOverlay = function(p3): boolean
		-- upvalues: SelectionModule (copy)
		return SelectionModule.isLive(p3.selection) and not SelectionModule.isLiveInsideAny(p3.selection, p3.ownedRoots)
	end,
	shouldAutoFocus = function(_, p3): boolean
		-- upvalues: PrecedenceModule (copy), SelectionModule (copy)
		return not p3.isHeld and (p3.owner ~= nil and (PrecedenceModule.autoFocusOf(p3.owner, false) and (if p3.isDirectional then not p3.isCursorEnabled and (not SelectionModule.isLiveInsideAny(p3.selection, p3.targets) and not (SelectionModule.isLive(p3.selection) and not SelectionModule.isLiveInsideAny(p3.selection, p3.ownedRoots))) else p3.lastInputMode == "Focus" and (not p3.isCursorEnabled and (not SelectionModule.isLiveInsideAny(p3.selection, p3.targets) and not (SelectionModule.isLive(p3.selection) and not SelectionModule.isLiveInsideAny(p3.selection, p3.ownedRoots)))))))
	end
}