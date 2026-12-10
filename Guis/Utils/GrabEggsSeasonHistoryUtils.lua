-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Guis\\Utils\\GrabEggsSeasonHistoryUtils.lua

local SeasonStageData = require("Data.season_stage_data")
local SeasonUtils = require("Common.Utils.RobEggSeasonUtils")
local TimeUtils = require("Common.Utils.TimeUtils")
local LocalizedDateTimeUtils = require("Utils.LocalizedDateTimeUtils")
local RankUtils = require("Guis.Utils.GrabEggsRankUtils")
local ClientTextUtils = require("Utils.ClientTextUtils")
local HistoryUtils = {}
local TEXT_PREFIX = "GRAB_EGG_SEASON_HISTORY_"
local MISSING_VALUE = "--"
local EMPTY = {}

local function text(key)
	return pg.getGameString(TEXT_PREFIX .. key)
end

local function formatStatNumber(value)
	if value == nil then
		return MISSING_VALUE
	end

	return ClientTextUtils.getFormatNumber(value)
end

local function formatStatPercent(value)
	if value == nil then
		return MISSING_VALUE
	end

	local digits = string.format("%.2f", value * 100):gsub("0+$", ""):gsub("%.$", "")

	return ClientTextUtils.getFormatNumber(digits) .. "%"
end

function HistoryUtils.getCurrentSeasonId()
	local player = pg and pg.me
	local id = player and player.curRobEggSeasonId

	if type(id) == "number" and id >= 1 and id < math.huge and id == math.floor(id) and (player.curRobEggSeasonStage == 1 or player.curRobEggSeasonStage == 2) then
		return id
	end
end

local function dateRange(info)
	if not info then
		return MISSING_VALUE
	end

	return string.format("%s-%s", LocalizedDateTimeUtils.format(TimeUtils.getAreaDateTable(info.startTime), "date"), LocalizedDateTimeUtils.format(TimeUtils.getAreaDateTable(info.endTime), "date"))
end

