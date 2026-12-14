local ContentProvider = game:GetService("ContentProvider")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local FoundationModule = require(Parent.Foundation)
local NavigationModule = require(Parent.Navigation)
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SduiFeatureEntryPointModule = require(SduiSharedUtilities.SduiFeatureEntryPoint)
local CaptureScreenshotToShareableFileAsyncModule = require(script.Parent.captureScreenshotToShareableFileAsync)
local RegisterHostFunction = require(script.Parent.imageShareHosts).registerHost
local UseNavigationFunction = NavigationModule.useNavigation
local UseNavigationFocusFunction = NavigationModule.useNavigationFocus
local UseStyleSheetFunction = FoundationModule.Hooks.useStyleSheet
local UseTokensFunction = FoundationModule.Hooks.useTokens
local config = {
	TopLeft = {
		anchor = Vector2.new(1, 1),
		position = Vector2.new(0, 0),
		direction = Vector2.new(-1, -1)
	},
	TopRight = {
		anchor = Vector2.new(0, 1),
		position = Vector2.new(1, 0),
		direction = Vector2.new(1, -1)
	},
	BottomLeft = {
		anchor = Vector2.new(1, 0),
		position = Vector2.new(0, 1),
		direction = Vector2.new(-1, 1)
	},
	BottomRight = {
		anchor = Vector2.new(0, 0),
		position = Vector2.new(1, 1),
		direction = Vector2.new(1, 1)
	},
	AboveLeft = {
		anchor = Vector2.new(0, 1),
		position = Vector2.new(0, 0),
		direction = Vector2.new(0, -1)
	},
	AboveRight = {
		anchor = Vector2.new(1, 1),
		position = Vector2.new(1, 0),
		direction = Vector2.new(0, -1)
	},
	BelowLeft = {
		anchor = Vector2.new(0, 0),
		position = Vector2.new(0, 1),
		direction = Vector2.new(0, 1)
	},
	BelowRight = {
		anchor = Vector2.new(1, 0),
		position = Vector2.new(1, 1),
		direction = Vector2.new(0, 1)
	}
}

local function _(Frame): boolean
	return Frame ~= nil and Frame.AbsoluteSize.Y > 0
end

local function isShown(Gui, Gui1): boolean
	local Gui2 = Gui
	while Gui2 ~= nil and Gui2 ~= Gui1 do
		if Gui2:IsA("GuiObject") and not Gui2.Visible then
			return false
		end
		Gui2 = Gui2.Parent
	end
	return true
end

local function getImages(Current)
	-- upvalues: isShown (copy)
	local List = {}
	
	for _, descendant in Current:GetDescendants() do
		if descendant:IsA("ImageLabel") and descendant.Image ~= "" and isShown(descendant, Current) then
			table.insert(List, descendant)
		elseif descendant:IsA("ImageButton") and descendant.Image ~= "" and isShown(descendant, Current) then
			table.insert(List, descendant)
		end
	end
	return List
end

local _ = function(Frames): boolean
	for _, frame in Frames do
		if not frame.IsLoaded or frame.AbsoluteSize.Y <= 0 then
			return false
		end
	end
	return true
end

local function waitForRender(UseRefResult, UseRefResult1, Callback)
	-- upvalues: getImages (copy), ContentProvider (copy), RunService (copy)
	local NewClockTime = os.clock() + 5
	local Images = {}
	local Count = -1
	local Flag = nil
	while os.clock() < NewClockTime and not Callback() do
		local Current = UseRefResult.current
		
		if Current ~= nil then
			local Current1 = UseRefResult1.current
			
			if Current1 ~= nil and Current1.AbsoluteSize.Y > 0 then
				local Images1 = getImages(Current)
				local List = {}
				
				for _, value in Images1 do
					if Images[value] ~= value.Image then
						Images[value] = value.Image
						table.insert(List, value)
					end
				end
				if #List > 0 then
					task.spawn(function()
						-- upvalues: ContentProvider (upval), List (copy)
						pcall(function()
							-- upvalues: ContentProvider (upval), List (upval)
							ContentProvider:PreloadAsync(List)
						end)
					end)
				end
				local IsCountMatch = #Images1 == Count
				Count = #Images1
				
				if IsCountMatch then
					Flag = true
					
					for _, Frame in Images1 do
						if not Frame.IsLoaded or Frame.AbsoluteSize.Y <= 0 then
							Flag = false
							break
						end
					end
					if Flag then break end
				end
			end
		end
		task.wait(0.1)
	end
	if Callback() then return end
	repeat
		if UseRefResult.current ~= nil then
			local Current = UseRefResult1.current
			
			if Current ~= nil and Current.AbsoluteSize.Y > 0 then break end
		end
		error("PageEntryImageShare template did not lay out")
	until true
	if Callback() then return end
	RunService.RenderStepped:Wait()
	
	if Callback() then return end
	RunService.RenderStepped:Wait()
	
	if not Callback() then
		RunService.RenderStepped:Wait()
		
		return
	end
