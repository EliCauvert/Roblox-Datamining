local ReactCompilerRuntimeModule = require(game:GetService("CorePackages").Packages.ReactCompilerRuntime)
local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)

local function useSizedStableContainer(AutomaticSize)
	-- upvalues: ReactModule (copy)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: AutomaticSize (copy)
		local StableContent = Instance.new("Frame")
		StableContent.Name = "StableContent"
		StableContent.BackgroundTransparency = 1
		StableContent.BorderSizePixel = 0
		StableContent.AutomaticSize = AutomaticSize
		StableContent.Size = if AutomaticSize == Enum.AutomaticSize.Y then UDim2.fromScale(1, 0) else UDim2.fromOffset(0, 0)
		
		return StableContent
	end, { AutomaticSize })
	ReactModule.useEffect(function()
		-- upvalues: UseMemoResult (copy)
		return function()
			-- upvalues: UseMemoResult (upval)
			UseMemoResult:Destroy()
		end
	end, { UseMemoResult })
	
	return UseMemoResult, (ReactModule.useCallback(function(Parent)
		-- upvalues: UseMemoResult (copy)
		UseMemoResult.Parent = Parent
	end, { UseMemoResult }))
end

return function(Frame: Frame)
	-- upvalues: ReactCompilerRuntimeModule (copy), useSizedStableContainer (copy), ViewModule (copy), ReactRobloxModule (copy), ReactModule (copy)
	local CResult = ReactCompilerRuntimeModule.c(18)
	local UseSizedStableContainerResult, UseSizedStableContainerResult2 = useSizedStableContainer(Frame.contentSize)
	local Transparency = if Frame.isFading then Frame.transparency else nil
	local CResultEntry = CResult[12]
	
	if CResult[1] ~= Frame.AnchorPoint or CResult[2] ~= Frame.LayoutOrder or CResult[3] ~= Frame.Position or CResult[4] ~= Frame.Size or CResult[5] ~= Frame.ZIndex or CResult[6] ~= Frame.backgroundStyle or CResult[7] ~= Frame.padding or CResult[8] ~= Frame.tag or CResult[9] ~= Frame.testId or CResult[10] ~= UseSizedStableContainerResult2 or CResult[11] ~= Transparency then
		CResultEntry = ReactCompilerRuntimeModule.jsx(ViewModule, {
			AnchorPoint = Frame.AnchorPoint,
			Position = Frame.Position,
			Size = Frame.Size,
			ZIndex = Frame.ZIndex,
			padding = Frame.padding,
			tag = Frame.tag,
			backgroundStyle = Frame.backgroundStyle,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId,
			GroupTransparency = Transparency,
			ref = UseSizedStableContainerResult2
		})
		local LayoutOrder = Frame.LayoutOrder
		local Position = Frame.Position
		local Size = Frame.Size
		local ZIndex = Frame.ZIndex
		local BackgroundStyle = Frame.backgroundStyle
		local Padding = Frame.padding
		local Tag = Frame.tag
		local TestId = Frame.testId
		CResult[1] = Frame.AnchorPoint
		CResult[2] = LayoutOrder
		CResult[3] = Position
		CResult[4] = Size
		CResult[5] = ZIndex
		CResult[6] = BackgroundStyle
		CResult[7] = Padding
		CResult[8] = Tag
		CResult[9] = TestId
		CResult[10] = UseSizedStableContainerResult2
		CResult[11] = Transparency
		CResult[12] = CResultEntry
	end
	local Content = nil
	if Frame.children == nil then
		Content = nil
	else
		local CResultEntry1 = CResult[15]
		
		if CResult[13] ~= Frame.children or CResult[14] ~= UseSizedStableContainerResult then
			CResultEntry1 = ReactRobloxModule.createPortal(Frame.children, UseSizedStableContainerResult)
			CResult[13] = Frame.children
			CResult[14] = UseSizedStableContainerResult
			CResult[15] = CResultEntry1
		end
		Content = CResultEntry1
	end
	local CResultEntry2 = CResult[18]
	
	if CResult[16] ~= CResultEntry or CResult[17] ~= Content then
		CResultEntry2 = ReactModule.createElement(ReactModule.Fragment, nil, { Host = CResultEntry, Content = Content })
		CResult[16] = CResultEntry
		CResult[17] = Content
		CResult[18] = CResultEntry2
	end
	return CResultEntry2
end