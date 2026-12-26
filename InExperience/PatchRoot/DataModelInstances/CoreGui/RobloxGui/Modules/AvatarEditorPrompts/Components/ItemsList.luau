-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.6ms ]]

local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local RoactGamepadModule = require(CorePackages.Packages.RoactGamepad)
local RoactRoduxModule = require(CorePackages.Packages.RoactRodux)
local TModule = require(CorePackages.Packages.t)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local Skeleton = require(CorePackages.Packages.Foundation).Skeleton
local VerticalScrollViewWithMargin = UIBloxModule.App.Container.VerticalScrollViewWithMargin
local WithStyleFunction = UIBloxModule.Style.withStyle
local EmptyState = UIBloxModule.App.Indicator.EmptyState
local ListSectionModule = require(script.ListSection)
local Parent = script.Parent.Parent
local GetAssetsDifferenceModule = require(Parent.GetAssetsDifference)
local AddAnalyticsInfoModule = require(Parent.Actions.AddAnalyticsInfo)
local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local ItemsList = RoactModule.PureComponent:extend("ItemsList")
ItemsList.validateProps = TModule.strictInterface({
	humanoidDescription = TModule.optional(TModule.instanceOf("HumanoidDescription")),
	loadingFailed = TModule.boolean,
	retryLoadDescription = TModule.callback,
	itemListScrollableUpdated = TModule.optional(TModule.callback),
	addAnalyticsInfo = TModule.callback
})

function ItemsList.init(p1)
	-- upvalues: RoactModule (copy), GetAssetsDifferenceModule (copy)
	p1:setState({
		canvasSizeY = 0,
		loading = true,
		addedAssetNames = nil,
		removedAssetNames = nil
	})
	p1.mounted = false
	p1.frameRef = RoactModule.createRef()
	local Binding, Binding2 = RoactModule.createBinding(false)
	p1.topGradientVisibleBinding = Binding
	p1.updateTopGradientVisibleBinding = Binding2
	local Binding1, Binding2_1 = RoactModule.createBinding(false)
	p1.bottomGradientVisibleBinding = Binding1
	p1.updateBottomGradientVisibleBinding = Binding2_1
	p1.addedSectionRef = RoactModule.createRef()
	p1.removedSectionRef = RoactModule.createRef()
	p1.noChangedAssetsRef = RoactModule.createRef()
	p1.lastWasScrollable = nil
	
	function p1.checkIsScrollable()
		-- upvalues: p1 (copy)
		local Value = p1.frameRef:getValue()
		
		if not Value then return end
		if not p1.props.itemListScrollableUpdated then return end
		local IsCanvasSizeYAbove = p1.state.canvasSizeY > Value.AbsoluteSize.Y
		
		if IsCanvasSizeYAbove ~= p1.lastWasScrollable then
			p1.lastWasScrollable = IsCanvasSizeYAbove
			p1.props.itemListScrollableUpdated(IsCanvasSizeYAbove, Value.AbsoluteSize.Y)
		end
	end
	
	function p1.onContentSizeChanged(p2)
		-- upvalues: p1 (copy)
		p1:setState({ canvasSizeY = p2.AbsoluteContentSize.Y })
	end
	
	function p1.firstEntryPositionChanged(Frame)
		-- upvalues: p1 (copy)
		local Value = p1.frameRef:getValue()
		
		if not Value then return end
		if Frame.AbsolutePosition.Y < Value.AbsolutePosition.Y then
			p1.updateTopGradientVisibleBinding(true)
		else
			p1.updateTopGradientVisibleBinding(false)
		end
	end
	
	function p1.lastEntryPositionChanged(Frame: Frame)
		-- upvalues: p1 (copy)
		local Value = p1.frameRef:getValue()
		
		if not Value then return end
		if Value.AbsolutePosition.Y + Value.AbsoluteSize.Y < Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y then
			p1.updateBottomGradientVisibleBinding(true)
		else
			p1.updateBottomGradientVisibleBinding(false)
		end
	end
	
	function p1.loadAssetNames()
		-- upvalues: GetAssetsDifferenceModule (upval), p1 (copy)
		coroutine.wrap(function()
			-- upvalues: GetAssetsDifferenceModule (upval), p1 (upval)
			GetAssetsDifferenceModule(p1.props.humanoidDescription):andThen(function(Result)
				-- upvalues: p1 (upval)
				if p1.mounted then
					p1.props.addAnalyticsInfo(Result.addedAssetIds, Result.removedAssetIds)
					p1:setState({
						loading = false,
						addedAssetNames = Result.addedNames,
						removedAssetNames = Result.removedNames
					})
				end
			end, function(_)
				-- upvalues: p1 (upval)
				if p1.mounted then
					p1:setState({ loading = false })
				end
			end)
		end)()
	end
	
	function p1.onRetryLoading()
		-- upvalues: p1 (copy)
		p1:setState({ loading = true })
		
		if p1.props.humanoidDescription then
			p1.loadAssetNames()
		else
			p1.props.retryLoadDescription()
		end
	end