end

local function RouteBlurWatcher(p1)
	-- upvalues: UseNavigationFocusFunction (copy), ReactModule (copy)
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseRefResult = ReactModule.useRef(p1.onBlur)
	UseRefResult.current = p1.onBlur
	ReactModule.useEffect(function()
		-- upvalues: UseNavigationFocusResult (copy), UseRefResult (copy)
		if not UseNavigationFocusResult then
			UseRefResult.current()
		end
	end, { UseNavigationFocusResult })
	
	return nil
end

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), UseNavigationFunction (copy), UseStyleSheetFunction (copy), ReactModule (copy), RegisterHostFunction (copy), PromiseModule (copy), waitForRender (copy), CaptureScreenshotToShareableFileAsyncModule (copy), RouteBlurWatcher (copy), config (copy), SduiFeatureEntryPointModule (copy), FoundationModule (copy), ReactRobloxModule (copy), CoreGui (copy)
	local UseTokensResult = UseTokensFunction()
	local HasUseNavigationResult = UseNavigationFunction() ~= nil
	local UseStyleSheetResult = UseStyleSheetFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(false)
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(0)
	local UseRefResult3 = ReactModule.useRef(true)
	local UseRefResult4 = ReactModule.useRef(nil)
	local UseRefResult5 = ReactModule.useRef(nil)
	local UseRefResult6 = ReactModule.useRef(nil)
	
	local function _()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(nil)
	end
	
	local _ = function()
		-- upvalues: UseRefResult1 (copy)
		local Current = UseRefResult1.current
		UseRefResult1.current = nil
		
		if Current ~= nil and Current.onDismissed ~= nil then
			Current.onDismissed()
		end
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), UseRefResult1 (copy), UseRefResult (copy)
		UseRefResult3.current = true
		
		return function()
			-- upvalues: UseRefResult3 (upval), UseRefResult1 (upval), UseRefResult (upval)
			UseRefResult3.current = false
			local Current = UseRefResult1.current
			UseRefResult1.current = nil
			
			if Current ~= nil and Current.onDismissed ~= nil then
				Current.onDismissed()
			end
			local Current1 = UseRefResult.current
			
			if Current1 ~= nil and not Current1.started then
				UseRefResult.current = nil
				Current1.reject("PageEntryImageShare was unmounted")
			end
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: RegisterHostFunction (upval), p1 (copy), PromiseModule (upval), UseRefResult3 (copy), UseRefResult (copy), UseRefResult2 (copy), UseRefResult1 (copy), UseStateResult2_1 (copy), UseStateResult2 (copy)
		return RegisterHostFunction(p1.configKey, function(Identifier, Current)
			-- upvalues: PromiseModule (upval), UseRefResult3 (upval), UseRefResult (upval), UseRefResult2 (upval), UseRefResult1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval)
			return PromiseModule.new(function(Resolve, Callback: (any) -> ())
				-- upvalues: UseRefResult3 (upval), UseRefResult (upval), UseRefResult2 (upval), Identifier (copy), Current (copy), UseRefResult1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval)
				if not UseRefResult3.current then
					Callback("PageEntryImageShare was unmounted")
					
					return
				end
				if UseRefResult.current ~= nil then
					Callback("An image share is already in progress")
					
					return
				end
				UseRefResult2.current += 1
				local Current1 = {
					started = false,
					id = UseRefResult2.current,
					identifier = Identifier,
					resolve = Resolve,
					reject = Callback,
					scrimOpacity = if Current == nil then nil else Current.scrimOpacity,
					showCloseButton = Current ~= nil and Current.showCloseButton == true,
					closeButtonCorner = if Current == nil then nil else Current.closeButtonCorner,
					onDismissed = if Current == nil then nil else Current.onDismissed
				}
				UseRefResult.current = Current1
				local Current2 = UseRefResult1.current
				UseRefResult1.current = nil
				
				if Current2 ~= nil and Current2.onDismissed ~= nil then
					Current2.onDismissed()
				end
				UseStateResult2_1(false)
				UseStateResult2(Current1)
			end)
		end)
	end, { p1.configKey })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseRefResult5 (copy), UseRefResult4 (copy), waitForRender (upval), UseRefResult6 (copy), CaptureScreenshotToShareableFileAsyncModule (upval), UseRefResult (copy), UseRefResult3 (copy), UseRefResult1 (copy), UseStateResult2_1 (copy), UseStateResult2 (copy)
		if UseStateResult == nil then
			return nil
		end
		UseStateResult.started = true
		local Current = UseRefResult5.current
		
		if Current ~= nil then
			Current.Enabled = true
		end
		local Current1 = UseRefResult4.current
		
		if Current1 ~= nil then
			Current1.DisplayOrder = -100
		end
		local Flag = false
		task.spawn(function()
			-- upvalues: waitForRender (upval), UseRefResult4 (upval), UseRefResult6 (upval), Flag (ref), UseRefResult5 (upval), CaptureScreenshotToShareableFileAsyncModule (upval), UseRefResult (upval), UseStateResult (copy), UseRefResult3 (upval), UseRefResult1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval)
			local Success, Result = pcall(function()
				-- upvalues: waitForRender (upval), UseRefResult4 (upval), UseRefResult6 (upval), Flag (upval), UseRefResult5 (upval), CaptureScreenshotToShareableFileAsyncModule (upval)
				waitForRender(UseRefResult4, UseRefResult6, function()
					-- upvalues: Flag (upval)
					return Flag
				end)
				
				if Flag then
					error("PageEntryImageShare was cancelled")
				end
				local Current = UseRefResult5.current
				
				if Current ~= nil then
					Current.Enabled = false
				end
				local Current1 = UseRefResult4.current
				
				if Current1 ~= nil then
					Current1.DisplayOrder = 100
				end
				return CaptureScreenshotToShareableFileAsyncModule({
					keepVisible = Current1,
					isCancelled = function()
						-- upvalues: Flag (upval)
						return Flag
					end
				})
			end)
			
			if UseRefResult.current == UseStateResult then
				UseRefResult.current = nil
			end
			if not Success or Flag then
				local Current = UseRefResult4.current
				
				if Current ~= nil then
					Current.DisplayOrder = -100
				end
				local Current1 = UseRefResult5.current
				
				if Current1 ~= nil then
					Current1.Enabled = false
				end
			end
			if UseRefResult3.current then
				if Success and not Flag then
					UseRefResult1.current = UseStateResult
					UseStateResult2_1(true)
				else
					UseStateResult2(nil)
				end
			end
			if Success and not Flag then
				UseStateResult.resolve(Result)
				
				return
			else
				UseStateResult.reject(if Flag then "PageEntryImageShare was cancelled" else Result)
			end
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { UseStateResult })
	
	local function dismissPreview()
		-- upvalues: UseRefResult (copy), UseStateResult2_1 (copy), UseStateResult2 (copy), UseRefResult1 (copy)
		if UseRefResult.current ~= nil then return end
		UseStateResult2_1(false)
		UseStateResult2(nil)
		local Current = UseRefResult1.current
		UseRefResult1.current = nil
		
		if Current ~= nil and Current.onDismissed ~= nil then
			Current.onDismissed()
		end
	end
	
	local function handleRouteBlur()
		-- upvalues: UseStateResult2_1 (copy), UseStateResult2 (copy), UseRefResult1 (copy)
		UseStateResult2_1(false)
		UseStateResult2(nil)
		local Current = UseRefResult1.current
		UseRefResult1.current = nil
		
		if Current ~= nil and Current.onDismissed ~= nil then
			Current.onDismissed()
		end
	end
	
	local Element = if HasUseNavigationResult then ReactModule.createElement(RouteBlurWatcher, { onBlur = handleRouteBlur }) else nil
	
	if UseStateResult == nil then
		return ReactModule.createElement(ReactModule.Fragment, nil, { RouteBlurWatcher = Element })
	else
		local Transparency = if UseStateResult1 and type(UseStateResult.scrimOpacity) == "number" then 1 - math.clamp(UseStateResult.scrimOpacity, 0, 1) else UseTokensResult.Color.Common.Scrim.Transparency
		local ShowCloseButton = UseStateResult1 and UseStateResult.showCloseButton
		local Entry = config[UseStateResult.closeButtonCorner or "TopLeft"] or config.TopLeft
		local Small = UseTokensResult.Padding.Small
		
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			RouteBlurWatcher = Element,
			Portal = ReactRobloxModule.createPortal(ReactModule.createElement(ReactModule.Fragment, nil, {
				SduiImageShareSpinner = if UseStateResult1 then nil else ReactModule.createElement("ScreenGui", {
					Enabled = true,
					DisplayOrder = 100,
					IgnoreGuiInset = true,
					ResetOnSpawn = false,
					ref = UseRefResult5
				}, {
					FoundationStyleLink = ReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetResult }),
					Scrim = ReactModule.createElement("TextButton", {
						BackgroundTransparency = 0.4,
						BorderSizePixel = 0,
						AutoButtonColor = false,
						Text = "",
						Size = UDim2.fromScale(1, 1),
						BackgroundColor3 = UseTokensResult.Color.Surface.Surface_0.Color3
					}, {
						Spinner = ReactModule.createElement(FoundationModule.Loading, {
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromScale(0.5, 0.5)
						})
					})
				}),
				SduiImageShareSurface = ReactModule.createElement("ScreenGui", {
					IgnoreGuiInset = true,
					ResetOnSpawn = false,
					ref = UseRefResult4,
					DisplayOrder = if UseStateResult1 then 100 else -100,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				}, {
					FoundationStyleLink = ReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetResult }),
					DismissPreview = if UseStateResult1 then ReactModule.createElement("TextButton", {
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						AutoButtonColor = false,
						Text = "",
						ZIndex = 0,
						[ReactModule.Event.Activated] = dismissPreview
					}) else nil,
					Background = ReactModule.createElement("Frame", {
						BorderSizePixel = 0,
						ZIndex = 1,
						Size = UDim2.fromScale(1, 1),
						BackgroundColor3 = if UseStateResult1 then UseTokensResult.Color.Common.Scrim.Color3 else UseTokensResult.Color.Surface.Surface_0.Color3,
						BackgroundTransparency = if UseStateResult1 then Transparency else 0
					}, {
						Layout = ReactModule.createElement("UIListLayout", {
							FillDirection = Enum.FillDirection.Vertical,
							HorizontalAlignment = Enum.HorizontalAlignment.Center,
							VerticalAlignment = Enum.VerticalAlignment.Center,
							SortOrder = Enum.SortOrder.LayoutOrder
						}),
						Padding = ReactModule.createElement("UIPadding", {
							PaddingLeft = UDim.new(0, UseTokensResult.Padding.XLarge),
							PaddingRight = UDim.new(0, UseTokensResult.Padding.XLarge)
						}),
						[`CardFrame{UseStateResult.id}`] = ReactModule.createElement("Frame", {
							BackgroundTransparency = 1,
							Size = UDim2.fromOffset(0, 0),
							AutomaticSize = Enum.AutomaticSize.XY
						}, {
							Card = ReactModule.createElement("TextButton", {
								BackgroundTransparency = 1,
								AutoButtonColor = false,
								Text = "",
								Size = UDim2.fromOffset(0, 0),
								AutomaticSize = Enum.AutomaticSize.XY
							}, {
								Content = ReactModule.createElement(SduiFeatureEntryPointModule, {
									shouldDisplayLoading = false,
									shouldDisplayError = false,
									ref = UseRefResult6,
									configKey = p1.configKey,
									identifier = UseStateResult.identifier,
									appPage = p1.appPage,
									Size = UDim2.fromOffset(0, 0),
									AutomaticSize = Enum.AutomaticSize.XY
								}),
								InputSink = ReactModule.createElement("TextButton", {
									BackgroundTransparency = 1,
									AutoButtonColor = false,
									Text = "",
									ZIndex = 2,
									Active = true,
									Size = UDim2.fromScale(1, 1)
								})
							}),
							CloseButtonCorner = if ShowCloseButton then ReactModule.createElement("Frame", {
								BackgroundTransparency = 1,
								ZIndex = 2,
								Size = UDim2.fromScale(1, 1)
							}, {
								CloseButton = ReactModule.createElement(FoundationModule.IconButton, {
									isCircular = true,
									icon = FoundationModule.Enums.IconName.X,
									variant = FoundationModule.Enums.ButtonVariant.OverMedia,
									size = FoundationModule.Enums.InputSize.Small,
									AnchorPoint = Entry.anchor,
									Position = UDim2.new(Entry.position.X, Entry.direction.X * Small, Entry.position.Y, Entry.direction.Y * Small),
									onActivated = dismissPreview
								})
							}) else nil
						})
					})
				})
			}), CoreGui)
		})
	end
end)