function HistoryUtils.getSeasonCards(snapshot)
	snapshot = snapshot or EMPTY

	local records = snapshot.bySeasonId or EMPTY
	local ids = {}

	for id in pairs(SeasonStageData) do
		if type(id) == "number" and id >= 1 then
			ids[id] = true
		end
	end

	for id in pairs(records) do
		ids[id] = true
	end

	local currentId = HistoryUtils.getCurrentSeasonId()

	if currentId then
		ids[currentId] = true
		ids[currentId + 1] = true
	end

	local ordered = {}

	for id in pairs(ids) do
		if not currentId or id <= currentId + 1 then
			ordered[#ordered + 1] = id
		end
	end

	table.sort(ordered)

	local cards = {}

	for _, id in ipairs(ordered) do
		local record = records[id]
		local isCurrent = id == currentId
		local future = currentId ~= nil and currentId < id or currentId == nil and record == nil
		local state = future and 2 or isCurrent and 1 or 0
		local rank, starCount

		if isCurrent then
			rank = RankUtils.getCurrentRankInfo()
			starCount = rank and pg.me.eggStar
		elseif state == 0 and record and record.bigRank and record.smallRank then
			rank = RankUtils.getRankInfo(record.bigRank, record.smallRank)
			starCount = RankUtils.getStarCountFromRankScore(rank, record.rankScore)
		end

		if state == 0 and (not record or record.participationCount == 0 and not rank) then
			state = 3
		end

		local canView = state == 0
		local detailKey = state == 1 and "CURRENT" or state == 2 and "NOT_STARTED" or state == 3 and record and "NOT_PARTICIPATED" or "DATA_UNAVAILABLE"
		local seasonNumber = string.format("S%d", id)

		cards[#cards + 1] = {
			seasonId = id,
			numText = seasonNumber,
			name = SeasonUtils.getSeasonName(id),
			timeText = dateRange(SeasonUtils.getSeasonInfo(id)),
			state = state,
			isCurrent = isCurrent,
			isOpened = not future,
			canView = canView,
			detailText = canView and pg.getGameString("VIEW_DETAIL") or text(detailKey),
			logoUrl = SeasonUtils.getSeasonLogo(id),
			backgroundUrl = id <= 2 and string.format("$UI_Img_GarbEggs_PastSeasons_Card_S%d.png", id) or nil,
			rankInfo = rank,
			starCount = rank and starCount or nil,
			record = record
		}
	end

	return cards
end

function HistoryUtils.getDefaultSeasonId(cards)
	local previous, current
	local currentId = HistoryUtils.getCurrentSeasonId()

	for _, card in ipairs(cards) do
		if currentId and currentId > card.seasonId then
			previous = card.seasonId
		end

		if card.isCurrent then
			current = card.seasonId
		end
	end

	return previous or current or cards[1] and cards[1].seasonId
end

function HistoryUtils.getSummary(record)
	record = record or EMPTY

	return {
		{
			name = text("PARTICIPATION_COUNT"),
			value = formatStatNumber(record.participationCount)
		},
		{
			name = text("EVACUATION_COUNT"),
			value = formatStatNumber(record.evacuationCount)
		},
		{
			name = text("EVACUATION_RATIO"),
			value = formatStatPercent(record.evacuationRatio)
		},
		{
			name = text("TOTAL_PROFIT"),
			value = formatStatNumber(record.totalProfit)
		}
	}
end

local function getPetStatRows(pet, pvp)
	pet = pet or EMPTY

	local participation = {
		name = text("PARTICIPATION_COUNT"),
		value = formatStatNumber(pet.reportCount)
	}
	local success = {
		name = text(pvp and "WIN_COUNT" or "EVACUATION_COUNT"),
		value = formatStatNumber(pet.reportSuccessCount)
	}
	local rate = pet.reportCount ~= 0 and pet.rate or nil
	local rows = {
		pvp and success or participation,
		pvp and participation or success,
		{
			name = text(pvp and "WIN_RATIO" or "EVACUATION_RATIO"),
			value = formatStatPercent(rate)
		}
	}

	if not pvp then
		rows[#rows + 1] = {
			name = text("TOTAL_PROFIT"),
			value = formatStatNumber(pet.totalProfit)
		}
	end

	return rows
end

local function getPetAppearance(templateId)
	if not templateId then
		return
	end

	local pet = require("Data.pet_data")[templateId]

	if not pet then
		return
	end

	local LuaUIUtils = require("Utils.LuaUIUtils")
	local icon = LuaUIUtils.getPetIconByTemplateId(templateId, LuaUIUtils.PET_CARD_ILLUSTRATE_BOOK)
	local name = pet.name and pg.getLocalizationText(pet.name)
	local prototype = require("Data.pet_prototype_data")[templateId]
	local elements = prototype and prototype.elementType and require("Guis.Utils.PetResearchUtils").getElementsInfo(templateId)

	return name, icon, elements
end

function HistoryUtils.getPetCards(record)
	if not record or record.participationCount == 0 then
		return {}
	end

	local player = pg.me
	local ownsRecord = player and record.uid == player.uid
	local pets = ownsRecord and player.pets or EMPTY
	local warehousePets = ownsRecord and player.simplifyPets or EMPTY
	local result, seen = {}, {}

	for _, mode in ipairs({
		"pve",
		"pvp"
	}) do
		for _, pet in ipairs(record[mode .. "Pets"] or EMPTY) do
			if not seen[pet.petId] then
				seen[pet.petId] = true

				local pair = record.petsById[pet.petId]
				local templateId = pair.templateId

				if not templateId then
					local ownedPet = pets[pet.petId] or warehousePets[pet.petId]

					templateId = ownedPet and ownedPet.templateId
				end

				local name, icon, elements = getPetAppearance(templateId)

				result[#result + 1] = {
					petId = pet.petId,
					name = name or pg.getGameString("Transfigure_UnknowParmon"),
					iconUrl = icon,
					elements = elements or {},
					topText = pg.getFormatText(text("PVE_TOP"), tostring(pet.rank)),
					pveInfo = getPetStatRows(pair.pve, false),
					pvpInfo = getPetStatRows(pair.pvp, true)
				}
			end
		end
	end

	return result
end

local function getDefaultRankIcon()
	local bigRank = RankUtils.getBigRankKeys()[1]
	local smallRank = bigRank and RankUtils.getSmallRankKeys(bigRank)[1]
	local config = smallRank and RankUtils.getRankConfig(bigRank, smallRank)

	return config and config.icon
end

function HistoryUtils.renderRank(objectReference, card)
	local function get(key)
		return objectReference:GetRefValue(key)
	end

	local function setText(key, value)
		local widget = get(key)

		if widget then
			ClientTextUtils.setText(widget, value)
		end
	end

	local function active(key, visible)
		local widget = get(key)

		if widget then
			widget:SetActive(visible)
		end
	end

	local rankVisible = card ~= nil and (card.state == 0 or card.state == 1)
	local rank = rankVisible and card.rankInfo or nil
	local icon = get("rankIconUImage")
	local board = get("iconBoardUImage")
	local iconUrl = rank and rank.icon

	if rankVisible and (not iconUrl or iconUrl == "") then
		iconUrl = getDefaultRankIcon()
	end

	local hasIcon = iconUrl ~= nil and iconUrl ~= ""

	if icon then
		icon.url = iconUrl

		icon:SetActive(hasIcon)
	end

	if board then
		board.url = rank and RankUtils.getRankIconBoardUrl(rank.bigRank) or nil
	end

	setText("rankNameUSDFText", rank and rank.name or "")
	setText("rankLevelUSDFText", rank and rank.roman or "")

	local starCountText = get("eggNumUSDFText")

	if starCountText then
		starCountText.supportRichText = true

		ClientTextUtils.setText(starCountText, rank and rank.isTopRank and formatStatNumber(card.starCount) or "")
	end

	active("iconBoardUImage", rank ~= nil and not rank.isTopRank)
	active("eggNumUWidget", rank ~= nil and rank.isTopRank == true)

	local stars = get("eggUList")

	if stars then
		local items = {}
		local showStars = rank ~= nil and not rank.isTopRank and card.starCount ~= nil

		if showStars then
			for index = 1, rank.upNumber do
				items[index] = {
					filled = index <= card.starCount
				}
			end
		end

		function stars.luaRenderItem(button, _, data)
			button:TryChangePage("Stage", data.filled and 1 or 0)
		end

		stars:SetList(items)
		stars:SetActive(showStars)
	end

	active("rankUWidget", rankVisible and (rank ~= nil or hasIcon))
end

return HistoryUtils
