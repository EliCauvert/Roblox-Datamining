-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local FormatSystemRichTextModule = require(script.Parent.formatSystemRichText)
local _ = require(script.Parent.SystemTypes)

return function(p1)
	-- upvalues: SignalsReactModule (copy), FormatSystemRichTextModule (copy), ReactModule (copy), FoundationModule (copy)
	return ReactModule.createElement(FoundationModule.Text, {
		tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top",
		RichText = true,
		testId = "message-system",
		Text = SignalsReactModule.useSignalBinding(function(p2)
			-- upvalues: FormatSystemRichTextModule (upval), p1 (copy)
			return FormatSystemRichTextModule(p1.getContent(p2))
		end)
	})
end