end

function ItemsList.createEntriesList(p1)
	-- upvalues: RobloxTranslatorModule (copy), RoactModule (copy), RoactGamepadModule (copy), ListSectionModule (copy)
	local Elements = {}
	
	if #p1.state.addedAssetNames > 0 then
		table.insert(Elements, RoactModule.createElement(RoactGamepadModule.Focusable[ListSectionModule], {
			headerText = RobloxTranslatorModule:FormatByKey("CoreScripts.AvatarEditorPrompts.Adding"),
			items = p1.state.addedAssetNames,
			layoutOrder = 1,
			isFirstSection = true,
			isLastSection = #p1.state.removedAssetNames == 0,
			NextSelectionDown = p1.removedSectionRef,
			[RoactModule.Ref] = p1.addedSectionRef
		}))
		
		if #p1.state.removedAssetNames > 0 then
			table.insert(Elements, RoactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				LayoutOrder = 2,
				Size = UDim2.new(1, 0, 0, 20)
			}))
		end
	end
	if #p1.state.removedAssetNames > 0 then
		table.insert(Elements, RoactModule.createElement(RoactGamepadModule.Focusable[ListSectionModule], {
			headerText = RobloxTranslatorModule:FormatByKey("CoreScripts.AvatarEditorPrompts.Removing"),
			items = p1.state.removedAssetNames,
			layoutOrder = 3,
			isFirstSection = #p1.state.addedAssetNames == 0,
			isLastSection = true,
			NextSelectionUp = p1.addedSectionRef,
			[RoactModule.Ref] = p1.removedSectionRef
		}))
	end
	if #p1.state.addedAssetNames == 0 and #p1.state.removedAssetNames == 0 then
		table.insert(Elements, RoactModule.createElement(RoactGamepadModule.Focusable[ListSectionModule], {
			headerText = RobloxTranslatorModule:FormatByKey("CoreScripts.AvatarEditorPrompts.NoChangedAssets"),
			items = {},
			layoutOrder = 1,
			isFirstSection = true,
			isLastSection = true,
			[RoactModule.Ref] = p1.noChangedAssetsRef
		}))
	end
	return Elements
end

