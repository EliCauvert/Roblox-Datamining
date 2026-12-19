local _ = script:FindFirstAncestor("Games").Parent

local function _(p1, p2)
	return if type(p1) == "table" then p1[p2] else nil
end

local _ = function(p1)
	return if type(p1) == "string" or type(p1) == "number" then tostring(p1) else nil
end

local _ = function(p1)
	return if type(p1) == "number" then p1 else nil
end

local _ = function(p1)
	return if type(p1) == "string" then p1 else nil
end

local _ = function(p1)
	return if type(p1) == "boolean" then p1 else nil
end

return table.freeze({
	toRecord = function(Record)
		local Id = if type(Record) == "table" then Record.id else nil
		local Id1 = if type(Id) == "number" then Id else nil
		local Name = if type(Record) == "table" then Record.name else nil
		local Name1 = if type(Name) == "string" then Name else nil
		local Description = if type(Record) == "table" then Record.description else nil
		local RootPlaceId = if type(Record) == "table" then Record.rootPlaceId else nil
		local Text = if type(RootPlaceId) == "string" or type(RootPlaceId) == "number" then tostring(RootPlaceId) else nil
		local Creator = if type(Record) == "table" then Record.creator else nil
		local Type = if type(Creator) == "table" then Creator.type else nil
		local Creator1 = if type(Record) == "table" then Record.creator else nil
		local Id2 = if type(Creator1) == "table" then Creator1.id else nil
		local Playing = if type(Record) == "table" then Record.playing else nil
		local GenreL1 = if type(Record) == "table" then Record.genre_l1 else nil
		local GenreL2 = if type(Record) == "table" then Record.genre_l2 else nil
		local Created = if type(Record) == "table" then Record.created else nil
		local Updated = if type(Record) == "table" then Record.updated else nil
		local FavoritedCount = if type(Record) == "table" then Record.favoritedCount else nil
		local Visits = if type(Record) == "table" then Record.visits else nil
		local CanonicalUrlPath = if type(Record) == "table" then Record.canonicalUrlPath else nil
		local IsOfficiallyLicensed = if type(Record) == "table" then Record.isOfficiallyLicensed else nil
		local IsCommunityLicensed = if type(Record) == "table" then Record.isCommunityLicensed else nil
		local IsUnavailable = if type(Record) == "table" then Record.isUnavailable else nil
		local MaxPlayers = if type(Record) == "table" then Record.maxPlayers else nil
		
		return {
			id = Id1,
			name = Name1,
			description = if type(Description) == "string" then Description else nil,
			rootPlaceId = Text,
			creatorType = if type(Type) == "string" then Type else nil,
			creatorId = if type(Id2) == "number" then Id2 else nil,
			playerCount = if type(Playing) == "number" then Playing else nil,
			genreL1 = if type(GenreL1) == "string" then GenreL1 else nil,
			genreL2 = if type(GenreL2) == "string" then GenreL2 else nil,
			createdDate = if type(Created) == "string" then Created else nil,
			updatedDate = if type(Updated) == "string" then Updated else nil,
			favoriteCount = if type(FavoritedCount) == "number" then FavoritedCount else nil,
			totalVisits = if type(Visits) == "number" then Visits else nil,
			canonicalUrlPath = if type(CanonicalUrlPath) == "string" then CanonicalUrlPath else nil,
			isOfficiallyLicensed = if type(IsOfficiallyLicensed) == "boolean" then IsOfficiallyLicensed else nil,
			isCommunityLicensed = if type(IsCommunityLicensed) == "boolean" then IsCommunityLicensed else nil,
			isUnavailable = if type(IsUnavailable) == "boolean" then IsUnavailable else nil,
			maxPlayers = if type(MaxPlayers) == "number" then MaxPlayers else nil
		}
	end
})