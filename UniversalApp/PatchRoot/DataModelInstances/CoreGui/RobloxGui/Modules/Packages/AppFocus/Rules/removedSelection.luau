local SelectionModule = require(script.Parent.Parent.Selection)
local AutoFocusGateModule = require(script.Parent.autoFocusGate)
local FocusRequestModule = require(script.Parent.focusRequest)
local PrecedenceModule = require(script.Parent.precedence)

local function refocusRemoved(p1, LastOwner, Targets, p2): boolean
	-- upvalues: FocusRequestModule (copy), AutoFocusGateModule (copy), SelectionModule (copy)
	if LastOwner == nil or LastOwner.isClosed then
		return false
	end
	local Request = p1.getRequest(false)
	
	if Request ~= nil and FocusRequestModule.holding(Request) then
		Request.isHeldRemoval = true
		
		return true
	end
	local AtOnceTargetResult = AutoFocusGateModule.atOnceTarget(p1, LastOwner, Targets, false)
	local FirstSelectableResult = if AtOnceTargetResult == nil then nil else SelectionModule.firstSelectable(AtOnceTargetResult, p2)
	
	if FirstSelectableResult == nil then
		return false
	else
		p1.autoFocusInto(FirstSelectableResult)
		
		return true
	end
end

local function refocusIfLeft(p1, Target, Object)
	-- upvalues: SelectionModule (copy), refocusRemoved (copy), PrecedenceModule (copy)
	local LiveResult = p1.selection.live()
	local LastOwner = p1.lastOwner
	
	if LiveResult ~= nil and SelectionModule.isInside(LiveResult, Object) and not Object:IsDescendantOf(Target) and SelectionModule.isLive(Target) and LastOwner ~= nil and LastOwner.options.root == Target then
		refocusRemoved(p1, LastOwner, PrecedenceModule.targetsOf(LastOwner, false), Object)
	end
end

local function _(p1)
	for _, rootMove in p1.rootMoves do
		rootMove:Disconnect()
	end
	table.clear(p1.rootMoves)
end

local function watchRoot(p2, Target)
	-- upvalues: SelectionModule (copy), refocusIfLeft (copy)
	local RootWatch = p2.rootWatch
	
	if Target == RootWatch.target then return end
	if RootWatch.connection ~= nil then
		RootWatch.connection:Disconnect()
		RootWatch.connection = nil
	end
	for _, rootMove in p2.rootMoves do
		rootMove:Disconnect()
	end
	table.clear(p2.rootMoves)
	RootWatch.target = Target
	
	if Target ~= nil then
		RootWatch.connection = Target.DescendantRemoving:Connect(function(Descendant)
			-- upvalues: p2 (copy), SelectionModule (upval), Target (copy), refocusIfLeft (upval)
			local LiveResult = p2.selection.live()
			
			if LiveResult == nil or not SelectionModule.isInside(LiveResult, Descendant) then return end
			if not Descendant:IsDescendantOf(Target) then
				refocusIfLeft(p2, Target, Descendant)
				
				return
			end
			if p2.rootMoves[Descendant] == nil then
				p2.rootMoves[Descendant] = Descendant.AncestryChanged:Connect(function()
					-- upvalues: p2 (upval), Descendant (copy), refocusIfLeft (upval), Target (upval)
					local RootMove = p2.rootMoves[Descendant]
					p2.rootMoves[Descendant] = nil
					
					if RootMove ~= nil then
						RootMove:Disconnect()
					end
					refocusIfLeft(p2, Target, Descendant)
				end)
			end
		end)
		
		return
	end
end

return {
	apply = function(p3, p4)
		-- upvalues: refocusRemoved (copy)
		if p3.isRemovedPending then
			p3.isRemovedPending = false
			
			if p4.selection == nil and refocusRemoved(p3, p4.owner, p4.targets, nil) then
				p4.selection = p3.selection.live()
			end
		end
	end,
	settle = function(p3, p4)
		-- upvalues: SelectionModule (copy), watchRoot (copy)
		local Selection = p3.selection
		local Root = if p4.owner then p4.owner.options.root else nil
		
		if Root ~= Selection.ownerRoot then
			Selection.ownerRoot = Root
			Selection.isTrackedInOwner = p4.selection ~= nil and (Root ~= nil and SelectionModule.isLiveInsideAny(p4.selection, { Root }))
		end
		watchRoot(p3, Root)
	end,
	start = function(p3)
		local OnRemovedResult = p3.selection.onRemoved(function(AutoFocused)
			-- upvalues: p3 (copy)
			if AutoFocused == p3.selection.autoFocused or p3.selection.isTrackedInOwner then
				p3.isRemovedPending = true
			end
		end)
		
		return function()
			-- upvalues: OnRemovedResult (copy), p3 (copy)
			OnRemovedResult()
			local RootWatch = p3.rootWatch
			
			if RootWatch.target == nil then return end
			if RootWatch.connection ~= nil then
				RootWatch.connection:Disconnect()
				RootWatch.connection = nil
			end
			for _, rootMove in p3.rootMoves do
				rootMove:Disconnect()
			end
			table.clear(p3.rootMoves)
			RootWatch.target = nil
		end
	end
}