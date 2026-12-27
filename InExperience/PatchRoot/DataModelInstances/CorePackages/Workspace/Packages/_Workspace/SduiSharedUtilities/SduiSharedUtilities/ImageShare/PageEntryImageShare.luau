local ContentProvider = game:GetService("ContentProvider")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local FFlagSduiImageShareLinkFallback = require(Parent.SharedFlags).FFlagSduiImageShareLinkFallback
local FFlagSduiImageShareFunnelTelemetry = require(Parent.SharedFlags).FFlagSduiImageShareFunnelTelemetry
local FoundationModule = require(Parent.Foundation)
local NavigationModule = require(Parent.Navigation)
local PromiseModule = require(Parent.Promise)
local ReactModule = require(Parent.React)
local ReactRobloxModule = require(Parent.ReactRoblox)
local SduiFeatureEntryPointModule = require(SduiSharedUtilities.SduiFeatureEntryPoint)
local CaptureScreenshotToShareableFileAsyncModule = require(script.Parent.captureScreenshotToShareableFileAsync)
local ImageShareErrorModule = require(script.Parent.ImageShareError)
local RegisterHostFunction = require(script.Parent.imageShareHosts).registerHost
local UseNavigationFunction = NavigationModule.useNavigation
local UseNavigationFocusFunction = NavigationModule.useNavigationFocus
local UseStyleSheetFunction = FoundationModule.Hooks.useStyleSheet
local UseTokensFunction = FoundationModule.Hooks.useTokens
local Largest = math.max(game:DefineFastInt("SduiImageShareRenderTimeoutSeconds", 5), 1)

local function hasLaidOut(Current): boolean
	if Current == nil then
		return false
	end
	for _, Gui in Current:GetChildren() do
		if Gui:IsA("GuiObject") and Gui.AbsoluteSize.Y > 0 then
			return true
		end
	end
	return false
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

local function _(Frames): boolean
	for _, frame in Frames do
		if not frame.IsLoaded or frame.AbsoluteSize.Y <= 0 then
			return false
		end
	end
	return true
end

