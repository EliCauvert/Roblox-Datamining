-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependenciesModule = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependenciesModule.Roact
local UIBlox = InGameMenuDependenciesModule.UIBlox
local T = InGameMenuDependenciesModule.t
local WithFoundationOrUIBloxStyleFunction = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local FoundationModule = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local WithCursorMigration = if FFlagCoreUiMigrateUIBloxToFoundation then FoundationModule.UNSTABLE.withCursorMigration else UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorType = if FFlagCoreUiMigrateUIBloxToFoundation then FoundationModule.Enums.CursorType else UIBlox.App.SelectionImage.CursorKind
local InviteStatus = require(script.Parent.Parent.Parent.Resources.Constants).InviteStatus
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Icon = FoundationModule.Icon
local IconName = FoundationModule.Enums.IconName
local IconVariant = FoundationModule.Enums.IconVariant
local IconSize = FoundationModule.Enums.IconSize
local SendInviteButton = Roact.PureComponent:extend("SendInviteButton")
SendInviteButton.validateProps = T.strictInterface({
	onActivated = T.callback,
	animationBegun = T.callback,
	animationEnded = T.callback,
	userInviteStatus = T.optional(T.string)
})

local function linearTween(p1, p2: number, p3: number): number
	return (p1 - p2 / 30) / ((p3 - p2) / 30)
end

local function isBetweenFrames(p1, p2: number, p3: number): boolean
	return p2 / 30 <= p1 and p1 <= p3 / 30
end

local Methods = {
	[InviteStatus.Pending] = function(Scale: number, p1)
		p1.sendTransparency(math.sin(math.tau * Scale) * 0.375 + 0.375)
	end,
	[InviteStatus.Success] = function(A: number, Bindings, Callback: () -> ())
		if A >= 0 and A <= 0.13333333333333333 then
			local B = (A - 0) / 0.13333333333333333
			Bindings.sendTransparency(B)
			Bindings.successTransparency(1 - B)
			Bindings.successSize(0.75 + 0.75 * (1 - B))
			
			return
		end
		if A >= 0.13333333333333333 and A <= 0.3 then
			Bindings.sendTransparency(1)
			Bindings.successTransparency(0)
			Bindings.successSize(0.75 + 0.25 * ((A - 0.13333333333333333) / 1 / 6))
		else
			Bindings.successSize(1)
			Callback()
		end
	end,
	[InviteStatus.Failed] = function(A: number, Bindings, Callback: () -> ())
		if A >= 0 and A <= 0.06666666666666667 then
			Bindings.sendTransparency((A - 0) / 0.13333333333333333)
		elseif A >= 0.06666666666666667 and A <= 1.7333333333333334 then
			Bindings.sendTransparency(1)
		elseif A >= 1.7333333333333334 and A <= 1.9 then
			Bindings.sendTransparency(1 - (A - 1.7333333333333334) / 1 / 6)
		else
			Bindings.sendTransparency(0)
			Callback()
		end
		if A >= 0 and A <= 0.13333333333333333 then
			Bindings.failTransparency(1 - (A - 0) / 0.13333333333333333)
			
			return
		end
		if A >= 0.13333333333333333 and A <= 1.4 then
			Bindings.failTransparency(0)
			local B = A - 0.13333333333333333
			Bindings.failPos(-0.4 * 2.71828182846 ^ (-B * 8) * math.sin(B * 40))
			
			return
		end
		if A >= 1.4 and A <= 1.5666666666666667 then
			Bindings.failPos(0)
			Bindings.failTransparency((A - 1.4) / 1 / 6)
		else
			Bindings.failTransparency(1)
		end
	end
}

function SendInviteButton.init(p1, p2)
	-- upvalues: Roact (copy), InviteStatus (copy)
	local Binding, Binding2 = Roact.createBinding(0)
	local Binding1, Binding2_1 = Roact.createBinding(1)
	local Binding3, Binding2_2 = Roact.createBinding(1)
	local Binding4, Binding2_3 = Roact.createBinding(1)
	local Binding5, Binding2_4 = Roact.createBinding(0)
	p1.bindings = {
		sendTransparency = Binding,
		successTransparency = Binding1,
		failTransparency = Binding3,
		successSize = Binding4:map(function(XScale): UDim2
			return UDim2.new(XScale, 0, XScale, 0)
		end),
		successScale = Binding4,
		failPos = Binding5:map(function(XScale): UDim2
			return UDim2.new(XScale, 0, 0, 0)
		end)
	}
	p1.updateBindings = {
		sendTransparency = Binding2,
		successTransparency = Binding2_1,
		failTransparency = Binding2_2,
		successSize = Binding2_3,
		failPos = Binding2_4
	}
	
	if p2.userInviteStatus == InviteStatus.Success then
		Binding2_1(0)
		Binding2(1)
	end
end

