local Parent = script:FindFirstAncestor("AppFocus").Parent
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SelectionModule = require(Parent.AppFocus.Selection)

local function _(p1)
	local Copy = table.clone(p1.scopes.list)
	table.sort(Copy, function(A, B): boolean
		local IsIsModal = A.options.isModal == true
		
		return if IsIsModal == (B.options.isModal == true) then B.order < A.order else IsIsModal
	end)
	
	return Copy
end

local function findOwner(p1, Scope, Selection)
	-- upvalues: SelectionModule (copy)
	local Copy = table.clone(p1.scopes.list)
	table.sort(Copy, function(A, B): boolean
		local IsIsModal = A.options.isModal == true
		
		return if IsIsModal == (B.options.isModal == true) then B.order < A.order else IsIsModal
	end)
	
	for _, value in Copy do
		local AutoFocusFunction = value.options.autoFocus
		
		if AutoFocusFunction ~= nil and (if typeof(AutoFocusFunction) == "boolean" then AutoFocusFunction else AutoFocusFunction(Scope)) or SelectionModule.isLiveInsideAny(Selection, { value.options.root }) then
			return value
		end
	end
	return nil
end

return {
	apply = function(p2, p3)
		-- upvalues: findOwner (copy), TypedTutilsModule (copy)
		local Owner = findOwner(p2, p3.scope, p3.selection)
		p3.owner = Owner
		local TargetsResult = nil
		
		if Owner then
			local Scope = p3.scope
			local TargetsFunction = Owner.options.targets
			TargetsResult = if TargetsFunction then TargetsFunction(Scope) else { Owner.options.root }
		else
			TargetsResult = {}
		end
		p3.targets = TargetsResult
		p3.didTargetsChange = Owner ~= p2.lastOwner or not TypedTutilsModule.shallowEqual(p3.targets, p2.lastTargets)
	end,
	autoFocusOf = function(p2, p3)
		local AutoFocusFunction = p2.options.autoFocus
		
		return AutoFocusFunction ~= nil and (if typeof(AutoFocusFunction) == "boolean" then AutoFocusFunction else AutoFocusFunction(p3))
	end,
	targetsOf = function(p2, p3)
		local TargetsFunction = p2.options.targets
		
		return if TargetsFunction then TargetsFunction(p3) else { p2.options.root }
	end,
	holds = function(p2, p3)
		-- upvalues: SelectionModule (copy)
		return SelectionModule.isLiveInsideAny(p3, { p2.options.root })
	end,
	findOwner = findOwner
}