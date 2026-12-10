-- chunkname: @C:\\dev\\jkroot\\ws\\workspace\\XWinPublish\\proj\\p4dir\\client\\LuaScripts\\Common\\Bitset52.lua

local Bitset = require("Common.Bitset")
local band, bor, lshift = Bitset.band, Bitset.bor, Bitset.lshift
local bnot = Bitset.bnot
local floor = math.floor
local Bitset52 = {}
local WORD_SIZE = 4294967296
local BIT_COUNT = 52
local FULL_MASK = 2^BIT_COUNT - 1
local singleBitMasks, wordBitOffsets

local function initBitTables()
	singleBitMasks = {}

	for n = 0, BIT_COUNT do
		singleBitMasks[n] = 2^n
	end

	wordBitOffsets = {}

	for n = 0, 31 do
		wordBitOffsets[Bitset.lshift(1, n)] = n + 1
	end
end

local function combineWords(op, x, y)
	if x < WORD_SIZE and y < WORD_SIZE then
		return op(x, y) % WORD_SIZE
	end

	local low = op(x % WORD_SIZE, y % WORD_SIZE) % WORD_SIZE
	local highX = x >= WORD_SIZE and math.floor(x / WORD_SIZE) or 0
	local highY = y >= WORD_SIZE and math.floor(y / WORD_SIZE) or 0
	local high = op(highX, highY)

	return high * WORD_SIZE + low
end

function Bitset52.band(x, y)
	return combineWords(Bitset.band, x, y)
end

function Bitset52.bor(x, y)
	return combineWords(Bitset.bor, x, y)
end

function Bitset52.bxor(x, y)
	return combineWords(Bitset.bxor, x, y)
end

function Bitset52.bnot(x)
	return FULL_MASK - (x < 0 and x % WORD_SIZE or x)
end

function Bitset52.lshift(x, n)
	if n >= BIT_COUNT then
		return 0
	end

	if not singleBitMasks then
		initBitTables()
	end

	if x < 0 then
		x = x % WORD_SIZE
	end

	return x % singleBitMasks[BIT_COUNT - n] * singleBitMasks[n]
end

function Bitset52.rshift(x, n)
	if n >= BIT_COUNT then
		return 0
	end

	if not singleBitMasks then
		initBitTables()
	end

	if x < 0 then
		x = x % WORD_SIZE
	end

	return floor(x / singleBitMasks[n])
end

function Bitset52.getBit(value, offset)
	local mask = lshift(1, (offset - 1) % 32)

	if offset <= 32 then
		if value >= WORD_SIZE then
			value = value % WORD_SIZE
		end

		return band(value, mask) ~= 0
	end

	return value >= WORD_SIZE and band(floor(value / WORD_SIZE), mask) ~= 0
end

function Bitset52.setBit(value, offset)
	local mask = lshift(1, (offset - 1) % 32)

	if offset <= 32 then
		if value < WORD_SIZE then
			return bor(value, mask) % WORD_SIZE
		end

		local missing = band((FULL_MASK - value) % WORD_SIZE, mask)

		return value + (missing < 0 and 2147483648 or missing)
	end

	if value < 0 then
		value = value % WORD_SIZE
	end

	local high = floor(value / WORD_SIZE)

	return value + (bor(high, mask) - high) * WORD_SIZE
end

function Bitset52.clrBit(value, offset)
	local mask = lshift(1, (offset - 1) % 32)

	if offset <= 32 then
		if value < WORD_SIZE then
			return band(value, bnot(mask)) % WORD_SIZE
		end

		local removed = band(value % WORD_SIZE, mask)

		return value - (removed < 0 and 2147483648 or removed)
	end

	if value < WORD_SIZE then
		return value < 0 and value % WORD_SIZE or value
	end

	local high = floor(value / WORD_SIZE)

	return value - band(high, mask) * WORD_SIZE
end

function Bitset52.popLowestBit(value)
	if not singleBitMasks then
		initBitTables()
	end

	if value < 0 then
		value = value % WORD_SIZE
	end

	local word = value % WORD_SIZE
	local base = 0

	if word == 0 then
		word = value / WORD_SIZE
		base = 32
	end

	local offset = base + wordBitOffsets[Bitset.band(word, -word)]

	return offset, value - singleBitMasks[offset - 1]
end

return Bitset52
