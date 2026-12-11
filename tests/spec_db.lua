-- tests/spec_db.lua: CM.DbBool in Core/Runtime/Runtime.lua (Forever can store 1/0 for booleans)
-- and the Account-Wide Binds migration in CM.InitDatabase.

return function(check, CM, env)
  local savedDB, savedSV = CM.DB, env.CombatModeDB
  local key = "Tester - Realm"
  local function binds(sv)
    env.CombatModeDB = sv
    CM.InitDatabase()
    return CM.DB.char.useGlobalBindings
  end

  check("a new character shares binds", binds({}), true)
  check(
    "an AceDB character with no saved toggle keeps its own",
    binds({ char = { [key] = { reticleTargeting = false } } }),
    false
  )
  check(
    "one AceDB emptied is still known by its profile key",
    binds({ profileKeys = { [key] = "Default" } }),
    false
  )
  check(
    "a saved toggle is left alone",
    binds({ char = { [key] = { useGlobalBindings = true } } }),
    true
  )
  check(
    "another character's history does not count",
    binds({ profileKeys = { ["Other - Realm"] = "Default" }, global = { crosshairY = 0 } }),
    true
  )
  CM.DB, env.CombatModeDB = savedDB, savedSV

  local DbBool = CM.DbBool
  check("nil takes a true default", DbBool(nil, true), true)
  check("nil takes a false default", DbBool(nil, false), false)
  check("nil with no default is false", DbBool(nil), false)
  check("false stays false", DbBool(false, true), false)
  check("0 is false", DbBool(0, true), false)
  check("true stays true", DbBool(true, false), true)
  check("1 is true", DbBool(1, false), true)
  check("any other value is true", DbBool("yes", false), true)
end
