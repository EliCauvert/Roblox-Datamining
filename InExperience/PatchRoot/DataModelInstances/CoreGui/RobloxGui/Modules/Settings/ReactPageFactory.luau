-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactModule = require(game:GetService("CorePackages").Packages.React)

local function createNewPage(Name)
	-- upvalues: ReactModule (copy)
	local Data = { page = nil, hubRef = nil, name = Name }
	
	function Data:setPage(Page)
		-- upvalues: Data (copy)
		Data.page = Page
	end
	
	function Data:createPage(p1)
		-- upvalues: Data (copy), ReactModule (upval)
		if Data.page then
			return ReactModule.createElement(Data.page, p1)
		else
			return nil
		end
	end
	
	return Data
end

return {
	createNewPage = function(_, Name)
		-- upvalues: createNewPage (copy)
		return (createNewPage(Name))
	end
}