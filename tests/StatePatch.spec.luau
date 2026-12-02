--!strict
-- Focused standalone cases for src/StatePatch.luau.

local StatePatch = require("../src/StatePatch")

local cases = {}

local function case(name, callback)
	table.insert(cases, { name = name, callback = callback })
end

case("sets a root value", function()
	local nextState = StatePatch.apply({ coins = 4 }, { set = { { path = { "coins" }, value = 5 } } })
	assert(nextState.coins == 5)
end)

case("sets a nested value", function()
	local nextState = StatePatch.apply({ player = { coins = 4 } }, { set = { { path = { "player", "coins" }, value = 9 } } })
	assert(nextState.player.coins == 9)
end)

case("creates a missing path", function()
	local nextState = StatePatch.apply({}, { set = { { path = { "player", "mood" }, value = "happy" } } })
	assert(nextState.player.mood == "happy")
end)

case("deletes a root value", function()
	local nextState = StatePatch.apply({ temporary = true }, { delete = { { path = { "temporary" } } } })
	assert(nextState.temporary == nil)
end)

case("deletes a nested value", function()
	local nextState = StatePatch.apply({ player = { coins = 4, mood = "calm" } }, { delete = { { path = { "player", "mood" } } } })
	assert(nextState.player.mood == nil)
	assert(nextState.player.coins == 4)
end)

case("does not mutate the previous snapshot", function()
	local previous = { player = { coins = 4 } }
	StatePatch.apply(previous, { set = { { path = { "player", "coins" }, value = 10 } } })
	assert(previous.player.coins == 4)
end)

case("shares an untouched subtree", function()
	local previous = { player = { coins = 4 }, daycare = { open = true } }
	local nextState = StatePatch.apply(previous, { set = { { path = { "player", "coins" }, value = 10 } } })
	assert(nextState.daycare == previous.daycare)
end)

case("clones a changed branch", function()
	local previous = { player = { coins = 4 } }
	local nextState = StatePatch.apply(previous, { set = { { path = { "player", "coins" }, value = 10 } } })
	assert(nextState.player ~= previous.player)
end)

case("applies multiple operations", function()
	local previous = { player = { coins = 4, notice = "hello" } }
	local nextState = StatePatch.apply(previous, {
		set = { { path = { "player", "coins" }, value = 12 } },
		delete = { { path = { "player", "notice" } } },
	})
	assert(nextState.player.coins == 12)
	assert(nextState.player.notice == nil)
end)

case("copies a table payload", function()
	local payload = { name = "Boo" }
	local nextState = StatePatch.apply({}, { set = { { path = { "monster" }, value = payload } } })
	payload.name = "Changed later"
	assert(nextState.monster.name == "Boo")
end)

case("an empty patch returns a new root and shares children", function()
	local previous = { player = { coins = 4 } }
	local nextState = StatePatch.apply(previous, {})
	assert(nextState ~= previous)
	assert(nextState.player == previous.player)
end)

local passed = 0
for _, item in cases do
	local ok, failure = pcall(item.callback)
	if not ok then
		error(string.format("FAIL: %s\n%s", item.name, tostring(failure)))
	end
	passed += 1
end

assert(passed == 11, "expected 11 focused cases")
print(string.format("PASS: %d focused StatePatch cases", passed))

