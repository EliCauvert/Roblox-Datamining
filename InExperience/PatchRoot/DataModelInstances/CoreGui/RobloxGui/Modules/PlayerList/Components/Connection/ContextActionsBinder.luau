-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local RoactModule = require(CorePackages.Packages.Roact)
local ReactModule = require(CorePackages.Packages.React)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent.Parent
local SetPlayerListVisibilityModule = require(Parent.Actions.SetPlayerListVisibility)
local ClosePlayerDropDownModule = require(Parent.Actions.ClosePlayerDropDown)
local FFlagPlayerListReduceRerendersModule = require(Parent.Flags.FFlagPlayerListReduceRerenders)
local ContextActionsBinder = RoactModule.PureComponent:extend("ContextActionsBinder")
local List = {
	Enum.UserInputType.Gamepad1, Enum.UserInputType.Gamepad2,
	Enum.UserInputType.Gamepad3, Enum.UserInputType.Gamepad4,
	Enum.UserInputType.Gamepad5, Enum.UserInputType.Gamepad6,
	Enum.UserInputType.Gamepad7, Enum.UserInputType.Gamepad8
}

function ContextActionsBinder.init(p1)
	p1.boundPlayerListActions = false
end

function ContextActionsBinder.bindActions(p1)
	-- upvalues: ContextActionService (copy), GuiService (copy), List (copy)
	ContextActionService:BindCoreAction("RbxPlayerListToggle", function(_, UserInputState, _)
		-- upvalues: p1 (copy), GuiService (upval)
		if p1.props.displayOptions.isSmallTouchDevice then
			return Enum.ContextActionResult.Pass
		elseif GuiService.MenuIsOpen then
			return Enum.ContextActionResult.Pass
		elseif UserInputState == Enum.UserInputState.Begin then
			p1.props.setVisibility(not p1.props.displayOptions.isVisible)
			
			return Enum.ContextActionResult.Sink
		else
			return Enum.ContextActionResult.Pass
		end
	end, false, Enum.KeyCode.Tab)
	ContextActionService:BindCoreAction("RbxPlayerListStopMovement", function(_, _, _)
		-- upvalues: p1 (copy)
		return if p1.props.displayOptions.isVisible and p1.props.displayOptions.isTenFootInterface then Enum.ContextActionResult.Sink else Enum.ContextActionResult.Pass
	end, false, unpack(List))
	ContextActionService:BindCoreAction("RbxPlayerListGamepadClose", function(_, UserInputState, _)
		-- upvalues: p1 (copy)
		if UserInputState ~= Enum.UserInputState.Begin then
			return Enum.ContextActionResult.Pass
		elseif not p1.props.displayOptions.isTenFootInterface and not p1.props.displayOptions.isSmallTouchDevice then
			return Enum.ContextActionResult.Pass
		elseif p1.props.playerDropDown.isVisible then
			p1.props.closePlayerDropDown()
			
			return Enum.ContextActionResult.Sink
		elseif p1.props.displayOptions.isVisible then
			p1.props.setVisibility(false)
			
			return Enum.ContextActionResult.Sink
		else
			return Enum.ContextActionResult.Pass
		end
	end, false, Enum.KeyCode.ButtonB)
	p1.boundPlayerListActions = true
end

function ContextActionsBinder.unbindActions(p1)
	-- upvalues: ContextActionService (copy)
	ContextActionService:UnbindCoreAction("RbxPlayerListToggle")
	ContextActionService:UnbindCoreAction("RbxPlayerListStopMovement")
	ContextActionService:UnbindCoreAction("RbxPlayerListGamepadClose")
	p1.boundPlayerListActions = false
end

function ContextActionsBinder.didMount(p1)
	p1:bindActions()
end

function ContextActionsBinder:render()
	return nil
end

function ContextActionsBinder.willUnmount(p1)
	if p1.boundPlayerListActions then
		p1:unbindActions()
	end
end

local function mapStateToProps(p1)
	return {
		displayOptions = p1.displayOptions,
		playerDropDown = p1.playerDropDown
	}
end

local function mapDispatchToProps(Callback)
	-- upvalues: SetPlayerListVisibilityModule (copy), ClosePlayerDropDownModule (copy)
	return {
		setVisibility = function(p1)
			-- upvalues: Callback (copy), SetPlayerListVisibilityModule (upval)
			return Callback(SetPlayerListVisibilityModule(p1))
		end,
		closePlayerDropDown = function()
			-- upvalues: Callback (copy), ClosePlayerDropDownModule (upval)
			return Callback(ClosePlayerDropDownModule())
		end
	}
end

if FFlagPlayerListReduceRerendersModule then
	return ReactModule.memo(RoactRoduxModule.connect(mapStateToProps, mapDispatchToProps)(ContextActionsBinder))
else
	return RoactRoduxModule.connect(mapStateToProps, mapDispatchToProps)(ContextActionsBinder)
end