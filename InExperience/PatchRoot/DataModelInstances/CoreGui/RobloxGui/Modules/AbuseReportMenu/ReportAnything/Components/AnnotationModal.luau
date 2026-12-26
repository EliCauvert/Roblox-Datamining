-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")
local RoactModule = require(CorePackages.Packages.Roact)
local Chrome = CoreGui:WaitForChild("RobloxGui").Modules.Chrome
local EnabledFunction = require(CorePackages.Workspace.Packages.Chrome).Enabled
local ServiceModule = if EnabledFunction() then require(Chrome.Service) else nil
local _ = require(AbuseReportMenu.Components.Types)
local ConstantsModule = require(AbuseReportMenu.Components.Constants)
local ScreenshotFlowStepHandlerContainerModule = require(AbuseReportMenu.ReportAnything.Components.ScreenshotFlowStepHandlerContainer)
local _ = require(AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics)
local FFlagEnableConsoleExpControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableConsoleExpControls
local AnnotationPageConfig = {
	annotationPageHandle = nil,
	annotationPageFrame = nil,
	annotationPageScreenGui = nil
}

local function unmountAnnotationPage()
	-- upvalues: FFlagEnableConsoleExpControls (copy), EnabledFunction (copy), ServiceModule (copy), AnnotationPageConfig (copy), RoactModule (copy)
	if FFlagEnableConsoleExpControls and (if FFlagEnableConsoleExpControls then EnabledFunction() else EnabledFunction) then
		ServiceModule:setHideShortcutBar("AnnotationModal", false)
	end
	if AnnotationPageConfig.annotationPageHandle ~= nil then
		RoactModule.unmount(AnnotationPageConfig.annotationPageHandle)
		AnnotationPageConfig.annotationPageHandle = nil
	end
	if AnnotationPageConfig.annotationPageScreenGui ~= nil then
		AnnotationPageConfig.annotationPageFrame.Parent = nil
		AnnotationPageConfig.annotationPageFrame = nil
		AnnotationPageConfig.annotationPageScreenGui = nil
	end
end

return {
	mountAnnotationPage = function(EntryPoint, Callback1, ReportAnythingAnalytics, p1, Callback: (any) -> ())
		-- upvalues: FFlagEnableConsoleExpControls (copy), EnabledFunction (copy), ServiceModule (copy), GuiService (copy), AnnotationPageConfig (copy), CoreGui (copy), ConstantsModule (copy), RoactModule (copy), ScreenshotFlowStepHandlerContainerModule (copy), unmountAnnotationPage (copy)
		if FFlagEnableConsoleExpControls and (if FFlagEnableConsoleExpControls then EnabledFunction() else EnabledFunction) then
			ServiceModule:setHideShortcutBar("AnnotationModal", true)
		end
		local GuiInset, _ = GuiService:GetGuiInset()
		
		if not AnnotationPageConfig.annotationPageScreenGui then
			local AnnotationPageContents = Instance.new("ScreenGui")
			AnnotationPageContents.Name = "AnnotationPageContents"
			AnnotationPageContents.DisplayOrder = 7
			AnnotationPageContents.Enabled = true
			AnnotationPageContents.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			AnnotationPageContents.Parent = CoreGui:FindFirstChild(ConstantsModule.AbuseReportMenuPlaceholderFrame, true)
			AnnotationPageConfig.annotationPageScreenGui = AnnotationPageContents
			local Frame = Instance.new("Frame")
			Frame.BackgroundTransparency = 1
			Frame.Position = UDim2.new(0, 0, 0, -GuiInset.Y)
			Frame.Size = UDim2.new(1, 0, 1, GuiInset.Y)
			Frame.Parent = AnnotationPageConfig.annotationPageScreenGui
			AnnotationPageConfig.annotationPageFrame = Frame
		end
		local Element = RoactModule.createElement(ScreenshotFlowStepHandlerContainerModule, {
			initialPageNumber = 1,
			screenshot = p1.screenshotContentId,
			entryPoint = EntryPoint,
			backAction = function()
				-- upvalues: unmountAnnotationPage (upval)
				unmountAnnotationPage()
			end,
			dismissAction = function()
				-- upvalues: unmountAnnotationPage (upval)
				unmountAnnotationPage()
			end,
			finishAnnotationAction = function(AnnotationPoints)
				-- upvalues: unmountAnnotationPage (upval), Callback (copy), ConstantsModule (upval)
				unmountAnnotationPage()
				Callback({
					type = ConstantsModule.ReportAnythingActions.SetAnnotationPoints,
					annotationPoints = AnnotationPoints
				})
				Callback({
					type = ConstantsModule.ReportAnythingActions.CompleteAttachment
				})
			end,
			restartAction = function()
				-- upvalues: unmountAnnotationPage (upval), Callback (copy), ConstantsModule (upval), Callback1 (copy)
				unmountAnnotationPage()
				Callback({ type = ConstantsModule.ReportAnythingActions.ClearAll })
				Callback1()
			end,
			skipAnnotationAction = function()
				-- upvalues: unmountAnnotationPage (upval), Callback (copy), ConstantsModule (upval)
				unmountAnnotationPage()
				Callback({
					type = ConstantsModule.ReportAnythingActions.CompleteAttachment
				})
			end,
			setAnnotationCircleRadius = function(Radius)
				-- upvalues: Callback (copy), ConstantsModule (upval)
				Callback({
					type = ConstantsModule.ReportAnythingActions.SetAnnotationCircleRadius,
					radius = Radius
				})
			end,
			setAnnotationAreaDimensions = function(Width, Height)
				-- upvalues: Callback (copy), ConstantsModule (upval)
				Callback({
					type = ConstantsModule.ReportAnythingActions.SetAnnotationAreaDimensions,
					width = Width,
					height = Height
				})
			end,
			initialAnnotationPoints = {},
			viewportInfo = p1.identificationResults.avatarIDStats.viewportInfo,
			reportAnythingAnalytics = ReportAnythingAnalytics
		})
		Callback({
			type = ConstantsModule.ReportAnythingActions.SetAnnotationOptionSeen
		})
		AnnotationPageConfig.annotationPageHandle = RoactModule.mount(Element, AnnotationPageConfig.annotationPageFrame, "AnnotationFlow")
	end,
	unmountAnnotationPage = unmountAnnotationPage
}