function ItemsList.renderItemsList(p1)
	-- upvalues: WithStyleFunction (copy), RoactModule (copy), RoactGamepadModule (copy), VerticalScrollViewWithMargin (copy)
	return WithStyleFunction(function(p2)
		-- upvalues: p1 (copy), RoactModule (upval), RoactGamepadModule (upval), VerticalScrollViewWithMargin (upval)
		local Theme = p2.Theme
		local EntriesList = p1:createEntriesList()
		EntriesList.Layout = RoactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			Padding = UDim.new(0, 10),
			SortOrder = Enum.SortOrder.LayoutOrder,
			[RoactModule.Change.AbsoluteContentSize] = p1.onContentSizeChanged
		})
		
		return RoactModule.createElement(RoactGamepadModule.Focusable.Frame, {
			defaultChild = p1.addedSectionRef,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			[RoactModule.Ref] = p1.frameRef
		}, {
			TopGradient = RoactModule.createElement("Frame", {
				BorderSizePixel = 0,
				ZIndex = 2,
				Visible = p1.topGradientVisibleBinding,
				Size = UDim2.new(1, 0, 0, 30),
				Position = UDim2.fromScale(0, 0),
				BackgroundColor3 = Color3.new(1, 1, 1)
			}, {
				UIGradient = RoactModule.createElement("UIGradient", {
					Rotation = 90,
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Theme.BackgroundUIDefault.Color),
						ColorSequenceKeypoint.new(1, Theme.BackgroundUIDefault.Color)
					}),
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0),
						NumberSequenceKeypoint.new(1, 1)
					})
				})
			}),
			ScrollView = RoactModule.createElement(VerticalScrollViewWithMargin, {
				size = UDim2.fromScale(1, 1),
				canvasSizeY = UDim.new(0, p1.state.canvasSizeY)
			}, EntriesList),
			BottomGradient = RoactModule.createElement("Frame", {
				BorderSizePixel = 0,
				ZIndex = 2,
				Visible = p1.bottomGradientVisibleBinding,
				Size = UDim2.new(1, 0, 0, 30),
				Position = UDim2.fromScale(0, 1),
				AnchorPoint = Vector2.new(0, 1),
				BackgroundColor3 = Color3.new(1, 1, 1)
			}, {
				UIGradient = RoactModule.createElement("UIGradient", {
					Rotation = 90,
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Theme.BackgroundUIDefault.Color),
						ColorSequenceKeypoint.new(1, Theme.BackgroundUIDefault.Color)
					}),
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(1, 0)
					})
				})
			})
		})
	end)
end

function ItemsList:renderLoading()
	-- upvalues: RoactModule (copy), Skeleton (copy)
	return RoactModule.createElement(Skeleton, {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5)
	})
end

function ItemsList.renderFailed(p1)
	-- upvalues: RoactModule (copy), EmptyState (copy), RobloxTranslatorModule (copy)
	return RoactModule.createElement(EmptyState, {
		text = RobloxTranslatorModule:FormatByKey("CoreScripts.AvatarEditorPrompts.ItemsListLoadingFailed"),
		size = UDim2.fromScale(1, 1),
		onActivated = p1.onRetryLoading
	})
end

function ItemsList.render(p1)
	if p1.state.loading and not p1.props.loadingFailed then
		return p1:renderLoading()
	elseif p1.state.addedAssetNames then
		return p1:renderItemsList()
	else
		return p1:renderFailed()
	end
end

function ItemsList.didMount(p1)
	p1.mounted = true
	
	if p1.props.humanoidDescription then
		p1.loadAssetNames()
	end
	p1.checkIsScrollable()
end

function ItemsList.didUpdate(p1, p2, _)
	-- upvalues: RoactModule (copy)
	p1.checkIsScrollable()
	
	if p2.humanoidDescription ~= p1.props.humanoidDescription then
		p1:setState({
			loading = true,
			addedAssetNames = RoactModule.None,
			removedAssetNames = RoactModule.None
		})
		p1.loadAssetNames()
	end
end

function ItemsList.willUnmount(p1)
	p1.mounted = false
end

return RoactRoduxModule.connect(nil, function(Callback)
	-- upvalues: AddAnalyticsInfoModule (copy)
	return {
		addAnalyticsInfo = function(p1)
			-- upvalues: Callback (copy), AddAnalyticsInfoModule (upval)
			return Callback(AddAnalyticsInfoModule(p1))
		end
	}
end)(ItemsList)