-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent
local ReactModule = require(script:FindFirstAncestor("Foundation").Parent.React)
local _ = require(Parent.Tokens)
local TokensContextModule = require(Parent.TokensContext)

return function(Render)
	-- upvalues: ReactModule (copy), TokensContextModule (copy)
	return ReactModule.createElement(TokensContextModule.Consumer, { render = Render })
end