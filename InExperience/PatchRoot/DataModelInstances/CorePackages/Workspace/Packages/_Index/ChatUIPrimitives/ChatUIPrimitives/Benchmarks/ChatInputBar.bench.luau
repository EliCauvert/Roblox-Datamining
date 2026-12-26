-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local RenderFunction = require(Parent.Dev.ReactTestingLibrary).render
local BenchmarkUtilsModule = require(Parent.Dev.BenchmarkUtils)
local BenchFileFunction: (any, any) -> () = BenchmarkUtilsModule.benchFile
local BenchmarkWarmFunction = BenchmarkUtilsModule.benchmarkWarm
local BenchmarkInstanceCountFunction = BenchmarkUtilsModule.benchmarkInstanceCount
local Element = ReactModule.createElement(FoundationModule.FoundationProvider, nil, ReactModule.createElement(require(ChatUIPrimitives.Components.ChatInputBar.ChatInputBarView), {
	canLocalUserChat = true,
	placeholderText = "Write a message",
	onSend = function(_) end,
	autocomplete = { commands = nil, emojis = true }
}))
BenchFileFunction(script, function()
	-- upvalues: BenchmarkWarmFunction (copy), RenderFunction (copy), Element (copy), BenchmarkInstanceCountFunction (copy)
	BenchmarkWarmFunction("Render ChatInputBarView (emoji autocomplete)", function()
		-- upvalues: RenderFunction (upval), Element (upval)
		RenderFunction(Element):unmount()
	end)
	BenchmarkInstanceCountFunction("Mount ChatInputBarView (emoji autocomplete)", Element)
end)