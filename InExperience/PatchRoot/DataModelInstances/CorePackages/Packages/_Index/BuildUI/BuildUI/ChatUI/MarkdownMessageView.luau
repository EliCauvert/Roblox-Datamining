local BuildUI = script:FindFirstAncestor("BuildUI")
local Parent = BuildUI.Parent
local FoundationModule = require(Parent.Foundation)
local MarkdownModule = require(Parent.Markdown)
local ReactModule = require(Parent.React)
local ChatDensityContextModule = require(script.Parent.ChatDensityContext)
local ChatHostModule = require(BuildUI.ChatHost)
local GetMarkdownRendererPropsModule = require(script.Parent.getMarkdownRendererProps)
local MarkdownViewer = MarkdownModule.Components.MarkdownViewer
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: ReactModule (copy), ChatHostModule (copy), ChatDensityContextModule (copy), UseTokensFunction (copy), GetMarkdownRendererPropsModule (copy), Text (copy), MarkdownViewer (copy)
	local UseContextResult = ReactModule.useContext(ChatHostModule.ChatHostContext)
	local Application = if UseContextResult == nil then nil else UseContextResult.application
	local UseChatDensityResult = ChatDensityContextModule.useChatDensity()
	local UseChatTypographyTagsResult = ChatDensityContextModule.useChatTypographyTags()
	local UseTokensResult = UseTokensFunction()
	local UseRefResult = ReactModule.useRef(nil)
	local BodyColorStyle = Frame.bodyColorStyle or UseTokensResult.Color.Content.Emphasis
	local TestId = Frame.testId or "ChatUI.MarkdownMessage"
	local config = {
		Markdown = Frame.markdown,
		IsStreaming = Frame.isStreaming,
		LinkCallback = Frame.linkCallback,
		MarkdownRendererProps = ReactModule.useMemo(function()
			-- upvalues: GetMarkdownRendererPropsModule (upval), UseTokensResult (copy), BodyColorStyle (copy), UseChatDensityResult (copy)
			return GetMarkdownRendererPropsModule(UseTokensResult, BodyColorStyle, UseChatDensityResult)
		end, { UseTokensResult, BodyColorStyle, UseChatDensityResult }),
		WrapperProps = ReactModule.useMemo(function()
			-- upvalues: Frame (copy), UseChatTypographyTagsResult (copy), TestId (copy)
			return {
				LayoutOrder = Frame.LayoutOrder,
				tag = `col size-full-0 auto-y {UseChatTypographyTagsResult.body} content-emphasis`,
				testId = TestId
			}
		end, {
			Frame.LayoutOrder,
			TestId,
			UseChatTypographyTagsResult.body
		}),
		Fallback = ReactModule.useMemo(function()
			-- upvalues: ReactModule (upval), Text (upval), Frame (copy), UseChatTypographyTagsResult (copy), TestId (copy)
			return ReactModule.createElement(Text, {
				LayoutOrder = Frame.LayoutOrder,
				Text = Frame.markdown,
				tag = `size-full-0 auto-y {UseChatTypographyTagsResult.body} content-emphasis text-wrap text-align-x-left`,
				testId = `{TestId}.Fallback`
			})
		end, {
			Frame.LayoutOrder,
			Frame.markdown,
			TestId,
			UseChatTypographyTagsResult.body
		}),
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