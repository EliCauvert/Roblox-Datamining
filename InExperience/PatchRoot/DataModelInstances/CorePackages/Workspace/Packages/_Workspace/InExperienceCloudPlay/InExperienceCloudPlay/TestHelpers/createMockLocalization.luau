-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function()
	return {
		Format = function(_, p1, p2): string
			return if p2 and p2.productName then `localized:{p1}:{p2.productName}` else `localized:{p1}`
		end,
		GetLocale = function(): string
			return "en-us"
		end,
		changed = {
			connect = function()
				return { disconnect = function() end }
			end
		}
	}
end