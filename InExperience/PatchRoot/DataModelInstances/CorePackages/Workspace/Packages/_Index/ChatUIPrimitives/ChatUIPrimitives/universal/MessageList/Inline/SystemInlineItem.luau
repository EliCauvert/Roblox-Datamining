-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local _ = require(Parent.Signals)
local SystemContentModelModule = require(script.Parent.Parent.Parent.ContentKinds.System.SystemContentModel)
local SystemInlineModule = require(script.Parent.Parent.Parent.ContentKinds.System.SystemInline)
local _ = require(script.Parent.Parent.Parent.ContentKinds.System.SystemTypes)
local _ = require(script.Parent.Parent.groupMessages)

return function(p1)
	-- upvalues: ReactModule (copy), SystemContentModelModule (copy), SystemInlineModule (copy)
	local ItemSignalFunction = p1.itemSignal
	
	return ReactModule.createElement(SystemInlineModule, {
		getContent = ReactModule.useMemo(function()
			-- upvalues: ItemSignalFunction (copy), SystemContentModelModule (upval)
			return function(p2)
				-- upvalues: ItemSignalFunction (upval), SystemContentModelModule (upval)
				local Content = ItemSignalFunction(p2).message.contents[1]
				
				return if Content == nil then nil else SystemContentModelModule.getDetail(Content)
			end
		end, { ItemSignalFunction })
	})
end