local function waitForRender(UseRefResult, UseRefResult1, Callback)
	-- upvalues: FFlagSduiImageShareFunnelTelemetry (copy), Largest (copy), hasLaidOut (copy), getImages (copy), ContentProvider (copy), FFlagSduiImageShareLinkFallback (copy), ImageShareErrorModule (copy), RunService (copy)
	local Flag = not FFlagSduiImageShareFunnelTelemetry and nil
	local NewClockTime = os.clock() + Largest
	local Images = {}
	local Count = -1
	local Flag1 = nil
	while os.clock() < NewClockTime and not Callback() do
		local Current = UseRefResult.current
		
		if Current ~= nil and hasLaidOut(UseRefResult1.current) then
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
				Flag1 = true
				
				for _, Frame in Images1 do
					if not Frame.IsLoaded or Frame.AbsoluteSize.Y <= 0 then
						Flag1 = false
						break
					end
				end
				if Flag1 then
					if not FFlagSduiImageShareFunnelTelemetry then break end
					Flag = true
					break
				end
			end
		end
		task.wait(0.1)
	end
	if Callback() then
		return Flag
	end
	if UseRefResult.current == nil or not hasLaidOut(UseRefResult1.current) then
		error(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.RenderTimeout, "PageEntryImageShare template did not lay out") else "PageEntryImageShare template did not lay out")
	end
	if Callback() then
		return Flag
	end
	RunService.RenderStepped:Wait()
	
	if Callback() then
		return Flag
	end
	RunService.RenderStepped:Wait()
	
	if Callback() then
		return Flag
	else
		RunService.RenderStepped:Wait()
		
		return Flag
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
	-- upvalues: UseTokensFunction (copy), UseNavigationFunction (copy), UseStyleSheetFunction (copy), ReactModule (copy), FFlagSduiImageShareLinkFallback (copy), FFlagSduiImageShareFunnelTelemetry (copy), ImageShareErrorModule (copy), PromiseModule (copy), RegisterHostFunction (copy), waitForRender (copy), CaptureScreenshotToShareableFileAsyncModule (copy), RouteBlurWatcher (copy), SduiFeatureEntryPointModule (copy), ReactRobloxModule (copy), FoundationModule (copy), CoreGui (copy)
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
		-- upvalues: UseRefResult1 (copy), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval)
		local Current = UseRefResult1.current
		UseRefResult1.current = nil
		
		if Current ~= nil then
			Current.reject(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was cancelled") else "PageEntryImageShare was cancelled")
		end
	end
	
	local function finishCapture(Current, p2)
		-- upvalues: UseRefResult4 (copy), UseStateResult2 (copy), UseRefResult5 (copy), UseRefResult1 (copy), UseStateResult2_1 (copy), PromiseModule (upval), UseRefResult3 (copy)
		local Current1 = UseRefResult4.current
		
		if Current1 ~= nil then
			Current1.DisplayOrder = -100
		end
		local HoldSpinnerUntil = Current.holdSpinnerUntil
		
		if HoldSpinnerUntil == nil then
			UseStateResult2(nil)
			Current.resolve(p2)
			
			return
		end
		local Current2 = UseRefResult5.current
		
		if Current2 ~= nil then
			Current2.Enabled = true
		end
		UseRefResult1.current = Current
		UseStateResult2_1(true)
		PromiseModule.resolve(HoldSpinnerUntil):finally(function()
			-- upvalues: UseRefResult1 (upval), Current (copy), UseRefResult3 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval), p2 (copy)
			if UseRefResult1.current ~= Current then return end
			UseRefResult1.current = nil
			
			if UseRefResult3.current then
				UseStateResult2_1(false)
				UseStateResult2(nil)
			end
			Current.resolve(p2)
		end):catch(function() end)
	end
	
	local function holdFailedCapture(Current, HoldSpinnerUntil, p2)
		-- upvalues: UseRefResult5 (copy), UseRefResult1 (copy), UseStateResult2_1 (copy), PromiseModule (upval), UseRefResult3 (copy), UseStateResult2 (copy)
		local Current1 = UseRefResult5.current
		
		if Current1 ~= nil then
			Current1.Enabled = true
		end
		UseRefResult1.current = Current
		UseStateResult2_1(true)
		PromiseModule.resolve(HoldSpinnerUntil):finally(function()
			-- upvalues: UseRefResult1 (upval), Current (copy), UseRefResult3 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval), p2 (copy)
			if UseRefResult1.current ~= Current then return end
			UseRefResult1.current = nil
			
			if UseRefResult3.current then
				UseStateResult2_1(false)
				UseStateResult2(nil)
			end
			Current.reject(p2)
		end):catch(function() end)
	end
	
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult3 (copy), UseRefResult1 (copy), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval), UseRefResult (copy)
		UseRefResult3.current = true
		
		return function()
			-- upvalues: UseRefResult3 (upval), UseRefResult1 (upval), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval), UseRefResult (upval)
			UseRefResult3.current = false
			local Current = UseRefResult1.current
			UseRefResult1.current = nil
			
			if Current ~= nil then
				Current.reject(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was cancelled") else "PageEntryImageShare was cancelled")
			end
			local Current1 = UseRefResult.current
			
			if Current1 ~= nil and not Current1.started then
				UseRefResult.current = nil
				Current1.reject(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was unmounted") else "PageEntryImageShare was unmounted")
			end
		end
	end, {})
	ReactModule.useEffect(function()
		-- upvalues: RegisterHostFunction (upval), p1 (copy), PromiseModule (upval), UseRefResult3 (copy), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval), UseRefResult (copy), UseRefResult2 (copy), UseRefResult1 (copy), UseStateResult2_1 (copy), UseStateResult2 (copy)
		return RegisterHostFunction(p1.configKey, function(Identifier, Current)
			-- upvalues: PromiseModule (upval), UseRefResult3 (upval), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval), UseRefResult (upval), UseRefResult2 (upval), UseRefResult1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval)
			return PromiseModule.new(function(Resolve, Callback: (any) -> ())
				-- upvalues: UseRefResult3 (upval), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval), UseRefResult (upval), UseRefResult2 (upval), Identifier (copy), Current (copy), UseRefResult1 (upval), UseStateResult2_1 (upval), UseStateResult2 (upval)
				if not UseRefResult3.current then
					Callback(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was unmounted") else "PageEntryImageShare was unmounted")
					
					return
				end
				if UseRefResult.current ~= nil then
					Callback(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.AlreadyInProgress, "An image share is already in progress") else "An image share is already in progress")
					
					return
				end
				UseRefResult2.current += 1
				local Current1 = {
					started = false,
					id = UseRefResult2.current,
					identifier = Identifier,
					resolve = Resolve,
					reject = Callback,
					captureBackgroundColor = if Current == nil then nil else Current.captureBackgroundColor,
					captureBackgroundImage = if Current == nil then nil else Current.captureBackgroundImage,
					holdSpinnerUntil = if Current == nil then nil else Current.holdSpinnerUntil,
					holdSpinnerOnFailure = if FFlagSduiImageShareLinkFallback and Current ~= nil then Current.holdSpinnerOnFailure else nil,
					onRendered = if FFlagSduiImageShareFunnelTelemetry and Current ~= nil then Current.onRendered else nil,
					onCaptured = if FFlagSduiImageShareFunnelTelemetry and Current ~= nil then Current.onCaptured else nil
				}
				UseRefResult.current = Current1
				local Current2 = UseRefResult1.current
				UseRefResult1.current = nil
				
				if Current2 ~= nil then
					Current2.reject(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was cancelled") else "PageEntryImageShare was cancelled")
				end
				UseStateResult2_1(false)
				UseStateResult2(Current1)
			end)
		end)
	end, { p1.configKey })
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult (copy), UseRefResult5 (copy), UseRefResult4 (copy), waitForRender (upval), UseRefResult6 (copy), FFlagSduiImageShareFunnelTelemetry (upval), CaptureScreenshotToShareableFileAsyncModule (upval), UseRefResult (copy), UseRefResult3 (copy), finishCapture (copy), FFlagSduiImageShareLinkFallback (upval), holdFailedCapture (copy), UseStateResult2 (copy), ImageShareErrorModule (upval)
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
			-- upvalues: waitForRender (upval), UseRefResult4 (upval), UseRefResult6 (upval), Flag (ref), FFlagSduiImageShareFunnelTelemetry (upval), UseStateResult (copy), UseRefResult5 (upval), CaptureScreenshotToShareableFileAsyncModule (upval), UseRefResult (upval), UseRefResult3 (upval), finishCapture (upval), FFlagSduiImageShareLinkFallback (upval), holdFailedCapture (upval), UseStateResult2 (upval), ImageShareErrorModule (upval)
			local Success, Result = pcall(function()
				-- upvalues: waitForRender (upval), UseRefResult4 (upval), UseRefResult6 (upval), Flag (upval), FFlagSduiImageShareFunnelTelemetry (upval), UseStateResult (upval), UseRefResult5 (upval), CaptureScreenshotToShareableFileAsyncModule (upval)
				local WaitForRenderResult = waitForRender(UseRefResult4, UseRefResult6, function()
					-- upvalues: Flag (upval)
					return Flag
				end)
				
				if Flag then
					error("PageEntryImageShare was cancelled")
				end
				local OnRendered = if FFlagSduiImageShareFunnelTelemetry then UseStateResult.onRendered else nil
				
				if OnRendered ~= nil and WaitForRenderResult ~= nil then
					pcall(OnRendered, WaitForRenderResult)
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
			local OnCaptured = if FFlagSduiImageShareFunnelTelemetry then UseStateResult.onCaptured else nil
			
			if Success and not Flag and OnCaptured ~= nil then
				pcall(OnCaptured)
			end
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
			if Success and not Flag and UseRefResult3.current then
				finishCapture(UseStateResult, Result)
				
				return
			end
			if Success and not Flag then
				UseStateResult.resolve(Result)
				
				return
			end
			if FFlagSduiImageShareLinkFallback and not Flag and UseRefResult3.current and UseStateResult.holdSpinnerOnFailure == true and UseStateResult.holdSpinnerUntil ~= nil then
				holdFailedCapture(UseStateResult, UseStateResult.holdSpinnerUntil, Result)
				
				return
			end
			if UseRefResult3.current then
				UseStateResult2(nil)
			end
			UseStateResult.reject(if Flag and (FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry) then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was cancelled") elseif Flag then "PageEntryImageShare was cancelled" else Result)
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = true
		end
	end, { UseStateResult })
	
	local function handleRouteBlur()
		-- upvalues: UseStateResult2 (copy), UseRefResult1 (copy), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval), ImageShareErrorModule (upval), UseStateResult2_1 (copy)
		UseStateResult2(nil)
		local Current = UseRefResult1.current
		UseRefResult1.current = nil
		
		if Current ~= nil then
			Current.reject(if FFlagSduiImageShareLinkFallback or FFlagSduiImageShareFunnelTelemetry then ImageShareErrorModule.new(ImageShareErrorModule.Reason.Cancelled, "PageEntryImageShare was cancelled") else "PageEntryImageShare was cancelled")
		end
		UseStateResult2_1(false)
	end
	
	local Element = if HasUseNavigationResult then ReactModule.createElement(RouteBlurWatcher, { onBlur = handleRouteBlur }) else nil
	
	if UseStateResult == nil then
		return ReactModule.createElement(ReactModule.Fragment, nil, { RouteBlurWatcher = Element })
	else
		local config = {
			[`Entry{UseStateResult.id}`] = ReactModule.createElement("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, {
				Content = ReactModule.createElement(SduiFeatureEntryPointModule, {
					shouldDisplayLoading = false,
					shouldDisplayError = false,
					ref = UseRefResult6,
					configKey = p1.configKey,
					identifier = UseStateResult.identifier,
					appPage = p1.appPage,
					Size = UDim2.fromScale(1, 1),
					AutomaticSize = Enum.AutomaticSize.None
				}),
				InputSink = ReactModule.createElement("TextButton", {
					BackgroundTransparency = 1,
					AutoButtonColor = false,
					Text = "",
					ZIndex = 2,
					Active = true,
					Size = UDim2.fromScale(1, 1)
				})
			})
		}
		
		return ReactModule.createElement(ReactModule.Fragment, nil, {
			RouteBlurWatcher = Element,
			Portal = ReactRobloxModule.createPortal(ReactModule.createElement(ReactModule.Fragment, nil, {
				SduiImageShareSpinner = ReactModule.createElement("ScreenGui", {
					Enabled = true,
					DisplayOrder = 100,
					IgnoreGuiInset = true,
					ResetOnSpawn = false,
					ref = UseRefResult5
				}, {
					FoundationStyleLink = ReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetResult }),
					Scrim = ReactModule.createElement("TextButton", {
						BackgroundTransparency = 1,
						AutoButtonColor = false,
						Text = "",
						Size = UDim2.fromScale(1, 1)
					}, {
						Spinner = ReactModule.createElement(FoundationModule.Loading, {
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromScale(0.5, 0.5)
						})
					})
				}),
				SduiImageShareSurface = if UseStateResult1 then nil else ReactModule.createElement("ScreenGui", {
					DisplayOrder = -100,
					IgnoreGuiInset = true,
					ResetOnSpawn = false,
					ref = UseRefResult4,
					ZIndexBehavior = Enum.ZIndexBehavior.Sibling
				}, {
					FoundationStyleLink = ReactModule.createElement("StyleLink", { StyleSheet = UseStyleSheetResult }),
					Background = ReactModule.createElement("ImageLabel", {
						BackgroundTransparency = 0,
						BorderSizePixel = 0,
						ZIndex = 1,
						Size = UDim2.fromScale(1, 1),
						BackgroundColor3 = UseStateResult.captureBackgroundColor or UseTokensResult.Color.Surface.Surface_0.Color3,
						Image = UseStateResult.captureBackgroundImage or "",
						ScaleType = Enum.ScaleType.Crop
					}, config)
				})
			}), CoreGui)
		})
	end
end)