-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local Parent = script:FindFirstAncestor("VrSpatialUi").Parent
local OtterModule = require(Parent.Otter)
local _ = require(Parent.Observable)

local function _pendingHideAnimation() end

local Config = {
	Default = { dampingRatio = 1, frequency = 4.5 },
	Slower = { dampingRatio = 1, frequency = 0.66 }
}
local Module = {}
Module.__index = Module

function Module.checkIfAnimateNeeded(p1, CurrentGoal): boolean
	return CurrentGoal ~= p1._currentGoal
end

function Module.hideAndBlockAnimationUntilLookBackAgain(p1)
	p1._ignoreAnimateShow = true
	p1:animateHideIfNeeded(true)
end

function Module.animateHideIfNeeded(p1, p2)
	-- upvalues: _pendingHideAnimation (copy), Config (copy)
	if not p2 then
		p1._ignoreAnimateShow = false
	end
	if p1:checkIfAnimateNeeded(1) and (not p1._pendingHideAnimation or p1._pendingHideAnimation == _pendingHideAnimation) then
		p1._currentGoal = 1
		p1:animateToGoal(p1._currentGoal, Config.Slower)
	end
end

function Module.animateShowIfNeeded(p1)
	-- upvalues: Config (copy), _pendingHideAnimation (copy)
	if p1:checkIfAnimateNeeded(0) and not p1._ignoreAnimateShow then
		p1:cancelPendingTaskIfNeeded()
		p1._currentGoal = 0
		p1:animateToGoal(p1._currentGoal, Config.Default)
		local PendingHideAnimation = nil
		
		function p1._pendingHideAnimation()
			-- upvalues: p1 (copy), PendingHideAnimation (ref), _pendingHideAnimation (upval), Config (upval)
			if p1._pendingHideAnimation == PendingHideAnimation then
				p1._pendingHideAnimation = _pendingHideAnimation
				p1:animateToGoal(1, Config.Slower)
			end
		end
		
		PendingHideAnimation = p1._pendingHideAnimation
		task.delay(3, p1._pendingHideAnimation)
	end
end

function Module.animateToGoal(p1, CurrentGoal, Slower)
	-- upvalues: OtterModule (copy)
	p1._fadeTransparencyMotor:stop()
	p1._fadeTransparencyMotor:setGoal(OtterModule.spring(CurrentGoal, Slower))
end

function Module.isTargetVisible(p1): boolean
	return p1._targetInstance.GroupTransparency == 0
end

function Module.reset(p1)
	p1._fadeTransparencyMotor:stop()
	p1:cancelPendingTaskIfNeeded()
	p1._ignoreAnimateShow = false
	p1._currentGoal = -1
	p1._targetInstance.GroupTransparency = 0
	p1._visibilityObservable:set(true)
end

function Module.cancelPendingTaskIfNeeded(p1)
	-- upvalues: _pendingHideAnimation (copy)
	p1._pendingHideAnimation = _pendingHideAnimation
end

function Module.create(Object, _visibilityObservable, p1)
	-- upvalues: OtterModule (copy), _pendingHideAnimation (copy), Module (copy)
	local _targetInstance = nil
	
	for _, Descendant in ipairs(Object:GetDescendants()) do
		if Descendant.Name == "AnimatablePanelManagedContent" then
			_targetInstance = Descendant
			break
		end
	end
	if _targetInstance == nil then
		return nil
	end
	if p1 then
		_targetInstance.GroupTransparency = 1
	end
	_visibilityObservable:set(_targetInstance.GroupTransparency == 0)
	local SingleMotor = OtterModule.createSingleMotor(if p1 then 1 else 0)
	SingleMotor:onStep(function(GroupTransparency)
		-- upvalues: _targetInstance (ref), _visibilityObservable (copy)
		_targetInstance.GroupTransparency = GroupTransparency
		_visibilityObservable:set(_targetInstance.GroupTransparency == 0)
	end)
	local Data = {
		_currentGoal = -1,
		_ignoreAnimateShow = false,
		_targetInstance = _targetInstance,
		_fadeTransparencyMotor = SingleMotor,
		_pendingHideAnimation = _pendingHideAnimation,
		_visibilityObservable = _visibilityObservable
	}
	setmetatable(Data, Module)
	
	return Data
end

return Module