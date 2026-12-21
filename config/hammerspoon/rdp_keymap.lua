-- Windows App (Remote Desktop) 前面時のみ、修飾キーを Windows 向けに入れ替える
--   Mac Cmd -> Ctrl
--   Mac 右 Alt -> Cmd (Windows App は Cmd を Windows キーとして送る)
--   Mac 左 Alt -> Alt のまま
-- 前提: Windows App の設定で Copy/Cut/Paste/Select All/Undo/Find と Allow Close (⌘W) をオフにする
--       (Cmd をアプリ側でも変換するため、Alt+C などが Ctrl+C になってしまう)
--
-- フラグは setFlags ではなく rawFlags で書き換える。setFlags は cmd/alt/shift/ctrl/fn の
-- 5 ビットから作り直すので、左右の区別などデバイス別ビットが消えてしまうため。
-- 変換が不要なイベントには触らない。
local rdp = {}

local logger = hs.logger.new("rdp_keymap", "info")
local eventtap = hs.eventtap
local types = eventtap.event.types
local keycodes = hs.keycodes.map
local m = eventtap.event.rawFlagMasks

rdp.debug = false -- true にすると変換前後を Hammerspoon Console に出す

local modifierKeyMap = {
  [keycodes.cmd] = keycodes.ctrl,
  [keycodes.rightcmd] = keycodes.rightctrl,
  [keycodes.rightalt] = keycodes.rightcmd,
}

-- Raycast に Alt+<key> を登録しているキー。Windows App 前面ではリモートへ送る
local forward = {}
for _, k in ipairs({ "space", "i" }) do forward[keycodes[k]] = true end

local appNames = {}
local isTarget = function(app)
  return app ~= nil and appNames[app:name()] == true
end

local function has(raw, mask) return raw & mask ~= 0 end

-- Cmd -> Ctrl, 右 Alt -> Cmd (Windows キー)。左 Alt は Alt のまま。
-- 左右のデバイスビットも対応させる
local function remapFlags(raw)
  local cmdBits = m.command | m.deviceLeftCommand | m.deviceRightCommand
  local rightAlt = has(raw, m.deviceRightAlternate)
  local leftAlt = has(raw, m.deviceLeftAlternate)
  local out = raw & ~(cmdBits | m.deviceRightAlternate)
  -- 右 Alt だけが押されているなら alternate ビットも落とす (左 Alt が残っていれば維持)
  if rightAlt and not leftAlt then out = out & ~m.alternate end

  if has(raw, m.command) then
    out = out | m.control
    if has(raw, m.deviceLeftCommand) then out = out | m.deviceLeftControl end
    if has(raw, m.deviceRightCommand) then out = out | m.deviceRightControl end
  end
  if rightAlt then
    out = out | m.command | m.deviceRightCommand
  end
  return out
end

local function handler(event)
  local app = hs.application.frontmostApplication()
  if not isTarget(app) then return false end

  local raw = event:rawFlags()
  local newRaw = remapFlags(raw)
  local keycode = event:getKeyCode()
  local newKeycode = modifierKeyMap[keycode] or keycode

  if rdp.debug then
    logger.i(string.format("type=%d key=%s->%s raw=0x%x->0x%x", event:getType(),
      hs.keycodes.map[keycode] or keycode, hs.keycodes.map[newKeycode] or newKeycode, raw, newRaw))
  end

  -- Raycast 等に登録している Alt+<key> は、元のイベントを捨ててリモートへ直接送る。
  -- (右 Alt だけのときは Win+<key> として通常の変換に任せる)
  local type = event:getType()
  if forward[keycode] and type ~= types.flagsChanged and has(raw, m.alternate)
      and not (has(raw, m.deviceRightAlternate) and not has(raw, m.deviceLeftAlternate)) then
    local down = type == types.keyDown
    hs.eventtap.event.newKeyEvent(keycode, down):rawFlags(newRaw):post(app)
    return true
  end

  -- 変換が不要なら触らない (Ctrl+C など)
  if newRaw == raw and newKeycode == keycode then return false end

  event:setKeyCode(newKeycode)
  event:rawFlags(newRaw)
  return false
end

local tap = eventtap.new({ types.flagsChanged, types.keyDown, types.keyUp }, handler)

rdp.new = function(names)
  for _, n in ipairs(names) do appNames[n] = true end
  tap:start()
  logger.i("rdp_keymap started")
end

rdp.tap = tap -- Console から require("rdp_keymap").tap:stop() で無効化して切り分けできる

return rdp
