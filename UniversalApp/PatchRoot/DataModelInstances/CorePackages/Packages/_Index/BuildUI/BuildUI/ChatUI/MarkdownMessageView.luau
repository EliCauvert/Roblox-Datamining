local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local MarkdownModule = require(Parent.Markdown)
local ReactModule = require(Parent.React)
local ChatHostModule = require(BuildUI.ChatHost)
local GetMarkdownRendererPropsModule = require(script.Parent.getMarkdownRendererProps)
local MarkdownViewer = MarkdownModule.Components.MarkdownViewer
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: ReactModule (copy), ChatHostModule (copy), UseTokensFunction (copy), GetMarkdownRendererPropsModule (copy), Text (copy), MarkdownViewer (copy)
	local UseContextResult = ReactModule.useContext(ChatHostModule.ChatHostContext)
	local Application = if UseContextResult == nil then nil else UseContextResult.application
	local UseTokensResult = UseTokensFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local BodyColorStyle = Frame.bodyColorStyle or UseTokensResult.Color.Content.Emphasis
	local TestId = Frame.testId or "ChatUI.MarkdownMessage"
	local config = {
		Markdown = Frame.markdown,
		IsStreaming = Frame.isStreaming,
		LinkCallback = Frame.linkCallback,
		MarkdownRendererProps = ReactModule.useMemo(function()
			-- upvalues: GetMarkdownRendererPropsModule (upval), UseTokensResult (copy), BodyColorStyle (copy)
			return GetMarkdownRendererPropsModule(UseTokensResult, BodyColorStyle)
		end, { UseTokensResult, BodyColorStyle }),
		WrapperProps = ReactModule.useMemo(function()
			-- upvalues: Frame (copy), TestId (copy)
			return {
				tag = "col size-full-0 auto-y text-body-medium content-emphasis",
				LayoutOrder = Frame.LayoutOrder,
				testId = TestId
			}
		end, { Frame.LayoutOrder, TestId }),
		Fallback = ReactModule.useMemo(function()
			-- upvalues: ReactModule (upval), Text (upval), Frame (copy), TestId (copy)
			return ReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-body-medium content-emphasis text-wrap text-align-x-left",
				LayoutOrder = Frame.LayoutOrder,
				Text = Frame.markdown,
				testId = `{TestId}.Fallback`
			})
		end, { Frame.LayoutOrder, Frame.markdown, TestId }),
		OnError = ReactModule.useCallback(function(p1)
			-- upvalues: Frame (copy), ChatHostModule (upval), UseRefResult (copy), Application (copy)
			if Frame.isStreaming == true then return end
			if Frame.onError ~= nil then
				Frame.onError(p1)
			end
			local Observer = ChatHostModule.chatTelemetry.getObserver()
			
			if Observer.onMarkdownError ~= nil and UseRefResult.current ~= Frame.markdown then
				UseRefResult.current = Frame.markdown
				Observer.onMarkdownError(if Frame.telemetryContext == nil then { application = Application } else Frame.telemetryContext, Frame.markdown, p1)
			end
		end, {
			Frame.isStreaming,
			Frame.onError,
			Frame.markdown,
			Frame.telemetryContext,
			Application
		})
	}
	
	if Frame.parserProfile ~= nil then
		config.ParserProfile = Frame.parserProfile
	end
	return ReactModule.createElement(if Frame.MarkdownViewerComponent == nil then MarkdownViewer else Frame.MarkdownViewerComponent, config)
end)