function SendInviteButton.renderWithSelectionCursor(p1, Callback)
	-- upvalues: WithFoundationOrUIBloxStyleFunction (copy), Roact (copy), CursorType (copy), InviteStatus (copy), FFlagCoreUiMigrateUIBloxToFoundation (copy), Icon (copy), IconName (copy), IconVariant (copy), IconSize (copy), ImageSetLabel (copy), Images (copy)
	local Props = p1.props
	
	return WithFoundationOrUIBloxStyleFunction(function(p2)
		return {
			Theme = {
				IconEmphasis = {
					Color = p2.Color.Content.Emphasis.Color3,
					Transparency = p2.Color.Content.Emphasis.Transparency
				}
			},
			IconSize = p2.Size.Size_800
		}
	end, function(p2)
		-- upvalues: Roact (upval), Callback (copy), CursorType (upval), Props (copy), InviteStatus (upval), p1 (copy), FFlagCoreUiMigrateUIBloxToFoundation (upval), Icon (upval), IconName (upval), IconVariant (upval), IconSize (upval), ImageSetLabel (upval), Images (upval)
		return Roact.createElement("TextButton", {
			Selectable = false,
			Size = UDim2.new(0, 36, 0, 36),
			BackgroundTransparency = 1,
			Text = "",
			SelectionImageObject = Callback(CursorType.InputFields),
			[Roact.Event.Activated] = function()
				-- upvalues: Props (upval), InviteStatus (upval), p1 (upval)
				local IsUserInviteStatusMatch = Props.userInviteStatus == InviteStatus.Pending
				local IsUserInviteStatusMatch1 = Props.userInviteStatus == InviteStatus.Success
				
				if not p1.renderSteppedConnection and not IsUserInviteStatusMatch and not IsUserInviteStatusMatch1 then
					Props.onActivated()
				end
			end
		}, {
			SendLabel = if FFlagCoreUiMigrateUIBloxToFoundation then Roact.createElement(Icon, {
				name = IconName.PersonArrowFromBottomRight,
				variant = IconVariant.Regular,
				size = IconSize.XXLarge,
				style = p1.bindings.sendTransparency:map(function(Transparency)
					-- upvalues: p2 (copy)
					return {
						Color3 = p2.Theme.IconEmphasis.Color,
						Transparency = Transparency
					}
				end)
			}) else Roact.createElement(ImageSetLabel, {
				BackgroundTransparency = 1,
				Image = Images["icons/actions/friends/friendInvite"],
				Size = UDim2.new(1, 0, 1, 0),
				ImageColor3 = p2.Theme.IconEmphasis.Color,
				ImageTransparency = p1.bindings.sendTransparency
			}),
			SuccessLabel = if FFlagCoreUiMigrateUIBloxToFoundation then Roact.createElement(Icon, {
				name = IconName.CheckLarge,
				variant = IconVariant.Filled,
				size = p1.bindings.successScale:map(function(Scale)
					-- upvalues: p2 (copy)
					return p2.IconSize * Scale
				end),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0.5, 0.5),
				style = p1.bindings.successTransparency:map(function(Transparency)
					-- upvalues: p2 (copy)
					return {
						Color3 = p2.Theme.IconEmphasis.Color,
						Transparency = Transparency
					}
				end)
			}) else Roact.createElement(ImageSetLabel, {
				BackgroundTransparency = 1,
				Image = Images["icons/status/success"],
				Position = UDim2.new(0.5, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0.5, 0.5),
				ImageColor3 = p2.Theme.IconEmphasis.Color,
				ImageTransparency = p1.bindings.successTransparency,
				Size = p1.bindings.successSize
			}),
			FailLabel = if FFlagCoreUiMigrateUIBloxToFoundation then Roact.createElement(Icon, {
				name = IconName.TriangleExclamation,
				variant = IconVariant.Filled,
				size = IconSize.XXLarge,
				style = p1.bindings.failTransparency:map(function(Transparency)
					-- upvalues: p2 (copy)
					return {
						Color3 = p2.Theme.IconEmphasis.Color,
						Transparency = Transparency
					}
				end),
				Position = p1.bindings.failPos
			}) else Roact.createElement(ImageSetLabel, {
				BackgroundTransparency = 1,
				Image = Images["icons/status/alert"],
				Size = UDim2.new(1, 0, 1, 0),
				ImageColor3 = p2.Theme.IconEmphasis.Color,
				ImageTransparency = p1.bindings.failTransparency,
				Position = p1.bindings.failPos
			})
		})
	end)
end

function SendInviteButton.render(p1)
	-- upvalues: WithCursorMigration (copy)
	return WithCursorMigration(function(p2)
		-- upvalues: p1 (copy)
		return p1:renderWithSelectionCursor(p2)
	end)
end

function SendInviteButton.didUpdate(p1, p2)
	-- upvalues: Methods (copy)
	if p1.props.userInviteStatus and p1.props.userInviteStatus ~= p2.userInviteStatus then
		p1:playAnimation(Methods[p1.props.userInviteStatus])
	end
end

function SendInviteButton.didMount(p1)
	-- upvalues: Methods (copy)
	if p1.props.userInviteStatus then
		p1:playAnimation(Methods[p1.props.userInviteStatus])
	end
end

function SendInviteButton.playAnimation(p1, AnimationFunction)
	-- upvalues: RunService (copy)
	p1.animationStartTime = tick()
	p1.animationFunction = AnimationFunction
	
	if not p1.renderSteppedConnection then
		p1.renderSteppedConnection = RunService.RenderStepped:Connect(function()
			-- upvalues: p1 (copy)
			p1.animationFunction(tick() - p1.animationStartTime, p1.updateBindings, function()
				-- upvalues: p1 (upval)
				p1:stopAnimation()
			end)
		end)
		p1.props.animationBegun()
	end
end

function SendInviteButton.stopAnimation(p1)
	if p1.renderSteppedConnection then
		p1.renderSteppedConnection:Disconnect()
		p1.renderSteppedConnection = nil
		p1.props.animationEnded()
	end
end

function SendInviteButton.willUnmount(p1)
	p1:stopAnimation()
end

return SendInviteButton