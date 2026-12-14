-- Pencere yönetimi kısayolları
local hyper = {"ctrl", "alt"}

-- Tam ekran (native fullscreen) olmadan ekranı kaplat
local function fill(win)
  if not win then return end
  win:setFrame(win:screen():frame())
end

-- Pencereyi diğer monitöre taşı ve ekranı kaplat
local function moveToScreen(dir)
  local win = hs.window.focusedWindow()
  if not win then return end
  if win:isFullScreen() then win:setFullScreen(false); hs.timer.usleep(700000) end
  local target = (dir == "next") and win:screen():next() or win:screen():previous()
  win:moveToScreen(target, false, true, 0)
  fill(win)
end

hs.hotkey.bind(hyper, "right", function() moveToScreen("next") end)
hs.hotkey.bind(hyper, "left",  function() moveToScreen("prev") end)
hs.hotkey.bind(hyper, "return", function()
  local win = hs.window.focusedWindow()
  if win and win:isFullScreen() then win:setFullScreen(false); hs.timer.usleep(700000) end
  fill(win)
end)

-- Tam ekran kalması gereken uygulamalar (oyunlar, Steam, Steam Link, Parsec...)
-- Yeni uygulama eklemek için bundle ID ya da adını buraya yaz.
local keepFullscreen = {
  ["com.valvesoftware.steam"] = true,
  ["com.valvesoftware.steamlink"] = true,
  ["com.parsec.app"] = true,
  ["tv.parsec.www"] = true,
}
local keepNames = { "Steam", "Steam Link", "Parsec" }

local function shouldKeep(app)
  if not app then return true end
  if keepFullscreen[app:bundleID() or ""] then return true end
  local name = app:name() or ""
  for _, n in ipairs(keepNames) do
    if name:find(n, 1, true) then return true end
  end
  -- Steam üzerinden başlatılan oyunlar genelde bu klasörden çalışır
  local path = app:path() or ""
  if path:find("/steamapps/", 1, true) or path:find("/Games/", 1, true) then return true end
  return false
end

-- Bir pencere tam ekrana geçerse, tam ekrandan çıkar ve ekranı kaplat
local wf = hs.window.filter.new(nil)
wf:subscribe(hs.window.filter.windowFullscreened, function(win)
  if not win or shouldKeep(win:application()) then return end
  win:setFullScreen(false)
  hs.timer.doAfter(0.8, function() fill(win) end)
end)

hs.alert.show("Hammerspoon yüklendi")
