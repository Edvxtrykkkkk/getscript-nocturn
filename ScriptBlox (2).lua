-- !ScriptBlox
-- Create Nocturn, search script.
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local executorEnv = getfenv() :: any

local function resolveHost(): Instance
	local getHiddenUi = executorEnv.gethui or executorEnv.get_hidden_gui
	if type(getHiddenUi) == "function" then
		local ok, hidden = pcall(getHiddenUi)
		if ok and typeof(hidden) == "Instance" then
			return hidden
		end
	end

	local ok, coreGui = pcall(function()
		return game:GetService("CoreGui")
	end)
	if ok and typeof(coreGui) == "Instance" then
		return coreGui
	end

	local players = game:GetService("Players")
	local player = players.LocalPlayer
	return player:WaitForChild("PlayerGui")
end

local host = resolveHost()

local GUI: {[string]: any} = {}

local function generateName()
    local bytes = {}

    for i = 1, 32 do
        bytes[i] = string.char(math.random(0, 255))
    end

    return "_nocturn_" .. table.concat(bytes)
end

local function create(className)
    local object = Instance.new(className)
    object.Name = generateName()
    return object
end

local Env = executorEnv

local ApiEnv = {
	request = Env.request or (Env.syn and Env.syn.request) or (Env.http and Env.http.request) or Env.http_request,
	load = Env.loadstring or Env.load,
	clip = Env.setclipboard or Env.toclipboard,
	gethui = Env.gethui or Env.get_hidden_gui,
	protect = Env.syn and Env.syn.protect_gui,
	writefile = Env.writefile,
	readfile = Env.readfile,
	isfile = Env.isfile,
	isfolder = Env.isfolder,
	makefolder = Env.makefolder,
	delfile = Env.delfile,
	delfolder = Env.delfolder,
	listfiles = Env.listfiles,
	getcustomasset = Env.getcustomasset or Env.getsynasset,
}


local Const = {
	AUTHOR = "Nocturn",
	CREATOR = "Nocturn",
	BASE = "https://scriptblox.com",
	ROOT = "Chasse-Scriptblox",
	W = 420,
	H = 320,
	MIN_W = 360,
	MIN_H = 320,
	MAX_W = 720,
	MAX_H = 520,
	HEADER = 18,
	BAR = 14,
	LOGO_URL = "https://files.catbox.moe/i7a0eo.ico",
	TOP = 66,
	CTRL = 24,
	GRIP = 8,
	CARD_MIN = 160,
	CARD_H = 150,
	LINE = 14,
	MAX_API = 20,
	CHUNK = 6,
	FILE_LINES = 2000,
	TEXTBOX_LIMIT = 199999,
}

Const.C = {
	input = Color3.fromRGB(36, 36, 36),
	panel = Color3.fromRGB(43, 43, 43),
	bar = Color3.fromRGB(53, 53, 53),
	track = Color3.fromRGB(39, 39, 39),
	popup = Color3.fromRGB(32, 32, 32),
	button = Color3.fromRGB(62, 62, 62),
	hover = Color3.fromRGB(77, 77, 77),
	disabled = Color3.fromRGB(53, 53, 53),
	select = Color3.fromRGB(11, 90, 175),
	accent = Color3.fromRGB(0, 120, 215),
	accentHover = Color3.fromRGB(28, 140, 232),
	blue = Color3.fromRGB(77, 178, 255),
	fg = Color3.fromRGB(255, 255, 255),
	muted = Color3.fromRGB(170, 170, 170),
	ok = Color3.fromRGB(92, 200, 130),
	warn = Color3.fromRGB(230, 184, 76),
	err = Color3.fromRGB(240, 100, 100),
	shadow = Color3.fromRGB(0, 0, 0),
	brand = Color3.fromRGB(139, 92, 246),
	orange = Color3.fromRGB(255, 152, 56),
	cyan = Color3.fromRGB(86, 204, 220),
	blurple = Color3.fromRGB(114, 137, 255),
	raised = Color3.fromRGB(44, 44, 44),
	active = Color3.fromRGB(56, 56, 56),
	syn = {
		kw = "#569cd6",
		str = "#a9d1ff",
		num = "#7fc8ff",
		cmt = "#7f8b99",
		lib = "#4db2ff",
		call = "#d2e6ff",
		punct = "#a8a8a8",
		key = "#8ecbff",
	},
}

Const.SYN = Const.C.syn

Const.TINT = {}
for color, names in pairs({
	blue = "search scan-search house layout-list copy eye network info mouse-pointer-click loader-circle",
	ok = "thumbs-up map code download",
	err = "thumbs-down frown eraser",
	warn = "key pen-line annoyed",
	orange = "bookmark Bookmark-Fill activity trending-up terminal",
	cyan = "user-round feather link globe refresh-cw",
	brand = "gamepad-2 funnel-filter tags",
	blurple = "discord",
}) do
	for name in string.gmatch(names, "%S+") do
		Const.TINT[name] = Const.C[color]
	end
end

Const.FONT = {
	title = {Enum.Font.BuilderSansMedium, 12},
	control = {Enum.Font.BuilderSansMedium, 12},
	label = {Enum.Font.BuilderSans, 11},
	code = {Enum.Font.Code, 12},
}

Const.ICON = {
	logo = "rbxassetid://122926744824622",
	download = "rbxassetid://134814648082393",
	bookmark = "rbxassetid://121093149326239",
	["Bookmark-Fill"] = "rbxassetid://74987060545093",
	regex = "rbxassetid://100727200791841",
	search = "rbxassetid://121018724060431",
	["chevron-up"] = "rbxassetid://122444883127455",
	["chevron-down"] = "rbxassetid://134243273101015",
	["chevron-left"] = "rbxassetid://73780377692148",
	["chevron-right"] = "rbxassetid://92473583511724",
	["arrow-up"] = "rbxassetid://132169295529879",
	["arrow-down"] = "rbxassetid://139953983876976",
	["arrow-left"] = "rbxassetid://110584697029162",
	["arrow-right"] = "rbxassetid://98441433119968",
	key = "rbxassetid://96510194465420",
	["shield-check"] = "rbxassetid://87354736164608",
	copy = "rbxassetid://78979572434545",
	code = "rbxassetid://130150477351734",
	["scan-search"] = "rbxassetid://80009010551347",
	["layout-list"] = "rbxassetid://87462136296578",
	eye = "rbxassetid://100033680381365",
	play = "rbxassetid://135609604299893",
	tags = "rbxassetid://107179263080798",
	["link-2"] = "rbxassetid://86072351557466",
	globe = "rbxassetid://114238209622913",
	activity = "rbxassetid://94212016861936",
	annoyed = "rbxassetid://80064369052011",
	check = "rbxassetid://93898873302694",
	crown = "rbxassetid://127843403295538",
	["ellipsis-vertical"] = "rbxassetid://117978708573781",
	eraser = "rbxassetid://133957773112410",
	feather = "rbxassetid://91872927606406",
	link = "rbxassetid://131607023382430",
	frown = "rbxassetid://124407301067982",
	["funnel-filter"] = "rbxassetid://108829540827529",
	["gamepad-2"] = "rbxassetid://92483947987410",
	house = "rbxassetid://98755624629571",
	info = "rbxassetid://124560466474914",
	map = "rbxassetid://95107167260947",
	["loader-circle"] = "rbxassetid://116535712789945",
	menu = "rbxassetid://77021539815611",
	minus = "rbxassetid://118026365011536",
	["mouse-pointer-click"] = "rbxassetid://107150227368485",
	network = "rbxassetid://127410729922644",
	["pen-line"] = "rbxassetid://109108135755303",
	["refresh-cw"] = "rbxassetid://138133190015277",
	terminal = "rbxassetid://106783148545356",
	["thumbs-up"] = "rbxassetid://111137070767020",
	["thumbs-down"] = "rbxassetid://87794009914015",
	["trending-up"] = "rbxassetid://81819858538839",
	["trending-down"] = "rbxassetid://139309232226438",
	["triangle-alert"] = "rbxassetid://125920361880643",
	["user-round"] = "rbxassetid://136485052187963",
	x = "rbxassetid://110786993356448",
	ellipsis = "rbxassetid://140019550645825",
	Expand = "rbxassetid://136612013728069",
	Collapse = "rbxassetid://117796781690923",
	discord = "rbxassetid://109798031608756",
}

do
	local yesNo = {{"Any", nil}, {"Yes", "1"}, {"No", "0"}}
	Const.FILTERS = {
		{id = "sortBy", group = "General", text = "Sort by", default = 1, options = {
			{"Default", nil}, {"Updated", "updatedAt"}, {"Created", "createdAt"}, {"Views", "views"},
			{"Likes", "likeCount"}, {"Dislikes", "dislikeCount"}, {"Accuracy", "accuracy"},
		}},
		{id = "order", text = "Order", short = {"Auto", "Desc", "Asc"}, default = 1, options = {{"Default", nil}, {"Descending", "desc"}, {"Ascending", "asc"}}},
		{id = "mode", text = "Mode", default = 1, options = {{"All", nil}, {"Free", "free"}, {"Paid", "paid"}}},
		{id = "verified", group = "Status", text = "Verified", default = 1, options = yesNo},
		{id = "key", text = "Key", default = 1, options = yesNo},
		{id = "universal", text = "Universal", default = 1, options = yesNo},
		{id = "patched", text = "Patched", default = 1, options = yesNo},
		{id = "strict", group = "Result", text = "Strict", default = 1, check = true, options = {{"On", "true"}, {"Off", "false"}}},
		{id = "preview", text = "Preview", default = 1, check = true, options = {{"On", "1"}, {"Off", "0"}}},
	}
	Const.RANK = {}
	local order = {
		"success", "author", "creator", "error", "data", "query", "page", "total_pages", "total", "scripts",
		"id", "title", "slug", "game", "game_id", "game_image", "image", "verified", "key", "views",
		"likes", "dislikes", "script_type", "is_universal", "is_hub", "is_patched", "script", "features",
		"tags", "key_link", "discord", "visibility", "created_at", "updated_at", "last_bump", "matched", "owner",
		"username", "status", "profile_picture",
	}
	for i, k in ipairs(order) do
		Const.RANK[k] = i
	end
end

local NULL = setmetatable({}, {__tostring = function() return "null" end})

local State = {
	conns = {},
	cardConns = {},
	popupConns = {},
	spinners = {},
	pulses = {},
	pageCache = {},
	history = {},
	runs = {},
	favorites = {},
	legacy = {},
	crumbConns = {},
	likeLabels = setmetatable({}, {__mode = "k"}),
	grids = {},
	filter = {},
	max = 10,
	page = 1,
	gen = 0,
	mode = "home",
	query = "",
	items = {},
	shownPage = 1,
	totalPages = 0,
	current = nil,
	editing = false,
	minimized = false,
	w = Const.W,
	h = Const.H,
	edits = {},
	raw = setmetatable({}, {__mode = "k"}),
	hydrated = setmetatable({}, {__mode = "k"}),
	cards = {},
	assets = {},
	queue = {},
	workers = 0,
	json = "",
	drag = nil,
	hold = 0,
	closed = false,
	order = 0,
	tab = "Results",
}

for _, f in ipairs(Const.FILTERS) do
	State.filter[f.id] = f.default
end

local Utils = {}
local Engine = {}
local UI = {}
local Viewer = {}
local App = {}

Viewer.__index = Viewer

function Utils.val(v)
	if v == NULL then
		return nil
	end
	return v
end

function Utils.on(signal, fn, bag)
	local conn = signal:Connect(fn)
	table.insert(bag or State.conns, conn)
	return conn
end

function Utils.disconnect(bag)
	for _, c in ipairs(bag) do
		c:Disconnect()
	end
	table.clear(bag)
end

function Utils.esc(s)
	return (tostring(s):gsub("[&<>\"']", {["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;", ['"'] = "&quot;", ["'"] = "&apos;"}))
end

function Utils.clip(text)
	if type(ApiEnv.clip) ~= "function" then
		return false
	end
	return (pcall(ApiEnv.clip, text))
end

function Utils.fullUrl(p)
	if type(p) ~= "string" or p == "" then
		return nil
	end
	if p:sub(1, 4) == "http" then
		return p
	end
	return Const.BASE .. p
end

function Utils.short(n)
	n = tonumber(n) or 0
	if n >= 1000000 then
		return string.format("%.1fM", n / 1000000)
	elseif n >= 1000 then
		return string.format("%.1fk", n / 1000)
	end
	return tostring(math.floor(n))
end

function Utils.fmtNum(v)
	if v ~= v or v == math.huge or v == -math.huge then
		return "null"
	end
	if v == math.floor(v) and math.abs(v) < 1e15 then
		return string.format("%d", v)
	end
	return tostring(v)
end

function Utils.encodeString(s)
	local ok, enc = pcall(function()
		return HttpService:JSONEncode({s})
	end)
	if ok then
		return enc:sub(2, -2)
	end
	return '"' .. tostring(s):gsub('[%c"\\\128-\255]', "?") .. '"'
end

function Utils.pretty(value)
	local out = {}
	local rank = Const.RANK
	local function walk(v, depth)
		local t = type(v)
		if v == nil or v == NULL then
			table.insert(out, "null")
		elseif t == "boolean" then
			table.insert(out, tostring(v))
		elseif t == "number" then
			table.insert(out, Utils.fmtNum(v))
		elseif t == "string" then
			table.insert(out, Utils.encodeString(v))
		elseif t == "table" then
			local pad = string.rep("  ", depth + 1)
			local close = "\n" .. string.rep("  ", depth)
			if #v > 0 then
				table.insert(out, "[")
				for i = 1, #v do
					table.insert(out, (i > 1 and ",\n" or "\n") .. pad)
					walk(v[i], depth + 1)
				end
				table.insert(out, close .. "]")
			elseif next(v) == nil then
				table.insert(out, "[]")
			else
				local keys = {}
				for k in pairs(v) do
					table.insert(keys, tostring(k))
				end
				table.sort(keys, function(a, b)
					local ra, rb = rank[a] or 1000, rank[b] or 1000
					if ra ~= rb then
						return ra < rb
					end
					return a < b
				end)
				table.insert(out, "{")
				for i, k in ipairs(keys) do
					table.insert(out, (i > 1 and ",\n" or "\n") .. pad .. Utils.encodeString(k) .. ": ")
					walk(v[k], depth + 1)
				end
				table.insert(out, close .. "}")
			end
		else
			table.insert(out, "null")
		end
	end
	walk(value, 0)
	return table.concat(out)
end

function Utils.filterValue(id)
	for _, f in ipairs(Const.FILTERS) do
		if f.id == id then
			local option = f.options[State.filter[id]]
			return option[2]
		end
	end
	return nil
end

function Utils.filterQuery(isSearch)
	local parts = {}
	for _, id in ipairs({"mode", "verified", "key", "universal", "patched", "sortBy", "order"}) do
		local v = Utils.filterValue(id)
		if v and (isSearch or v ~= "accuracy") then
			table.insert(parts, "&" .. id .. "=" .. v)
		end
	end
	return table.concat(parts)
end

function Engine.request(url, headers)
	if type(ApiEnv.request) ~= "function" then
		return nil, "Executor does not support request"
	end
	local ok, res = pcall(ApiEnv.request, {
		Url = url,
		Method = "GET",
		Headers = headers or {
			["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36",
			["Accept"] = "application/json",
		},
	})
	if not ok or type(res) ~= "table" then
		return nil, tostring(res)
	end
	return res
end

function Engine.json(path)
	local res, err = Engine.request(Const.BASE .. path)
	if not res then
		return nil, 0, err
	end
	local code = tonumber(res.StatusCode) or 0
	local ok, json = pcall(function()
		return HttpService:JSONDecode(res.Body or "")
	end)
	if not ok or type(json) ~= "table" then
		return nil, code, "Response is not JSON (" .. code .. ")"
	end
	if code < 200 or code >= 300 then
		return nil, code, tostring(json.message or ("HTTP " .. code))
	end
	if json.message and not json.result and not json.script then
		return nil, code, tostring(json.message)
	end
	return json, code
end

function Engine.segment(value)
	return (tostring(value):gsub("[^%w%-%._~]", function(c)
		return string.format("%%%02X", string.byte(c))
	end))
end

function Engine.raw(slug)
	local res = Engine.request(Const.BASE .. "/api/script/raw/" .. Engine.segment(slug), {["Accept"] = "text/plain, */*"})
	local code = res and tonumber(res.StatusCode) or 0
	local body = res and res.Body
	if code < 200 or code >= 300 or type(body) ~= "string" then
		return nil
	end
	local head = body:sub(1, 64):lower()
	if head:find("^%s*<!doctype") or head:find("^%s*<html") then
		return nil
	end
	local ok, json = pcall(function()
		return HttpService:JSONDecode(body)
	end)
	if ok and type(json) == "table" then
		if type(json.script) == "string" then
			return json.script
		end
		if json.message then
			return nil
		end
	end
	return body
end

function Engine.detail(slug)
	local json = Engine.json("/api/script/" .. Engine.segment(slug))
	local detail = json and json.script
	if type(detail) ~= "table" then
		return nil
	end
	if type(detail.script) ~= "string" or detail.script == "" then
		detail.script = Engine.raw(slug)
	end
	return detail
end

function Engine.item(s, detail)
	local d = detail or {}
	local listGame = type(s.game) == "table" and s.game or {}
	local fullGame = type(d.game) == "table" and d.game or {}
	local owner = d.owner
	local function pick(key)
		local value = d[key]
		if value == nil then
			value = s[key]
		end
		return value
	end
	local item = {
		id = s._id or "",
		title = s.title or "",
		slug = s.slug or "",
		game = fullGame.name or listGame.name or "Universal",
		game_id = fullGame.gameId or listGame.gameId or NULL,
		game_image = Utils.fullUrl(listGame.imageUrl) or Utils.fullUrl(fullGame.imageUrl) or NULL,
		image = Utils.fullUrl(d.image) or Utils.fullUrl(s.image) or NULL,
		verified = pick("verified") or false,
		key = pick("key") or false,
		views = pick("views") or 0,
		likes = (detail and detail.likeCount) or s.likeCount or 0,
		dislikes = (detail and detail.dislikeCount) or s.dislikeCount or 0,
		script_type = pick("scriptType") or "free",
		is_universal = pick("isUniversal") or false,
		is_hub = pick("isHub") or false,
		is_patched = pick("isPatched") or false,
		script = d.script or s.script or "",
		features = (detail and detail.features) or s.features or "",
		tags = (detail and detail.tags) or s.tags or {},
		key_link = (detail and detail.keyLink) or NULL,
		discord = (detail and detail.discord) or NULL,
		visibility = (detail and detail.visibility) or "public",
		created_at = pick("createdAt") or "",
		updated_at = pick("updatedAt") or "",
		last_bump = s.lastBump or "",
		matched = s.matched or {},
		owner = owner and {
			username = owner.username or "",
			verified = owner.verified or false,
			status = owner.status or "",
			profile_picture = owner.profilePicture and Utils.fullUrl(owner.profilePicture) or NULL,
		} or NULL,
	}
	State.raw[item] = s
	State.hydrated[item] = detail ~= nil
	return item
end

function Engine.list(scripts, withDetail, gen)
	local list = {}
	for idx, s in ipairs(scripts) do
		if State.closed or gen ~= State.gen then
			return nil
		end
		local detail
		if withDetail and s.slug and s.slug ~= "" then
			App.status(("Detail %d/%d"):format(idx, #scripts), "muted")
			local ok, d = pcall(Engine.detail, s.slug)
			if ok then
				detail = d
			end
		end
		table.insert(list, Engine.item(s, detail))
	end
	return list
end

function Engine.search(query, page)
	local path = ("/api/script/search?page=%d&strict=%s&q=%s&max=%d"):format(
		page, Utils.filterValue("strict"), HttpService:UrlEncode(query), State.max) .. Utils.filterQuery(true)
	return Engine.json(path)
end

function Engine.latest(page)
	return Engine.json(("/api/script/fetch?page=%d&max=%d"):format(page, State.max) .. Utils.filterQuery(false))
end

function Engine.trending()
	return Engine.json("/api/script/trending")
end

function Engine.canCache()
	return type(ApiEnv.writefile) == "function" and type(ApiEnv.getcustomasset) == "function"
		and type(ApiEnv.makefolder) == "function" and type(ApiEnv.isfolder) == "function"
end

function Engine.ensureFolders()
	for _, path in ipairs({Const.ROOT, Const.ROOT .. "/game_image", Const.ROOT .. "/image"}) do
		local ok, exists = pcall(ApiEnv.isfolder, path)
		if not (ok and exists) then
			pcall(ApiEnv.makefolder, path)
		end
	end
end

function Engine.clearCache()
	table.clear(State.assets)
	if type(ApiEnv.isfolder) ~= "function" then
		return
	end
	for _, sub in ipairs({"game_image", "image"}) do
		local path = Const.ROOT .. "/" .. sub
		local ok, exists = pcall(ApiEnv.isfolder, path)
		if ok and exists then
			if type(ApiEnv.listfiles) == "function" and type(ApiEnv.delfile) == "function" then
				local listed, files = pcall(ApiEnv.listfiles, path)
				if listed and type(files) == "table" then
					for _, file in ipairs(files) do
						pcall(ApiEnv.delfile, file)
					end
				end
			elseif type(ApiEnv.delfolder) == "function" then
				pcall(ApiEnv.delfolder, path)
			end
		end
	end
end

function Engine.hash(s)
	local h = 5381
	for i = 1, #s do
		h = bit32.band(h * 33 + string.byte(s, i), 0xFFFFFFFF)
	end
	return string.format("%08x%x", h, #s)
end

function Engine.download(url, sub)
	if State.assets[url] ~= nil then
		return State.assets[url]
	end
	local candidates = {url}
	if url:find("/Image/Webp/", 1, true) then
		table.insert(candidates, 1, (url:gsub("/Image/Webp/", "/Image/Png/")))
	end
	for _, candidate in ipairs(candidates) do
		local res = Engine.request(candidate, {["Accept"] = "image/png,image/jpeg"})
		local body = res and res.Body
		if State.closed then
			return false
		end
		if type(body) == "string" then
			local ext = (body:sub(2, 4) == "PNG" and ".png") or (body:sub(1, 2) == "\255\216" and ".jpg")
			if ext then
				Engine.ensureFolders()
				local path = Const.ROOT .. "/" .. sub .. "/" .. Engine.hash(url) .. ext
				if pcall(ApiEnv.writefile, path, body) then
					local ok, asset = pcall(ApiEnv.getcustomasset, path)
					if ok and type(asset) == "string" then
						State.assets[url] = asset
						return asset
					end
				end
			end
		end
	end
	State.assets[url] = false
	return false
end

function Engine.thumb(url, sub, target)
	if not url or Utils.filterValue("preview") ~= "1" or not Engine.canCache() then
		return
	end
	table.insert(State.queue, {url = url, sub = sub, target = target})
	if State.workers >= 3 then
		return
	end
	State.workers = State.workers + 1
	task.spawn(function()
		while not State.closed and #State.queue > 0 do
			local job = table.remove(State.queue, 1)
			if job.target.Parent then
				local ok, asset = pcall(Engine.download, job.url, job.sub)
				if ok and asset and job.target.Parent then
					job.target.Image = asset
					job.target.Visible = true
				elseif job.target.Parent then
					job.target:SetAttribute("Failed", true)
				end
			end
		end
		State.workers = State.workers - 1
	end)
end

function UI.new(className, props)
	local o = create(className)
	if o:IsA("GuiObject") then
		o.BorderSizePixel = 0
		State.order = State.order + 1
		o.LayoutOrder = State.order
	end
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then
			parent = v
		else
			o[k] = v
		end
	end
	o.Parent = parent
	return o
end

function UI.frame(parent, size, color, props)
	local f = UI.new("Frame", {Size = size, BackgroundTransparency = color and 0 or 1})
	if color then
		f.BackgroundColor3 = color
	end
	for k, v in pairs(props or {}) do
		f[k] = v
	end
	f.Parent = parent
	return f
end

function UI.list(parent, horizontal, gap, props)
	local layout = UI.new("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
		Padding = UDim.new(0, gap or 4),
		VerticalAlignment = horizontal and Enum.VerticalAlignment.Center or Enum.VerticalAlignment.Top,
	})
	for k, v in pairs(props or {}) do
		layout[k] = v
	end
	layout.Parent = parent
	return layout
end

function UI.pad(parent, l, t, r, b)
	return UI.new("UIPadding", {
		PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t or l),
		PaddingRight = UDim.new(0, r or l), PaddingBottom = UDim.new(0, b or t or l),
		Parent = parent,
	})
end

function UI.shadow(frame)
	pcall(function()
		local shadow = create("UIShadow")
		shadow.ZIndex = -1
		shadow.BlurRadius = UDim.new(0, 12)
		shadow.Color = Const.C.shadow
		shadow.Enabled = true
		shadow.Offset = UDim2.fromOffset(0, 4)
		shadow.Spread = UDim2.fromScale(0, 0)
		shadow.Transparency = 0.5
		shadow.Parent = frame
	end)
end

function UI.icon(parent, name, size, color, props)
	if not color or color == Const.C.fg or color == Const.C.muted then
		color = Const.TINT[name] or color
	end
	local image = UI.new("ImageLabel", {
		Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1,
		Image = Const.ICON[name], ImageColor3 = color or Const.C.fg,
	})
	for k, v in pairs(props or {}) do
		image[k] = v
	end
	image.Parent = parent
	return image
end

function UI.centerIcon(parent, name, size, color)
	return UI.icon(parent, name, size, color, {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5)})
end

function UI.text(parent, str, style, color, props)
	local font = Const.FONT[style or "label"]
	local label = UI.new("TextLabel", {
		BackgroundTransparency = 1, Text = str, Font = font[1], TextSize = font[2],
		TextColor3 = color or Const.C.fg,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
	})
	for k, v in pairs(props or {}) do
		label[k] = v
	end
	if label.AutomaticSize ~= Enum.AutomaticSize.None then
		label.TextTruncate = Enum.TextTruncate.None
	end
	label.Parent = parent
	return label
end

function UI.autoText(parent, str, style, color)
	return UI.text(parent, str, style, color, {Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X})
end

function UI.paint(button, animate)
	local C = Const.C
	local disabled = button:GetAttribute("Disabled")
	local hover = button:GetAttribute("Hover") and not disabled
	local selected = button:GetAttribute("Selected")
	local key = (selected and "Pick") or (hover and "Over") or "Base"
	local goal = {BackgroundColor3 = disabled and C.disabled or button:GetAttribute(key)}
	if button:GetAttribute("Ghost") then
		goal.BackgroundTransparency = hover and 0 or 1
	end
	if animate then
		TweenService:Create(button, TweenInfo.new(0.12), goal):Play()
	else
		for property, value in pairs(goal) do
			button[property] = value
		end
	end
	local tint, accent = button:GetAttribute("Tint"), button:GetAttribute("Accent")
	for _, d in ipairs(button:GetDescendants()) do
		if d:IsA("ImageLabel") then
			if tint then
				d.ImageColor3 = hover and C.fg or C.muted
			elseif accent then
				d.ImageColor3 = selected and C.blue or C.fg
			end
			d.ImageTransparency = disabled and 0.5 or 0
		elseif d:IsA("TextLabel") then
			d.TextTransparency = disabled and 0.5 or 0
		end
	end
end

function UI.set(button, name, value)
	button:SetAttribute(name, value and true or false)
	UI.paint(button, true)
end

function UI.interactive(button, style, bag)
	local C = Const.C
	button:SetAttribute("Base", style.base or C.button)
	button:SetAttribute("Over", style.over or C.hover)
	button:SetAttribute("Pick", style.pick or C.select)
	button:SetAttribute("Ghost", style.ghost == true)
	button:SetAttribute("Tint", style.tint == true)
	button:SetAttribute("Accent", style.accent == true)
	Utils.on(button.MouseEnter, function()
		UI.set(button, "Hover", true)
	end, bag)
	Utils.on(button.MouseLeave, function()
		UI.set(button, "Hover", false)
	end, bag)
	Utils.on(button.InputEnded, function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			task.defer(UI.set, button, "Hover", false)
		end
	end, bag)
	UI.paint(button)
end

function UI.click(button, fn, bag)
	Utils.on(button.MouseButton1Click, function()
		if not button:GetAttribute("Disabled") then
			fn()
		end
	end, bag)
end

function UI.blank(parent, size, props)
	local button = UI.new("TextButton", {Size = size, AutoButtonColor = false, Text = ""})
	for k, v in pairs(props or {}) do
		button[k] = v
	end
	button.Parent = parent
	return button
end

function UI.button(parent, iconName, text, width, style, fn, bag)
	local size = type(width) == "number" and UDim2.fromOffset(width, Const.CTRL) or width
	local button = UI.blank(parent, size)
	UI.list(button, true, 4, {HorizontalAlignment = Enum.HorizontalAlignment.Center})
	local image = UI.icon(button, iconName, text and 12 or 14)
	local label
	if text then
		label = UI.autoText(button, text, "control")
	end
	UI.interactive(button, style or {}, bag)
	if fn then
		UI.click(button, fn, bag)
	end
	return button, label, image
end

function UI.spin(image, on)
	State.spinners[image] = on or nil
	image.Rotation = 0
end

function UI.sweep()
	for _, set in ipairs({State.spinners, State.pulses}) do
		for object in pairs(set) do
			if State.closed or not object:IsDescendantOf(GUI.screen) then
				set[object] = nil
			end
		end
	end
end

function UI.spinOnce(image)
	UI.spin(image, true)
	task.delay(0.8, function()
		if image.Parent then
			UI.spin(image, false)
		end
	end)
end

function UI.slide(object, offset, rest)
	local goal = rest or object.Position
	object.Position = goal + offset
	TweenService:Create(object, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = goal}):Play()
end

function UI.skeleton(grid, card)
	local cell = UI.frame(grid, UDim2.new(), Const.C.bar)
	local function block(position, size)
		local part = UI.frame(cell, size, Const.C.button, {Position = position})
		State.pulses[part] = true
	end
	if card then
		block(UDim2.new(), UDim2.new(1, 0, 0, 80))
		block(UDim2.fromOffset(6, 88), UDim2.new(1, -12, 0, 10))
		block(UDim2.fromOffset(6, 104), UDim2.new(0.6, 0, 0, 10))
		block(UDim2.fromOffset(6, 128), UDim2.new(0.8, 0, 0, 10))
	else
		block(UDim2.new(), UDim2.new(1, 0, 1, -30))
		block(UDim2.new(0, 6, 1, -22), UDim2.new(0.7, 0, 0, 8))
		block(UDim2.new(0, 6, 1, -10), UDim2.new(0.4, 0, 0, 6))
	end
	return cell
end

function UI.empty(parent, iconName, text, size, color)
	local row = UI.frame(parent, size or UDim2.new(1, 0, 0, Const.CTRL), color)
	UI.list(row, true, 4, {HorizontalAlignment = Enum.HorizontalAlignment.Center})
	local image = UI.icon(row, iconName, 14, Const.C.muted)
	local label = UI.autoText(row, text, "label", Const.C.muted)
	if iconName == "loader-circle" then
		UI.spin(image, true)
	end
	return row, image, label
end

function UI.chip(parent, iconName, text, color)
	local chip = UI.frame(parent, UDim2.fromOffset(0, 16), Const.C.button, {AutomaticSize = Enum.AutomaticSize.X})
	UI.new("UICorner", {CornerRadius = UDim.new(1, 0), Parent = chip})
	UI.list(chip, true, 2)
	UI.pad(chip, iconName and 6 or 8, 0, 8, 0)
	if iconName then
		UI.icon(chip, iconName, 12, color or Const.C.fg)
	end
	if text then
		UI.autoText(chip, text, "label", color)
	end
	return chip
end

function UI.badgeList(item)
	local C = Const.C
	local list = {}
	local function add(condition, iconName, text, color)
		if condition then
			table.insert(list, {iconName, text, color or C.fg})
		end
	end
	add(item.is_patched, "triangle-alert", "Patched", C.err)
	add(item.key, "key", "Key System", C.warn)
	add(item.script_type == "paid", "crown", "Paid", C.warn)
	add(item.verified, "shield-check", "Verified", C.ok)
	add(not item.key, "check", "Keyless", C.ok)
	add(item.is_universal, "globe", "Universal")
	add(item.is_hub, "network", "Script hub")
	return list
end

function UI.scroller(parent, size, horizontal, props)
	local frame = UI.new("ScrollingFrame", {
		Size = size, BackgroundTransparency = 1, CanvasSize = UDim2.new(),
		ScrollBarThickness = horizontal and 0 or 6, ScrollBarImageColor3 = Const.C.hover,
		AutomaticCanvasSize = horizontal and Enum.AutomaticSize.X or Enum.AutomaticSize.Y,
		ScrollingDirection = horizontal and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y,
	})
	for k, v in pairs(props or {}) do
		frame[k] = v
	end
	frame.Parent = parent
	return frame
end

function UI.dragScroll(frame)
	Utils.on(frame.InputBegan, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			State.drag = {kind = "strip", frame = frame, start = input.Position, x = frame.CanvasPosition.X}
		end
	end)
end

function UI.isPress(input)
	local kind = input.UserInputType
	return kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch
end

function UI.holdRepeat(button, step, bag)
	Utils.on(button.InputBegan, function(input)
		if not UI.isPress(input) or button:GetAttribute("Disabled") then
			return
		end
		State.hold = State.hold + 1
		local hold = State.hold
		step()
		task.spawn(function()
			task.wait(0.35)
			while State.hold == hold and not State.closed and not button:GetAttribute("Disabled") do
				step()
				task.wait(0.05)
			end
		end)
	end, bag)
end

local Lex = {
	keywords = {},
	libs = {},
}

do
	for w in ("and break continue do else elseif end false for function if in local nil not or repeat return then true until while export type self"):gmatch("%a+") do
		Lex.keywords[w] = true
	end
	for w in ("game workspace script shared math string table task os coroutine debug bit32 utf8 buffer Instance Vector2 Vector3 CFrame Color3 UDim UDim2 Enum Ray TweenInfo Rect Region3 NumberRange NumberSequence ColorSequence BrickColor Random DateTime print warn error assert pcall xpcall type typeof tostring tonumber pairs ipairs next select unpack require loadstring load getfenv setfenv getgenv setmetatable getmetatable rawget rawset rawequal wait spawn delay tick time request setclipboard writefile readfile isfile makefolder getcustomasset gethui"):gmatch("[%w_]+") do
		Lex.libs[w] = true
	end
end

function Lex.pusher()
	local ends, colors = {}, {}
	local function push(stop, color)
		local n = #ends
		if n > 0 and colors[n] == color then
			ends[n] = stop
		else
			ends[n + 1] = stop
			colors[n + 1] = color
		end
	end
	return {e = ends, c = colors}, push
end

function Lex.quoteEnd(line, from, quote)
	local i = from
	while true do
		local at = line:find("[\\" .. quote .. "]", i)
		if not at then
			return nil
		end
		if line:sub(at, at) == quote then
			return at
		end
		i = at + 2
	end
end

function Lex.lua(line, state, pause)
	local seg, push = Lex.pusher()
	local S = Const.SYN
	local i, n, count = 1, #line, 0
	if state then
		local color = state.comment and S.cmt or S.str
		if state.quote then
			local stop = Lex.quoteEnd(line, 1, state.quote)
			if not stop then
				push(n, color)
				return seg, (line:sub(-1) == "\\" and state or nil)
			end
			push(stop, color)
			i = stop + 1
		else
			local a, b = line:find(state.close, 1, true)
			if not a then
				push(n, color)
				return seg, state
			end
			push(b, color)
			i = b + 1
		end
		state = nil
	end
	while i <= n do
		count = count + 1
		if count % 500 == 0 then
			pause()
		end
		local c = line:sub(i, i)
		local a, b = line:find("^%s+", i)
		if a then
			push(b, false)
			i = b + 1
		elseif line:sub(i, i + 1) == "--" then
			local _, open, eq = line:find("^%-%-%[(=*)%[", i)
			if open then
				local close = "]" .. eq .. "]"
				local _, stop = line:find(close, open + 1, true)
				if stop then
					push(stop, S.cmt)
					i = stop + 1
				else
					push(n, S.cmt)
					return seg, {comment = true, close = close}
				end
			else
				push(n, S.cmt)
				break
			end
		elseif line:find("^%[=*%[", i) then
			local _, open, eq = line:find("^%[(=*)%[", i)
			local close = "]" .. eq .. "]"
			local _, stop = line:find(close, open + 1, true)
			if stop then
				push(stop, S.str)
				i = stop + 1
			else
				push(n, S.str)
				return seg, {close = close}
			end
		elseif c == '"' or c == "'" or c == "`" then
			local stop = Lex.quoteEnd(line, i + 1, c)
			if stop then
				push(stop, S.str)
				i = stop + 1
			else
				push(n, S.str)
				if line:sub(-1) == "\\" then
					return seg, {quote = c}
				end
				break
			end
		elseif line:find("^%.?%d", i) then
			local _, stop = line:find("^0[xXbB][%x_]+", i)
			if not stop then
				_, stop = line:find("^%.?%d[%d_]*%.?[%d_]*", i)
				local _, exp = line:find("^[eE][%+%-]?%d+", stop + 1)
				stop = exp or stop
			end
			push(stop, S.num)
			i = stop + 1
		elseif line:find("^[%a_]", i) then
			local _, stop = line:find("^[%w_]+", i)
			local word = line:sub(i, stop)
			local color = false
			if Lex.keywords[word] then
				color = S.kw
			elseif Lex.libs[word] then
				color = S.lib
			elseif line:find("^%s*[%(\"'{]", stop + 1) then
				color = S.call
			end
			push(stop, color)
			i = stop + 1
		else
			local _, stop = line:find("^[\128-\255]+", i)
			if stop then
				push(stop, false)
				i = stop + 1
			else
				push(i, S.punct)
				i = i + 1
			end
		end
	end
	return seg, state
end

function Lex.json(line, _, pause)
	local seg, push = Lex.pusher()
	local S = Const.SYN
	local i, n, count = 1, #line, 0
	while i <= n do
		count = count + 1
		if count % 500 == 0 then
			pause()
		end
		local c = line:sub(i, i)
		local _, stop = line:find("^%s+", i)
		if stop then
			push(stop, false)
		elseif c == '"' then
			stop = Lex.quoteEnd(line, i + 1, c) or n
			push(stop, line:find("^%s*:", stop + 1) and S.key or S.str)
		else
			_, stop = line:find("^%-?%d[%d%.eE%+%-]*", i)
			if stop then
				push(stop, S.num)
			else
				_, stop = line:find("^%a+", i)
				if stop then
					push(stop, S.kw)
				else
					stop = i
					push(stop, S.punct)
				end
			end
		end
		i = stop + 1
	end
	return seg, nil
end

function Viewer.new(parent, width, height, lexer)
	local C = Const.C
	local self = setmetatable({
		lexer = lexer, lines = {""}, segs = {}, pool = {}, nums = {}, offX = 0, offY = 0,
		maxCols = 0, token = 0, version = 0, editing = false,
		viewW = width - Const.BAR, viewH = height - Const.BAR, gutter = 24,
	}, Viewer)
	local ok, bounds = pcall(function()
		return TextService:GetTextSize(string.rep("M", 100), Const.FONT.code[2], Const.FONT.code[1], Vector2.new(100000, 100))
	end)
	self.charW = ok and bounds.X / 100 or 6
	self.holder = UI.frame(parent, UDim2.fromOffset(width, height), C.input, {Active = true})
	self.numClip = UI.frame(self.holder, UDim2.fromOffset(self.gutter, self.viewH), nil, {ClipsDescendants = true})
	self.clip = UI.frame(self.holder, UDim2.fromOffset(self.viewW - self.gutter, self.viewH), nil, {
		Position = UDim2.fromOffset(self.gutter, 0), ClipsDescendants = true, Active = true,
	})
	self.box = UI.new("TextBox", {
		Size = UDim2.fromOffset(self.viewW, self.viewH), AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1, Text = "", Font = Const.FONT.code[1], TextSize = Const.FONT.code[2],
		LineHeight = Const.LINE / Const.FONT.code[2], TextColor3 = C.fg, TextWrapped = false, MultiLine = true,
		ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top, RichText = false, Visible = false,
		PlaceholderText = "Tulis atau paste script di sini", PlaceholderColor3 = C.muted,
		Parent = self.clip,
	})
	self.vbar = self:makeBar(true)
	self.hbar = self:makeBar(false)
	self.corner = UI.frame(self.holder, UDim2.fromOffset(Const.BAR, Const.BAR), C.track)
	Utils.on(self.holder.InputChanged, function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			local delta = -input.Position.Z * Const.LINE * 3
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
				self:scroll(delta, 0)
			else
				self:scroll(0, delta)
			end
		end
	end)
	Utils.on(self.clip.InputBegan, function(input)
		if input.UserInputType == Enum.UserInputType.Touch and not self.editing then
			State.drag = {kind = "pan", viewer = self, start = input.Position, x = self.offX, y = self.offY}
		end
	end)
	Utils.on(self.box:GetPropertyChangedSignal("TextBounds"), function()
		if self.editing then
			self:scroll(0, 0)
		end
	end)
	Utils.on(self.box:GetPropertyChangedSignal("CursorPosition"), function()
		if self.editing then
			task.defer(self.follow, self)
		end
	end)
	self:resize(width, height)
	return self
end

function Viewer:makeBar(vertical)
	local C = Const.C
	local bar = UI.frame(self.holder, UDim2.new(), C.track)
	local function arrow(iconName, dir)
		local b = UI.blank(bar, UDim2.fromOffset(Const.BAR, Const.BAR))
		UI.centerIcon(b, iconName, 12, C.fg)
		UI.interactive(b, {base = C.track})
		UI.holdRepeat(b, function()
			local amount = dir * Const.LINE * 2
			self:scroll(vertical and 0 or amount, vertical and amount or 0)
		end)
		return b
	end
	arrow(vertical and "arrow-up" or "arrow-left", -1)
	local last = arrow(vertical and "arrow-down" or "arrow-right", 1)
	local track = UI.blank(bar, UDim2.new(), {
		Position = vertical and UDim2.fromOffset(0, Const.BAR) or UDim2.fromOffset(Const.BAR, 0), BackgroundColor3 = C.track,
	})
	local handle = UI.blank(track, UDim2.fromOffset(Const.BAR, Const.BAR))
	UI.interactive(handle, {base = C.button, over = C.hover})
	local info = {bar = bar, last = last, handle = handle, track = track, length = 0, vertical = vertical, travel = 0}
	Utils.on(handle.InputBegan, function(input)
		if UI.isPress(input) then
			State.drag = {kind = "bar", viewer = self, bar = info, start = input.Position, x = self.offX, y = self.offY}
		end
	end)
	Utils.on(track.InputBegan, function(input)
		if not UI.isPress(input) then
			return
		end
		local at = vertical and input.Position.Y - handle.AbsolutePosition.Y or input.Position.X - handle.AbsolutePosition.X
		local size = vertical and handle.AbsoluteSize.Y or handle.AbsoluteSize.X
		if at < 0 then
			self:scroll(vertical and 0 or -self.viewW, vertical and -self.viewH or 0)
		elseif at > size then
			self:scroll(vertical and 0 or self.viewW, vertical and self.viewH or 0)
		end
	end)
	return info
end

function Viewer:resize(width, height)
	self.viewW, self.viewH = width - Const.BAR, height - Const.BAR
	self.holder.Size = UDim2.fromOffset(width, height)
	self.numClip.Size = UDim2.fromOffset(self.gutter, self.viewH)
	self.clip.Position = UDim2.fromOffset(self.editing and 0 or self.gutter, 0)
	self.clip.Size = UDim2.fromOffset(self:areaWidth(), self.viewH)
	self.box.Size = UDim2.fromOffset(self.viewW, self.viewH)
	for _, info in ipairs({self.vbar, self.hbar}) do
		local v = info.vertical
		local length = v and self.viewH or self.viewW
		info.length = length - Const.BAR * 2
		info.bar.Size = v and UDim2.fromOffset(Const.BAR, length) or UDim2.fromOffset(length, Const.BAR)
		info.bar.Position = v and UDim2.fromOffset(self.viewW, 0) or UDim2.fromOffset(0, self.viewH)
		info.last.Position = v and UDim2.fromOffset(0, length - Const.BAR) or UDim2.fromOffset(length - Const.BAR, 0)
		info.track.Size = v and UDim2.fromOffset(Const.BAR, info.length) or UDim2.fromOffset(info.length, Const.BAR)
	end
	self.corner.Position = UDim2.fromOffset(self.viewW, self.viewH)
	self:moveTo(self.offX, self.offY)
end

function Viewer:content()
	if self.editing then
		local b = self.box.TextBounds
		return b.X + 16, b.Y + Const.LINE
	end
	return self.maxCols * self.charW + 16, #self.lines * Const.LINE + 4
end

function Viewer:areaWidth()
	return self.viewW - (self.editing and 0 or self.gutter)
end

function Viewer:limits()
	local w, h = self:content()
	return math.max(0, w - self:areaWidth()), math.max(0, h - self.viewH), w, h
end

function Viewer:scroll(dx, dy)
	self:moveTo(self.offX + dx, self.offY + dy)
end

function Viewer:moveTo(x, y)
	local maxX, maxY, w, h = self:limits()
	self.offX = math.floor(math.clamp(x, 0, maxX))
	self.offY = math.floor(math.clamp(y, 0, maxY))
	local function place(info, view, content, off, maxOff)
		local size = math.floor(math.clamp(info.length * view / math.max(content, 1), Const.BAR, info.length))
		info.travel = info.length - size
		info.handle.BackgroundTransparency = maxOff > 0 and 0 or 0.6
		local at = maxOff > 0 and info.travel * off / maxOff or 0
		if info.vertical then
			info.handle.Size = UDim2.fromOffset(Const.BAR, size)
			info.handle.Position = UDim2.fromOffset(0, at)
		else
			info.handle.Size = UDim2.fromOffset(size, Const.BAR)
			info.handle.Position = UDim2.fromOffset(at, 0)
		end
	end
	place(self.vbar, self.viewH, h, self.offY, maxY)
	place(self.hbar, self:areaWidth(), w, self.offX, maxX)
	self:render()
end

function Viewer:rich(index, a, b)
	local line = self.lines[index]
	local seg = self.segs[index]
	if not seg then
		return Utils.esc(line:sub(a, b))
	end
	local lo, hi = 1, #seg.e
	while lo < hi do
		local mid = math.floor((lo + hi) / 2)
		if seg.e[mid] < a then
			lo = mid + 1
		else
			hi = mid
		end
	end
	local out, at, k = {}, a, lo
	while at <= b and seg.e[k] do
		local stop = math.min(seg.e[k], b)
		local piece = Utils.esc(line:sub(at, stop))
		if seg.c[k] then
			piece = '<font color="' .. seg.c[k] .. '">' .. piece .. "</font>"
		end
		table.insert(out, piece)
		at = stop + 1
		k = k + 1
	end
	return table.concat(out)
end

function Viewer:lineLabel(pool, slot, parent, align)
	local label = pool[slot]
	if not label then
		label = UI.text(parent, "", "code", Const.C.fg, {
			RichText = true, TextTruncate = Enum.TextTruncate.None,
			TextXAlignment = align, TextWrapped = false,
		})
		pool[slot] = label
	end
	return label
end

function Viewer:render()
	if self.editing then
		self.box.Position = UDim2.fromOffset(4 - self.offX, -self.offY)
		return
	end
	local lh = Const.LINE
	local first = math.max(1, math.floor(self.offY / lh) - 2)
	local last = math.min(#self.lines, math.ceil((self.offY + self.viewH) / lh) + 3)
	local slot = 0
	for i = first, last do
		slot = slot + 1
		local line = self.lines[i]
		local y = (i - 1) * lh - self.offY
		local startCol, a, b = 1, 1, #line
		if #line > 1000 then
			startCol = math.floor(self.offX / self.charW / 200) * 200 + 1
			local count = math.ceil(self.viewW / self.charW) + 400
			local okA, byteA = pcall(utf8.offset, line, startCol)
			local okB, byteB = pcall(utf8.offset, line, startCol + count)
			a = (okA and byteA) or math.min(startCol, #line + 1)
			b = (okB and byteB and byteB - 1) or math.min(#line, a + count - 1)
		end
		local label = self:lineLabel(self.pool, slot, self.clip, Enum.TextXAlignment.Left)
		local key = i .. ":" .. a .. ":" .. b .. ":" .. self.version
		if label:GetAttribute("Key") ~= key then
			label:SetAttribute("Key", key)
			label.Text = self:rich(i, a, b)
			label.Size = UDim2.fromOffset(math.ceil((b - a + 1) * self.charW) + 40, lh)
		end
		label.Position = UDim2.fromOffset(4 + (startCol - 1) * self.charW - self.offX, y)
		label.Visible = true
		local num = self:lineLabel(self.nums, slot, self.numClip, Enum.TextXAlignment.Right)
		num.Text = tostring(i)
		num.TextColor3 = Const.C.muted
		num.Size = UDim2.fromOffset(self.gutter - 4, lh)
		num.Position = UDim2.fromOffset(0, y)
		num.Visible = true
	end
	for i = slot + 1, #self.pool do
		self.pool[i].Visible = false
		self.nums[i].Visible = false
	end
end

function Viewer:setText(text)
	self.token = self.token + 1
	self.version = self.version + 1
	local token = self.token
	local normalized = text:gsub("\r\n", "\n"):gsub("\r", "\n"):gsub("\t", "    ")
	self.lines = string.split(normalized, "\n")
	self.segs = {}
	self.maxCols = 0
	for _, line in ipairs(self.lines) do
		self.maxCols = math.max(self.maxCols, utf8.len(line) or #line)
	end
	self.gutter = math.ceil(#tostring(#self.lines) * self.charW) + 10
	self.numClip.Size = UDim2.fromOffset(self.gutter, self.viewH)
	if not self.editing then
		self.clip.Position = UDim2.fromOffset(self.gutter, 0)
		self.clip.Size = UDim2.fromOffset(self.viewW - self.gutter, self.viewH)
	end
	self:moveTo(0, 0)
	task.spawn(function()
		local clock = os.clock()
		local function pause()
			if os.clock() - clock > 0.006 then
				task.wait()
				clock = os.clock()
				if token ~= self.token or State.closed then
					coroutine.yield()
				end
			end
		end
		local state
		for i, line in ipairs(self.lines) do
			if token ~= self.token or State.closed then
				return
			end
			self.segs[i], state = self.lexer(line, state, pause)
			if i % 100 == 0 then
				self.version = self.version + 1
				self:render()
				pause()
			end
		end
		self.version = self.version + 1
		self:render()
	end)
end

function Viewer:setEditing(on, text)
	self.editing = on
	self.token = self.token + 1
	self.box.Visible = on
	self.numClip.Visible = not on
	for i = 1, #self.pool do
		self.pool[i].Visible = false
		self.nums[i].Visible = false
	end
	if on then
		self.clip.Position = UDim2.fromOffset(0, 0)
		self.clip.Size = UDim2.fromOffset(self.viewW, self.viewH)
		self.box.Text = text
		self:moveTo(self.offX, self.offY)
	else
		self.box:ReleaseFocus()
		self:setText(text)
	end
end

function Viewer:follow()
	local pos = self.box.CursorPosition
	if not self.editing or pos < 1 then
		return
	end
	local before = self.box.Text:sub(1, pos - 1)
	local _, breaks = before:gsub("\n", "")
	local last = (before:match("[^\n]*$") or ""):gsub("\t", "    ")
	local x = (utf8.len(last) or #last) * self.charW
	local y = breaks * Const.LINE
	local nx, ny = self.offX, self.offY
	if y < ny then
		ny = y
	elseif y + Const.LINE > ny + self.viewH then
		ny = y + Const.LINE - self.viewH
	end
	if x < nx then
		nx = x - 20
	elseif x + 12 > nx + self.viewW then
		nx = x + 32 - self.viewW
	end
	self:moveTo(nx, ny)
end

function App.status(text, kind)
	if State.closed or not GUI.status then
		return
	end
	GUI.status.Text = text
	GUI.status.TextColor3 = Const.C[kind or "muted"]
end

function App.runStatus(text, kind)
	App.status(text == "" and "Ready" or text, kind)
end

function App.showJson(visible)
	GUI.jsonRow.Visible = visible
	GUI.json.holder.Visible = visible
	GUI.jsonEmpty.Visible = not visible
end

function App.setOutput(value)
	State.json = Utils.pretty(value)
	App.showJson(true)
	GUI.json:setText(State.json)
end

function App.fail(message)
	App.status("Error", "err")
	App.setOutput({success = false, author = Const.AUTHOR, creator = Const.CREATOR, error = tostring(message)})
end

function App.selectTab(name)
	App.closePopup()
	State.tab = name
	for n, page in pairs(GUI.pages) do
		page.Visible = n == name
	end
	for n, button in pairs(GUI.tabs) do
		UI.set(button, "Selected", n == name)
	end
end

function App.flash(label, text)
	local back = label:GetAttribute("Text") or label.Text
	label:SetAttribute("Text", back)
	label.Text = text
	task.delay(1.2, function()
		if label.Parent then
			label.Text = back
		end
	end)
end

function App.source()
	local item = State.current
	if not item then
		return ""
	end
	if State.editing then
		return GUI.code.box.Text
	end
	return State.edits[item] or item.script
end

function App.saveEdit()
	local item = State.current
	if item and State.editing then
		State.edits[item] = GUI.code.box.Text
	end
end

function App.codeNotice(iconName, text)
	if GUI.codeNotice then
		GUI.codeNotice:Destroy()
		GUI.codeNotice = nil
		UI.sweep()
	end
	if iconName then
		GUI.codeNotice = UI.empty(GUI.code.holder, iconName, text, UDim2.new(1, -Const.BAR, 1, -Const.BAR), Const.C.input)
		GUI.codeNotice.ZIndex = 5
	end
end

function App.syncActions()
	local item = State.current
	if not item then
		return
	end
	local function has(v)
		v = Utils.val(v)
		return v ~= nil and v ~= ""
	end
	local source = State.editing or (not State.loading and App.source() ~= "")
	UI.set(GUI.runButton, "Disabled", not source)
	UI.set(GUI.copyButton, "Disabled", not source)
	UI.set(GUI.linkButton, "Disabled", not has(item.slug))
	UI.set(GUI.keyButton, "Disabled", not has(item.key_link))
	UI.set(GUI.discordButton, "Disabled", not has(item.discord))
	UI.set(GUI.editButton, "Disabled", State.loading)
	UI.set(GUI.favoriteButton, "Disabled", State.loading)
	local saved = App.isFavorite(item)
	GUI.favoriteIcon.Image = Const.ICON[saved and "Bookmark-Fill" or "bookmark"]
	GUI.favoriteIcon.ImageColor3 = saved and Const.C.orange or Const.C.fg
end

function App.modeIndicator()
	local iconName = State.editing and "eye" or "pen-line"
	GUI.editIcon.Image = Const.ICON[iconName]
	GUI.editIcon.ImageColor3 = Const.TINT[iconName]
	UI.set(GUI.editButton, "Selected", State.editing)
end

function App.setEditing(on)
	if not State.current or State.loading or on == State.editing then
		return
	end
	local text = App.source()
	if on and #text > Const.TEXTBOX_LIMIT then
		App.runStatus("Script exceeds the TextBox limit, view only", "warn")
		return
	end
	if not on then
		App.saveEdit()
		text = State.edits[State.current] or State.current.script
	end
	State.editing = on
	App.codeNotice(nil)
	GUI.code:setEditing(on, text)
	App.modeIndicator()
	App.syncActions()
end

function App.fillScript(item)
	local C = Const.C
	Utils.disconnect(State.crumbConns)
	for _, child in ipairs(GUI.path:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	local gameName = item.game
	App.crumbs(GUI.path, {
		{"Home", App.goHome},
		{gameName, function()
			GUI.search.Text = gameName
			State.pendingFrom = true
			App.search()
		end},
		{item.title ~= "" and item.title or "(untitled)"},
	}, State.crumbConns)
	GUI.path.CanvasPosition = Vector2.new(0, 0)
	GUI.metaGame.Text = item.game
	GUI.metaViews.Text = Utils.short(item.views)
	GUI.metaLikes.Text = Utils.short(item.likes)
	GUI.metaDislikes.Text = Utils.short(item.dislikes)
	local owner = Utils.val(item.owner)
	GUI.ownerText.Text = owner and (tostring(owner.username) .. (owner.verified and " (verified)" or "")) or "unknown"
	for _, child in ipairs(GUI.flags:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	for _, badge in ipairs(UI.badgeList(item)) do
		UI.chip(GUI.flags, badge[1], badge[2], badge[3])
	end
	if type(item.tags) == "table" and #item.tags > 0 then
		local holder = UI.frame(GUI.flags, UDim2.fromOffset(12, 16))
		UI.centerIcon(holder, "tags", 12, C.muted)
		for _, tag in ipairs(item.tags) do
			local name = type(tag) == "table" and tag.name or tag
			UI.chip(GUI.flags, nil, tostring(name), C.muted)
		end
	end
	GUI.meta.CanvasPosition = Vector2.new(0, 0)
	GUI.flags.CanvasPosition = Vector2.new(0, 0)
	App.syncActions()
end

function App.open(item)
	App.saveEdit()
	State.editing = false
	GUI.code:setEditing(false, "")
	State.current = item
	State.loading = false
	App.codeNotice(nil)
	App.modeIndicator()
	for card, data in pairs(State.cards) do
		UI.set(card, "Selected", data == item)
	end
	GUI.scriptEmpty.Visible = false
	GUI.scriptPane.Visible = true
	App.fillScript(item)
	App.selectTab("Script")

	local function showCode()
		local text = State.edits[item] or item.script
		GUI.code:setText(text)
		if text == "" then
			App.codeNotice("info", "Script unavailable")
			App.runStatus("Script is empty", "muted")
		else
			App.codeNotice(nil)
			App.runStatus("", "muted")
		end
		App.syncActions()
	end

	if State.hydrated[item] or item.slug == "" then
		showCode()
		return
	end
	State.loading = true
	App.runStatus("Loading details...", "muted")
	GUI.code:setText("")
	App.codeNotice("loader-circle", "Loading details...")
	App.syncActions()
	task.spawn(function()
		local ok, detail = pcall(Engine.detail, item.slug)
		if State.closed then
			return
		end
		if ok and detail then
			App.merge(item, detail)
		end
		if State.current == item then
			State.loading = false
			App.fillScript(item)
			showCode()
			if not (ok and detail) then
				App.runStatus("Failed to load details", "err")
				if item.script == "" then
					App.codeNotice("frown", "Failed to load details")
				end
			end
		end
	end)
end

function App.merge(item, detail)
	if State.hydrated[item] then
		return
	end
	local raw = State.raw[item]
	local full = Engine.item(raw, detail)
	for k, v in pairs(full) do
		item[k] = v
	end
	State.raw[item] = raw
	State.hydrated[item] = true
	local label = State.likeLabels[item]
	if label and label.Parent then
		label.Text = Utils.short(item.likes)
	end
end

function App.hydrate(list, gen)
	local queue = {}
	for _, item in ipairs(list) do
		if not State.hydrated[item] and item.slug ~= "" then
			table.insert(queue, item)
		end
	end
	local total, done = #queue, 0
	for _ = 1, math.min(4, total) do
		task.spawn(function()
			while not State.closed and gen == State.gen and #queue > 0 do
				local item = table.remove(queue, 1)
				local ok, detail = pcall(Engine.detail, item.slug)
				if ok and detail then
					App.merge(item, detail)
				end
				done = done + 1
				if not State.closed and gen == State.gen then
					if done == total then
						App.publish()
						App.status(#list .. " results", "ok")
					else
						App.status(("Detail %d/%d"):format(done, total), "muted")
					end
				end
			end
		end)
	end
end

function App.thumbBox(parent, size, url, sub)
	local box = UI.frame(parent, size, Const.C.input, {ClipsDescendants = true})
	local mark = UI.centerIcon(box, "map", 14, Const.C.hover)
	local image = UI.new("ImageLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop,
		Visible = false, Parent = box,
	})
	local function settle()
		mark.Image = Const.ICON.map
		UI.spin(mark, false)
	end
	if url and Utils.filterValue("preview") == "1" and Engine.canCache() then
		mark.Image = Const.ICON["loader-circle"]
		UI.spin(mark, true)
		Utils.on(image:GetPropertyChangedSignal("Visible"), settle, State.cardConns)
		Utils.on(image:GetAttributeChangedSignal("Failed"), settle, State.cardConns)
	end
	Engine.thumb(url, sub, image)
	return box
end

function App.card(grid, item)
	local C = Const.C
	local card = UI.blank(grid, UDim2.new(), {ClipsDescendants = true})
	State.cards[card] = item
	local preview = Utils.val(item.image)
	local sub = "image"
	if not preview then
		preview, sub = Utils.val(item.game_image), "game_image"
	end
	local thumb = App.thumbBox(card, UDim2.new(1, 0, 0, 80), preview, sub)

	local badges = UI.frame(thumb, UDim2.new(1, -8, 1, -8), nil, {Position = UDim2.fromOffset(4, 4), ZIndex = 2})
	UI.list(badges, true, 2, {Wraps = true, VerticalAlignment = Enum.VerticalAlignment.Top})
	local list = UI.badgeList(item)
	for i = 1, math.min(#list, 3) do
		local chip = UI.chip(badges, list[i][1], list[i][2], list[i][3])
		chip.BackgroundColor3, chip.BackgroundTransparency = C.input, 0.15
	end
	if #list > 3 then
		local more = UI.chip(badges, "ellipsis", nil, C.fg)
		more.BackgroundColor3, more.BackgroundTransparency = C.input, 0.15
	end

	local body = UI.frame(card, UDim2.new(1, 0, 0, Const.CARD_H - 80), nil, {Position = UDim2.fromOffset(0, 80)})
	UI.list(body, false, 2)
	UI.pad(body, 6)
	UI.text(body, item.title ~= "" and item.title or "(untitled)", "control", C.fg, {
		Size = UDim2.new(1, 0, 0, 26), TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top,
	})
	UI.text(body, item.game, "label", C.muted, {Size = UDim2.new(1, 0, 0, 14)})
	local stats = UI.frame(body, UDim2.new(1, 0, 0, 14), nil, {ClipsDescendants = true})
	UI.list(stats, true, 8)
	local function stat(iconName, value)
		local group = UI.frame(stats, UDim2.fromOffset(0, 14), nil, {AutomaticSize = Enum.AutomaticSize.X})
		UI.list(group, true, 2)
		UI.icon(group, iconName, 12, C.muted)
		return UI.autoText(group, value, "label", C.muted)
	end
	stat("eye", Utils.short(item.views))
	State.likeLabels[item] = stat("thumbs-up", Utils.short(item.likes))
	local raw = State.raw[item]
	local executions = raw and (raw.executions or raw.executionCount)
	if type(executions) == "number" then
		stat("activity", Utils.short(executions))
	end

	card:SetAttribute("Selected", State.current == item)
	UI.interactive(card, {base = C.bar}, State.cardConns)
	UI.click(card, function()
		App.open(item)
	end, State.cardConns)
end

function App.columns()
	local width = State.w - 16
	local columns = math.max(1, math.floor((width + 4) / (Const.CARD_MIN + 4)))
	return columns, math.floor((width - (columns - 1) * 4) / columns)
end

function App.layoutGrids()
	local columns, cell = App.columns()
	for _, grid in ipairs(State.grids) do
		grid.layout.FillDirectionMaxCells = columns
		grid.layout.CellSize = UDim2.fromOffset(cell, grid.height)
	end
end

function App.goHome()
	GUI.search.Text = ""
	App.selectTab("Results")
	App.home()
end

function App.crumbs(header, parts, bag)
	local C = Const.C
	for i, part in ipairs(parts) do
		local name, fn = part[1], part[2]
		if fn then
			local link = UI.blank(header, UDim2.fromOffset(0, 16), {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X})
			UI.list(link, true, 4)
			if i == 1 then
				UI.icon(link, "house", 12, C.blue)
			end
			UI.autoText(link, name, "title", C.blue)
			Utils.on(link.MouseButton1Click, fn, bag)
		else
			UI.autoText(header, name, "title", C.fg)
		end
		if i < #parts then
			UI.icon(header, "chevron-right", 10, C.muted)
		end
	end
end

function App.pager(section, count)
	local C = Const.C
	local current = State.shownPage
	local total = State.totalPages > 0 and State.totalPages or current + (count > 0 and 1 or 0)
	if total <= 1 then
		return
	end
	local row = UI.frame(section, UDim2.new(1, 0, 0, Const.CTRL))
	UI.list(row, true, 4, {HorizontalAlignment = Enum.HorizontalAlignment.Center})
	local function page(number, iconName, selected, disabled)
		local button = UI.blank(row, UDim2.fromOffset(20, 20))
		if iconName then
			UI.centerIcon(button, iconName, 12, C.fg)
		else
			UI.text(button, tostring(number), "control", C.fg, {Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center})
		end
		button:SetAttribute("Selected", selected)
		button:SetAttribute("Disabled", disabled)
		UI.interactive(button, {base = C.bar, pick = C.accent, ghost = iconName ~= nil}, State.cardConns)
		UI.click(button, function()
			if number ~= current then
				App.search(number)
			end
		end, State.cardConns)
	end
	local first = math.max(1, math.min(current - 2, total - 4))
	page(current - 1, "chevron-left", false, current <= 1)
	for number = first, math.min(total, first + 4) do
		page(number, nil, number == current, false)
	end
	page(current + 1, "chevron-right", false, current >= total)
end

function App.section(iconName, title, height, crumbs, viewAll)
	local section = UI.frame(GUI.results, UDim2.new(1, 0, 0, 0), nil, {AutomaticSize = Enum.AutomaticSize.Y})
	UI.list(section, false, 4)
	local header = UI.frame(section, UDim2.new(1, 0, 0, 16))
	UI.list(header, true, 4)
	if crumbs then
		App.crumbs(header, crumbs, State.cardConns)
	else
		UI.icon(header, iconName, 14)
		UI.text(header, title, "title", Const.C.fg, {Size = UDim2.new(1, viewAll and -84 or -18, 1, 0)})
		if viewAll then
			local link = UI.blank(header, UDim2.fromOffset(62, 16))
			UI.list(link, true, 2, {HorizontalAlignment = Enum.HorizontalAlignment.Right})
			UI.autoText(link, "View all", "label", Const.C.blue)
			UI.icon(link, "chevron-right", 10, Const.C.blue)
			UI.interactive(link, {base = Const.C.panel, ghost = true}, State.cardConns)
			UI.click(link, viewAll, State.cardConns)
		end
	end
	local grid = UI.frame(section, UDim2.new(1, 0, 0, 0), nil, {AutomaticSize = Enum.AutomaticSize.Y})
	local layout = UI.new("UIGridLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder, CellPadding = UDim2.fromOffset(4, 4), Parent = grid,
	})
	table.insert(State.grids, {layout = layout, height = height or Const.CARD_H})
	App.layoutGrids()
	return section, grid
end

function App.message(section, text, iconName)
	return (UI.empty(section, iconName or "info", text))
end

function App.skeletons(grid, card)
	local list = {}
	for i = 1, 4 do
		list[i] = UI.skeleton(grid, card)
	end
	return list
end

function App.dismiss(list)
	for _, cell in ipairs(list) do
		cell:Destroy()
	end
	table.clear(list)
	UI.sweep()
end

function App.clearResults()
	Utils.disconnect(State.cardConns)
	table.clear(State.cards)
	table.clear(State.queue)
	table.clear(State.grids)
	for _, child in ipairs(GUI.results:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	UI.sweep()
	GUI.results.CanvasPosition = Vector2.new(0, 0)
end

function App.moreButton(section, grid)
	local button, label, image
	local function busy(on)
		State.loadingMore = on
		label.Text = on and "Loading..." or "Load more"
		UI.spin(image, on)
		UI.set(button, "Disabled", on)
	end
	button, label, image = UI.button(section, "refresh-cw", "Load more", UDim2.new(1, 0, 0, Const.CTRL), nil, function()
		if State.loadingMore then
			return
		end
		busy(true)
		local gen = State.gen
		local began = os.clock()
		task.spawn(function()
			local ok, err = pcall(function()
				local nextPage = State.shownPage + 1
				local json, _, message
				if State.mode == "search" then
					json, _, message = Engine.search(State.query, nextPage)
				else
					json, _, message = Engine.latest(nextPage)
				end
				if gen ~= State.gen then
					return
				end
				if not json then
					error(message, 0)
				end
				local result = json.result or {}
				local list = Engine.list(result.scripts or {}, State.mode == "search", gen)
				if not list then
					return
				end
				State.shownPage = nextPage
				State.totalPages = result.totalPages or State.totalPages
				for _, item in ipairs(list) do
					table.insert(State.items, item)
					App.card(grid, item)
				end
				App.publish()
				if #list == 0 or (State.totalPages > 0 and nextPage >= State.totalPages) then
					button.Visible = false
				end
				App.status(#State.items .. " script", "ok")
			end)
			task.wait(math.max(0, 0.6 - (os.clock() - began)))
			if gen == State.gen and not State.closed then
				busy(false)
				if not ok then
					App.status(tostring(err), "err")
				end
			end
		end)
	end, State.cardConns)
	return button
end

function App.revealButton(section, total, render)
	local shown = math.min(total, Const.CHUNK)
	if shown >= total then
		return
	end
	local button, label, image
	local function busy(on)
		State.loadingMore = on
		label.Text = on and "Loading..." or "Load more"
		UI.spin(image, on)
		UI.set(button, "Disabled", on)
	end
	button, label, image = UI.button(section, "refresh-cw", "Load more", UDim2.new(1, 0, 0, Const.CTRL), nil, function()
		if State.loadingMore then
			return
		end
		busy(true)
		local gen = State.gen
		task.delay(0.4, function()
			if gen ~= State.gen or State.closed then
				return
			end
			local last = math.min(total, shown + Const.CHUNK)
			render(shown + 1, last)
			shown = last
			busy(false)
			button.Visible = shown < total
			App.status(shown .. " of " .. total, "ok")
		end)
	end, State.cardConns)
end

function App.publish(data)
	if State.mode == "search" then
		GUI.tabLabel.Text = "Browse (" .. #State.items .. ")"
	end
	App.setOutput({
		success = true,
		author = Const.AUTHOR,
		creator = Const.CREATOR,
		data = data or {view = State.mode, query = State.query, page = State.shownPage, total_pages = State.totalPages, total = #State.items, scripts = State.items},
	})
end

function App.games(section, grid, list, limit, first)
	local C = Const.C
	local games, order = {}, {}
	for _, item in ipairs(list) do
		if item.game ~= "Universal" and not item.is_universal then
			local entry = games[item.game]
			if not entry then
				entry = {name = item.game, count = 0, image = Utils.val(item.game_image)}
				games[item.game] = entry
				table.insert(order, entry)
			end
			entry.count = entry.count + 1
		end
	end
	table.sort(order, function(a, b)
		if a.count ~= b.count then
			return a.count > b.count
		end
		return a.name < b.name
	end)
	for i = first or 1, math.min(#order, limit or #order) do
		local entry = order[i]
		local row = UI.blank(grid, UDim2.new(), {ClipsDescendants = true})
		App.thumbBox(row, UDim2.fromScale(1, 1), entry.image, "game_image")
		local shade = UI.frame(row, UDim2.new(1, 0, 0, 32), C.shadow, {
			Position = UDim2.new(0, 0, 1, -32), BackgroundTransparency = 0.35, ZIndex = 2,
		})
		UI.text(shade, entry.name, "control", C.fg, {Position = UDim2.fromOffset(6, 3), Size = UDim2.new(1, -24, 0, 14)})
		UI.text(shade, entry.count .. " trending", "label", C.muted, {Position = UDim2.fromOffset(6, 17), Size = UDim2.new(1, -24, 0, 12)})
		UI.icon(shade, "chevron-right", 12, C.fg, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0)})
		local rank = UI.chip(row, nil, "#" .. i, C.fg)
		rank.Position, rank.ZIndex, rank.BackgroundColor3 = UDim2.fromOffset(4, 4), 2, C.input
		local function glow(on)
			TweenService:Create(shade, TweenInfo.new(0.15), {
				BackgroundColor3 = on and C.select or C.shadow, BackgroundTransparency = on and 0.1 or 0.35,
			}):Play()
		end
		Utils.on(row.MouseEnter, function()
			glow(true)
		end, State.cardConns)
		Utils.on(row.MouseLeave, function()
			glow(false)
		end, State.cardConns)
		UI.click(row, function()
			GUI.search.Text = entry.name
			State.page = 1
			GUI.steppers.page.Text = "1"
			State.pendingFrom = true
			App.search()
		end, State.cardConns)
	end
	if #order == 0 then
		App.message(section, "Game data unavailable", "info")
	end
	return order
end

function App.beginView(mode)
	State.gen = State.gen + 1
	State.mode, State.query, State.items = mode, "", {}
	State.shownPage, State.totalPages, State.loadingMore = State.page, 0, false
	App.clearResults()
	GUI.tabLabel.Text = "Browse"
	return State.gen
end

function App.fetch(kind, gen)
	local json, message, _
	if kind == "latest" then
		json, _, message = Engine.latest(State.page)
	else
		json, _, message = Engine.trending()
	end
	if gen ~= State.gen then
		return nil
	end
	local result = json and json.result or {}
	local list = Engine.list(result.scripts or {}, false, gen)
	return list, json ~= nil, result.totalPages or 0, message
end

function App.home()
	local gen = App.beginView("home")
	local function open(kind)
		return function()
			App.listPage(kind)
		end
	end
	local games, gamesGrid = App.section("map", "Trending Games", 72, nil, open("games"))
	local hot, hotGrid = App.section("trending-up", "Trending this week", nil, nil, open("trending"))
	local latest, latestGrid = App.section("feather", "Latest Posts", nil, nil, open("latest"))
	local hotWait = App.skeletons(hotGrid, true)
	local gamesWait = App.skeletons(gamesGrid, false)
	local latestWait = App.skeletons(latestGrid, true)
	local data = {view = "home"}
	App.status("Loading...", "muted")

	task.spawn(function()
		local ok = pcall(function()
			local list, loaded = App.fetch("trending", gen)
			if not list then
				return
			end
			App.dismiss(hotWait)
			App.dismiss(gamesWait)
			for i = 1, math.min(#list, 4) do
				App.card(hotGrid, list[i])
			end
			if not loaded then
				App.message(hot, "Failed to load trending", "frown")
			elseif #list == 0 then
				App.message(hot, "Trending unavailable", "info")
			end
			App.games(games, gamesGrid, list, 4)
			data.trending = list
			App.publish(data)
		end)
		if not ok and gen == State.gen and not State.closed then
			App.dismiss(hotWait)
			App.dismiss(gamesWait)
			App.message(hot, "Failed to load trending", "frown")
			App.status("Failed to load trending", "err")
		end
	end)

	task.spawn(function()
		local ok = pcall(function()
			local list, loaded, _, message = App.fetch("latest", gen)
			if not list then
				return
			end
			App.dismiss(latestWait)
			if not loaded then
				App.message(latest, "Failed to load latest posts", "frown")
				App.status(tostring(message), "err")
				return
			end
			State.items = list
			for i = 1, math.min(#list, 4) do
				App.card(latestGrid, list[i])
			end
			if #list == 0 then
				App.message(latest, "No posts yet", "annoyed")
			end
			data.latest = list
			App.publish(data)
			App.status("Ready", "muted")
		end)
		if not ok and gen == State.gen and not State.closed then
			App.dismiss(latestWait)
			App.status("Failed to load latest posts", "err")
		end
	end)
end

function App.listPage(kind)
	App.selectTab("Results")
	local gen = App.beginView(kind)
	local titles = {games = "Trending Games", trending = "Trending this week", latest = "Latest Posts"}
	local section, grid = App.section("map", titles[kind], kind == "games" and 72 or nil, {{"Home", App.goHome}, {titles[kind]}})
	local wait = App.skeletons(grid, kind ~= "games")
	App.status("Loading...", "muted")

	task.spawn(function()
		local ok = pcall(function()
			local list, loaded, totalPages = App.fetch(kind, gen)
			if not list then
				return
			end
			App.dismiss(wait)
			if not loaded then
				App.message(section, "Failed to load", "frown")
				App.status("Failed to load", "err")
				return
			end
			State.items = list
			State.totalPages = totalPages
			if kind == "games" then
				local order = App.games(section, grid, list, Const.CHUNK)
				App.revealButton(section, #order, function(first, last)
					App.games(section, grid, list, last, first)
				end)
				App.publish({view = kind, total = #order, games = order})
				App.status(#order .. " games", "ok")
				return
			end
			local function render(first, last)
				for i = first, last do
					App.card(grid, list[i])
				end
			end
			render(1, kind == "latest" and #list or math.min(#list, Const.CHUNK))
			if #list == 0 then
				App.message(section, "Nothing here yet", "annoyed")
			elseif kind == "latest" then
				App.moreButton(section, grid)
			else
				App.revealButton(section, #list, render)
			end
			App.publish()
			App.status(#list .. " scripts", "ok")
		end)
		if not ok and gen == State.gen and not State.closed then
			App.dismiss(wait)
			App.message(section, "Failed to load", "frown")
			App.status("Failed to load", "err")
		end
	end)
end

function App.search(page)
	local query = page and State.query or GUI.search.Text
	if not page then
		State.fromGames, State.pendingFrom = State.pendingFrom, nil
	end
	App.hideSuggest()
	if query:match("^%s*$") then
		App.selectTab("Results")
		App.home()
		return
	end
	if not page then
		table.clear(State.pageCache)
		App.remember(query)
	end
	local target = page or State.page
	State.gen = State.gen + 1
	local gen = State.gen
	State.mode, State.query, State.items = "search", query, {}
	State.shownPage, State.totalPages, State.loadingMore = target, 0, false
	App.clearResults()
	GUI.tabLabel.Text = "Browse"
	App.selectTab("Results")
	local crumbs = {{"Home", App.goHome}}
	if State.fromGames then
		table.insert(crumbs, {"Games", function()
			App.listPage("games")
		end})
	end
	table.insert(crumbs, {query})
	local section, grid = App.section("search", "Search results", nil, crumbs)

	local function show(list, totalPages)
		State.items = list
		State.totalPages = totalPages
		for _, item in ipairs(list) do
			App.card(grid, item)
		end
		if #list == 0 then
			App.message(section, "No results", "annoyed")
		end
		App.pager(section, #list)
		App.publish()
		App.status(#list .. " results", "ok")
		App.hydrate(list, gen)
	end

	local key = table.concat({query, target, State.max, Utils.filterValue("strict"), Utils.filterQuery(true)}, "|")
	local cached = State.pageCache[key]
	if cached then
		show(cached.list, cached.total)
		return
	end
	local wait = App.skeletons(grid, true)
	App.status("Searching...", "muted")

	task.spawn(function()
		local ok, err = pcall(function()
			local json, _, message = Engine.search(query, target)
			if gen ~= State.gen then
				return
			end
			if not json then
				error(message, 0)
			end
			local result = json.result or {}
			local list = Engine.list(result.scripts or {}, false, gen)
			if not list then
				return
			end
			App.dismiss(wait)
			State.pageCache[key] = {list = list, total = result.totalPages or 0}
			show(list, result.totalPages or 0)
		end)
		if not ok and gen == State.gen and not State.closed then
			App.dismiss(wait)
			App.message(section, "Search failed, see the Output tab", "frown")
			App.fail(err)
		end
	end)
end

function App.run()
	local src = App.source()
	if src == "" then
		App.runStatus("Input is empty", "err")
		return
	end
	if type(ApiEnv.load) ~= "function" then
		App.runStatus("loadstring is unavailable", "err")
		return
	end
	local ok, fn, cerr = pcall(ApiEnv.load, src)
	if not ok or type(fn) ~= "function" then
		App.runStatus("Compile error: " .. tostring(ok and cerr or fn), "err")
		return
	end
	App.recordRun(src)
	App.runStatus("Running...", "muted")
	task.spawn(function()
		local ran, rerr = pcall(fn)
		if State.closed then
			return
		end
		if ran then
			App.runStatus("Executed", "ok")
		else
			App.runStatus("Runtime error: " .. tostring(rerr), "err")
		end
	end)
end

function App.copy(text, okText)
	if type(text) ~= "string" or text == "" then
		App.runStatus("Nothing to copy", "err")
	elseif Utils.clip(text) then
		App.runStatus(okText, "ok")
	else
		App.runStatus("Clipboard is unavailable", "err")
	end
end

function App.closePopup()
	App.hideSuggest()
	local popup = GUI.popup
	if popup then
		GUI.popup = nil
		Utils.disconnect(State.popupConns)
		if popup.arrow then
			popup.arrow.Image = Const.ICON["chevron-down"]
		end
		if popup.sidebar then
			UI.set(GUI.menuButton, "Selected", false)
		end
		popup.overlay:Destroy()
	end
end

function App.toggleSidebar()
	if State.minimized then
		return
	end
	if GUI.popup and GUI.popup.sidebar then
		App.closePopup()
		return
	end
	App.closePopup()
	local C = Const.C
	local bag = State.popupConns
	local overlay = UI.blank(GUI.main, UDim2.new(1, 0, 1, -Const.HEADER), {
		Position = UDim2.fromOffset(0, Const.HEADER), BackgroundTransparency = 1, ZIndex = 30,
	})
	Utils.on(overlay.MouseButton1Click, App.closePopup, bag)
	overlay.BackgroundColor3 = C.shadow
	overlay.BackgroundTransparency = 0.55
	local menu = UI.blank(overlay, UDim2.new(0, 136, 1, 0), {BackgroundColor3 = C.popup})
	UI.shadow(menu)
	local items = UI.frame(menu, UDim2.new(1, 0, 1, -44))
	UI.list(items, false, 2)
	UI.pad(items, 0, 4)
	local player = game:GetService("Players").LocalPlayer
	if player then
		local profile = UI.frame(menu, UDim2.new(1, 0, 0, 44), nil, {Position = UDim2.new(0, 0, 1, -44)})
		local avatar = UI.new("ImageLabel", {
			Size = UDim2.fromOffset(32, 32), Position = UDim2.fromOffset(6, 6), BackgroundColor3 = C.input,
			Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=48&h=48", Parent = profile,
		})
		UI.new("UICorner", {CornerRadius = UDim.new(1, 0), Parent = avatar})
		UI.text(profile, player.DisplayName, "control", C.fg, {Position = UDim2.fromOffset(44, 8), Size = UDim2.new(1, -48, 0, 14)})
		UI.text(profile, "@" .. player.Name, "label", C.muted, {Position = UDim2.fromOffset(44, 23), Size = UDim2.new(1, -48, 0, 13)})
	end
	local function entry(iconName, text, checked, fn)
		local row = UI.blank(items, UDim2.new(1, 0, 0, 28))
		UI.list(row, true, 8)
		UI.pad(row, 10, 0)
		UI.icon(row, iconName, 14, C.fg)
		UI.text(row, text, "control", C.fg, {Size = UDim2.new(1, -22, 1, 0)})
		row:SetAttribute("Selected", checked)
		UI.interactive(row, {base = C.popup, over = C.raised, pick = C.active}, bag)
		UI.click(row, fn, bag)
	end
	entry("house", "Home", State.mode == "home", function()
		App.closePopup()
		GUI.filterCard.Visible = false
		GUI.search.Text = ""
		App.selectTab("Results")
		App.home()
	end)
	entry("bookmark", "Favorite", State.mode == "favorite", function()
		App.closePopup()
		GUI.filterCard.Visible = false
		GUI.search.Text = ""
		App.selectTab("Results")
		App.favorites()
	end)
	entry("activity", "History", State.mode == "history", function()
		App.closePopup()
		GUI.filterCard.Visible = false
		GUI.search.Text = ""
		App.runHistory()
	end)
	entry("funnel-filter", "Filter", GUI.filterCard.Visible, App.toggleFilter)
	UI.slide(menu, UDim2.fromOffset(-136, 0))
	GUI.popup = {overlay = overlay, sidebar = true}
	UI.set(GUI.menuButton, "Selected", true)
end

function App.openDropdown(button, arrow, filter, refresh)
	local C = Const.C
	local bag = State.popupConns
	local overlay = UI.blank(GUI.main, UDim2.fromScale(1, 1), {BackgroundTransparency = 1, ZIndex = 30})
	Utils.on(overlay.MouseButton1Click, App.closePopup, bag)
	local height = math.min(#filter.options, 6) * 22
	local at = button.AbsolutePosition - GUI.main.AbsolutePosition
	local y = at.Y + 20
	if y + height > State.h - 2 then
		y = math.max(2, at.Y - height)
	end
	local holder = UI.blank(overlay, UDim2.fromOffset(button.AbsoluteSize.X, height), {
		Position = UDim2.fromOffset(at.X, y), BackgroundColor3 = C.popup,
	})
	UI.shadow(holder)
	local list = UI.scroller(holder, UDim2.fromScale(1, 1), false)
	UI.list(list, false, 0)
	for i, option in ipairs(filter.options) do
		local selected = State.filter[filter.id] == i
		local row = UI.blank(list, UDim2.new(1, 0, 0, 22))
		UI.pad(row, 6, 0)
		UI.text(row, option[1], "control", C.fg, {Size = UDim2.new(1, -16, 1, 0)})
		if selected then
			UI.icon(row, "check", 12, C.fg, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5)})
		end
		row:SetAttribute("Selected", selected)
		UI.interactive(row, {base = C.popup, over = C.raised, pick = C.active}, bag)
		UI.click(row, function()
			State.filter[filter.id] = i
			refresh()
			App.closePopup()
		end, bag)
	end
	arrow.Image = Const.ICON["chevron-up"]
	GUI.popup = {overlay = overlay, holder = holder, arrow = arrow}
end

function App.group(parent, text)
	local row = UI.frame(parent, UDim2.new(1, 0, 0, 20))
	UI.text(row, text, "control", Const.C.blue, {Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -8, 1, 0)})
end

function App.property(parent, text)
	local row = UI.frame(parent, UDim2.new(1, 0, 0, Const.CTRL))
	UI.text(row, text, "label", Const.C.muted, {Position = UDim2.fromOffset(8, 0), Size = UDim2.fromOffset(66, Const.CTRL)})
	return UI.frame(row, UDim2.new(1, -86, 0, 20), nil, {Position = UDim2.fromOffset(78, 2)})
end

function App.segment(cell, filter)
	local C = Const.C
	local count = #filter.options
	local buttons = {}
	local function refresh()
		for i, button in ipairs(buttons) do
			UI.set(button, "Selected", State.filter[filter.id] == i)
		end
	end
	for i, option in ipairs(filter.options) do
		local button = UI.blank(cell, UDim2.fromScale(1 / count, 1), {Position = UDim2.fromScale((i - 1) / count, 0)})
		UI.text(button, filter.short and filter.short[i] or option[1], "label", C.fg, {
			Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center,
		})
		UI.interactive(button, {base = C.input, pick = C.accent})
		buttons[i] = button
		UI.click(button, function()
			App.closePopup()
			State.filter[filter.id] = i
			refresh()
		end)
	end
	refresh()
	return refresh
end

function App.dropdown(cell, filter)
	local C = Const.C
	local button = UI.blank(cell, UDim2.fromScale(1, 1))
	UI.pad(button, 6, 0)
	local label = UI.text(button, "", "control", C.fg, {Size = UDim2.new(1, -16, 1, 0)})
	local arrow = UI.icon(button, "chevron-down", 12, C.muted, {
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.fromScale(1, 0.5),
	})
	UI.interactive(button, {base = C.input})
	local function refresh()
		label.Text = filter.options[State.filter[filter.id]][1]
	end
	refresh()
	UI.click(button, function()
		App.closePopup()
		App.openDropdown(button, arrow, filter, refresh)
	end)
	return refresh
end

function App.checkbox(cell, filter)
	local C = Const.C
	local box = UI.blank(cell, UDim2.fromOffset(16, 16), {Position = UDim2.fromOffset(0, 2)})
	local mark = UI.centerIcon(box, "check", 12, C.fg)
	UI.interactive(box, {base = C.input, pick = C.accent})
	local function refresh()
		local on = State.filter[filter.id] == 1
		mark.Visible = on
		UI.set(box, "Selected", on)
	end
	refresh()
	UI.click(box, function()
		State.filter[filter.id] = State.filter[filter.id] == 1 and 2 or 1
		refresh()
	end)
	return refresh
end

function App.stepper(cell, id, minV, maxV)
	local C = Const.C
	local font = Const.FONT.control
	local input = UI.new("TextBox", {
		Size = UDim2.fromScale(1, 1), BackgroundColor3 = C.input, Text = tostring(State[id]),
		TextColor3 = C.fg, Font = font[1], TextSize = font[2], ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Center, Parent = cell,
	})
	local function set(n)
		State[id] = math.clamp(math.floor(n), minV, maxV)
		input.Text = tostring(State[id])
	end
	local function side(iconName, position, delta)
		local b = UI.blank(input, UDim2.fromOffset(20, 20), {Position = position})
		UI.centerIcon(b, iconName, 12, C.muted)
		UI.interactive(b, {ghost = true, tint = true})
		UI.holdRepeat(b, function()
			set((tonumber(input.Text) or State[id]) + delta)
		end)
		return b
	end
	local less = side("chevron-left", UDim2.fromOffset(0, 0), -1)
	local more = side("chevron-right", UDim2.new(1, -20, 0, 0), 1)
	local function limits()
		local n = tonumber(input.Text) or State[id]
		UI.set(less, "Disabled", n <= minV)
		UI.set(more, "Disabled", n >= maxV)
	end
	limits()
	Utils.on(input:GetPropertyChangedSignal("Text"), limits)
	Utils.on(input.FocusLost, function()
		set(tonumber(input.Text) or State[id])
	end)
	GUI.steppers[id] = input
end

function App.apply()
	App.closePopup()
	for id, input in pairs(GUI.steppers) do
		local maxV = id == "max" and Const.MAX_API or 999
		State[id] = math.clamp(math.floor(tonumber(input.Text) or State[id]), 1, maxV)
		input.Text = tostring(State[id])
	end
	GUI.filterCard.Visible = false
	App.search()
end

function App.reset()
	App.closePopup()
	for _, f in ipairs(Const.FILTERS) do
		State.filter[f.id] = f.default
	end
	for _, refresh in ipairs(GUI.refreshers) do
		refresh()
	end
	State.max, State.page = 10, 1
	GUI.steppers.max.Text = "10"
	GUI.steppers.page.Text = "1"
end

function App.toggleFilter()
	App.closePopup()
	GUI.filterCard.Visible = not GUI.filterCard.Visible
	if GUI.filterCard.Visible then
		UI.slide(GUI.filterCard, UDim2.fromOffset(16, 0), UDim2.new(1, -240, 0, Const.HEADER + 2))
	end
end

function App.layoutScript()
	GUI.code:resize(State.w - 12, State.h - Const.TOP - 98)
end

function App.relayout()
	App.layoutGrids()
	GUI.filterCard.Size = UDim2.fromOffset(236, math.min(384, State.h - 22))
	App.layoutScript()
	GUI.json:resize(State.w - 12, State.h - Const.TOP - 40)
end

function App.screenSize()
	local size = GUI.screen.AbsoluteSize
	if size.X <= 0 or size.Y <= 0 then
		return Const.MAX_W, Const.MAX_H
	end
	return size.X, size.Y
end

function App.resize(width, height)
	local screenW, screenH = App.screenSize()
	width = math.floor(math.max(Const.MIN_W, math.min(width, Const.MAX_W, screenW)))
	height = math.floor(math.max(Const.MIN_H, math.min(height, Const.MAX_H, screenH)))
	if width == State.w and height == State.h then
		return
	end
	App.closePopup()
	State.w, State.h = width, height
	GUI.root.Size = UDim2.fromOffset(width, State.minimized and Const.HEADER or height)
	App.relayout()
end

function App.buildGrips()
	local g = Const.GRIP
	local C = Const.C
	GUI.grips = {}
	local defs = {
		{-1, 0, UDim2.fromOffset(-g, 0), UDim2.new(0, g, 1, 0)},
		{1, 0, UDim2.fromScale(1, 0), UDim2.new(0, g, 1, 0)},
		{0, -1, UDim2.fromOffset(0, -g), UDim2.new(1, 0, 0, g)},
		{0, 1, UDim2.fromScale(0, 1), UDim2.new(1, 0, 0, g)},
		{-1, -1, UDim2.fromOffset(-g, -g), UDim2.fromOffset(g, g)},
		{1, -1, UDim2.new(1, 0, 0, -g), UDim2.fromOffset(g, g)},
		{-1, 1, UDim2.new(0, -g, 1, 0), UDim2.fromOffset(g, g)},
		{1, 1, UDim2.fromScale(1, 1), UDim2.fromOffset(g, g)},
	}
	for _, def in ipairs(defs) do
		local grip = UI.blank(GUI.root, def[4], {Position = def[3], BackgroundColor3 = C.panel, BackgroundTransparency = 1})
		table.insert(GUI.grips, grip)
		local function show()
			local drag = State.drag
			local active
			if drag and drag.kind == "resize" then
				active = drag.grip == grip
			else
				active = grip:GetAttribute("Hover")
			end
			grip.BackgroundTransparency = active and 0.55 or 1
		end
		Utils.on(grip.MouseEnter, function()
			grip:SetAttribute("Hover", true)
			show()
		end)
		Utils.on(grip.MouseLeave, function()
			grip:SetAttribute("Hover", false)
			show()
		end)
		Utils.on(grip.InputBegan, function(input)
			if UI.isPress(input) then
				App.closePopup()
				State.drag = {
					kind = "resize", grip = grip, dx = def[1], dy = def[2], start = input.Position,
					w = State.w, h = State.h, origin = GUI.root.Position, release = App.resetGrips,
				}
				grip.BackgroundTransparency = 0.55
			end
		end)
		Utils.on(grip.InputEnded, function(input)
			if UI.isPress(input) then
				App.resetGrips()
			end
		end)
	end
end

function App.resetGrips()
	local function clear()
		for _, grip in ipairs(GUI.grips) do
			grip:SetAttribute("Hover", false)
			grip.BackgroundTransparency = 1
		end
	end
	clear()
	task.defer(clear)
end

function Utils.crc32(data)
	local crc = 0xFFFFFFFF
	for i = 1, #data do
		crc = bit32.bxor(crc, string.byte(data, i))
		for _ = 1, 8 do
			local low = bit32.band(crc, 1)
			crc = bit32.rshift(crc, 1)
			if low == 1 then
				crc = bit32.bxor(crc, 0xEDB88320)
			end
		end
	end
	return bit32.bxor(crc, 0xFFFFFFFF)
end

function Utils.le(data, at, count)
	local value = 0
	for i = count - 1, 0, -1 do
		value = value * 256 + (string.byte(data, at + i) or 0)
	end
	return value
end

function Utils.png(width, height, raw)
	local function chunk(kind, body)
		return string.pack(">I4", #body) .. kind .. body .. string.pack(">I4", Utils.crc32(kind .. body))
	end
	local a, b = 1, 0
	for i = 1, #raw do
		a = (a + string.byte(raw, i)) % 65521
		b = (b + a) % 65521
	end
	local blocks = {"\120\1"}
	for at = 1, #raw, 65535 do
		local part = string.sub(raw, at, at + 65534)
		local last = at + 65535 > #raw and 1 or 0
		table.insert(blocks, string.pack("<BI2I2", last, #part, 65535 - #part) .. part)
	end
	table.insert(blocks, string.pack(">I4", b * 65536 + a))
	return "\137PNG\r\n\26\n" .. chunk("IHDR", string.pack(">I4I4BBBBB", width, height, 8, 6, 0, 0, 0))
		.. chunk("IDAT", table.concat(blocks)) .. chunk("IEND", "")
end

function Utils.image(data)
	if string.sub(data, 1, 4) == "\137PNG" or string.sub(data, 1, 2) == "\255\216" then
		return data
	end
	if string.sub(data, 1, 4) ~= "\0\0\1\0" then
		return nil
	end
	local best
	for i = 0, Utils.le(data, 5, 2) - 1 do
		local at = 7 + i * 16
		local width = string.byte(data, at) or 0
		local entry = {
			width = width == 0 and 256 or width,
			bits = Utils.le(data, at + 6, 2),
			size = Utils.le(data, at + 8, 4),
			offset = Utils.le(data, at + 12, 4) + 1,
		}
		entry.png = string.sub(data, entry.offset, entry.offset + 3) == "\137PNG"
		local usable = entry.png or Utils.le(data, entry.offset + 14, 2) == 32
		if usable and (not best or entry.width > best.width or (entry.width == best.width and entry.bits > best.bits)) then
			best = entry
		end
	end
	if not best then
		return nil
	end
	if best.png then
		return string.sub(data, best.offset, best.offset + best.size - 1)
	end
	local head = Utils.le(data, best.offset, 4)
	local width = Utils.le(data, best.offset + 4, 4)
	local height = math.floor(Utils.le(data, best.offset + 8, 4) / 2)
	local start = best.offset + head
	if width < 1 or height < 1 or width > 256 or height > 256 or start + width * height * 4 - 1 > #data then
		return nil
	end
	local opaque = true
	for i = 0, width * height - 1 do
		if string.byte(data, start + i * 4 + 3) ~= 0 then
			opaque = false
			break
		end
	end
	local rows = {}
	for y = height - 1, 0, -1 do
		local row = {"\0"}
		for x = 0, width - 1 do
			local blue, green, red, alpha = string.byte(data, start + (y * width + x) * 4, start + (y * width + x) * 4 + 3)
			table.insert(row, string.char(red, green, blue, opaque and 255 or alpha))
		end
		table.insert(rows, table.concat(row))
	end
	return Utils.png(width, height, table.concat(rows))
end

function App.loadLogo(target)
	if not Engine.canCache() then
		return
	end
	task.spawn(function()
		pcall(function()
			local path = Const.ROOT .. "/logo.png"
			local cached = type(ApiEnv.isfile) == "function" and ApiEnv.isfile(path)
			if not cached then
				local res = Engine.request(Const.LOGO_URL, {["Accept"] = "image/*"})
				local body = res and (res.StatusCode == 200 or res.Success) and res.Body
				if not body then
					body = game:HttpGet(Const.LOGO_URL)
				end
				local image = Utils.image(body)
				if not image then
					return
				end
				Engine.ensureFolders()
				ApiEnv.writefile(path, image)
			end
			local asset = ApiEnv.getcustomasset(path)
			if asset and target.Parent then
				target.Image = asset
			end
		end)
	end)
end

function App.favoriteFolder()
	return Const.ROOT .. "/Favorite"
end

function App.favoriteKey(item)
	return item.slug ~= "" and item.slug or (item.id ~= "" and item.id or item.title)
end

function App.favoriteFile(index)
	return App.favoriteFolder() .. "/favorite" .. index .. ".json"
end

function App.fileExists(path)
	if type(ApiEnv.isfile) == "function" then
		local ok, exists = pcall(ApiEnv.isfile, path)
		return ok and exists == true
	end
	return type(ApiEnv.readfile) == "function" and (pcall(ApiEnv.readfile, path))
end

function App.removeFile(path, blank)
	if type(ApiEnv.delfile) == "function" and pcall(ApiEnv.delfile, path) then
		return
	end
	pcall(ApiEnv.writefile, path, blank)
end

function App.findFavorite(item)
	local key = App.favoriteKey(item)
	for index, entry in ipairs(State.favorites) do
		if App.favoriteKey(entry) == key then
			return index, entry
		end
	end
	return nil
end

function App.isFavorite(item)
	return App.findFavorite(item) ~= nil
end

function App.toggleFavorite()
	local item = State.current
	if not item then
		return
	end
	local backup = table.clone(State.favorites)
	local index = App.findFavorite(item)
	if index then
		table.remove(State.favorites, index)
	else
		local copy = {}
		for k, v in pairs(item) do
			copy[k] = v
		end
		copy.script = App.source()
		State.raw[copy], State.hydrated[copy] = {}, true
		table.insert(State.favorites, copy)
	end
	local done = App.saveFavorites()
	if done then
		App.runStatus(index and "Removed from Favorite" or "Saved to Favorite", "ok")
	else
		State.favorites = backup
		App.runStatus(State.favoritesLocked and "A favorite file is unreadable, nothing changed" or "Failed to update Favorite", "err")
	end
	App.syncActions()
	if done and State.mode == "favorite" then
		local tab = State.tab
		App.favorites()
		App.selectTab(tab)
	end
end

function App.syncFavorite()
	if not State.current or not State.editing then
		return
	end
	local _, entry = App.findFavorite(State.current)
	local source = App.source()
	if entry and entry.script ~= source then
		local previous = entry.script
		entry.script = source
		if not App.saveFavorites() then
			entry.script = previous
		end
	end
end

function App.saveFavorites()
	if State.favoritesLocked or type(ApiEnv.writefile) ~= "function" then
		return false
	end
	pcall(Engine.ensureFolders)
	if type(ApiEnv.makefolder) == "function" then
		pcall(ApiEnv.makefolder, App.favoriteFolder())
	end
	local chunks, current, lines = {}, {}, 2
	for _, item in ipairs(State.favorites) do
		local text = (Utils.pretty(item):gsub("\n", "\n  "))
		local _, breaks = text:gsub("\n", "")
		if #current > 0 and lines + breaks + 1 > Const.FILE_LINES then
			table.insert(chunks, current)
			current, lines = {}, 2
		end
		table.insert(current, text)
		lines = lines + breaks + 1
	end
	if #current > 0 then
		table.insert(chunks, current)
	end
	for index, chunk in ipairs(chunks) do
		local body = "[\n  " .. table.concat(chunk, ",\n  ") .. "\n]"
		if not pcall(ApiEnv.writefile, App.favoriteFile(index), body) then
			return false
		end
	end
	local extra = #chunks + 1
	while extra <= 999 and App.fileExists(App.favoriteFile(extra)) do
		App.removeFile(App.favoriteFile(extra), "[]")
		extra = extra + 1
	end
	for _, file in ipairs(State.legacy) do
		App.removeFile(file, "{}")
	end
	table.clear(State.legacy)
	return true
end

function App.restore(item)
	if type(item) ~= "table" or type(item.title) ~= "string" then
		return nil
	end
	item.slug, item.id, item.script = item.slug or "", item.id or "", item.script or ""
	item.game, item.tags = item.game or "Universal", item.tags or {}
	State.raw[item], State.hydrated[item] = {}, true
	return item
end

function App.readJson(path)
	if type(ApiEnv.readfile) ~= "function" then
		return nil
	end
	local ok, data = pcall(function()
		return HttpService:JSONDecode(ApiEnv.readfile(path))
	end)
	return ok and data or nil
end

function App.loadFavorites()
	table.clear(State.favorites)
	table.clear(State.legacy)
	State.favoritesLocked = false
	if type(ApiEnv.readfile) ~= "function" then
		return false
	end
	local function add(entry)
		local item = App.restore(entry)
		if item and not App.findFavorite(item) then
			table.insert(State.favorites, item)
		end
	end
	local index = 1
	while index <= 999 and App.fileExists(App.favoriteFile(index)) do
		local data = App.readJson(App.favoriteFile(index))
		if type(data) == "table" then
			for _, entry in ipairs(data) do
				add(entry)
			end
		else
			State.favoritesLocked = true
		end
		index = index + 1
	end
	if type(ApiEnv.listfiles) == "function" then
		local ok, files = pcall(ApiEnv.listfiles, App.favoriteFolder())
		for _, file in ipairs(ok and type(files) == "table" and files or {}) do
			local name = file:match("([^/\\]+)$") or file
			if name:sub(-5) == ".json" and not name:match("^favorite%d+%.json$") then
				local data = App.readJson(file)
				if type(data) == "table" and type(data.title) == "string" then
					add(data)
					table.insert(State.legacy, file)
				end
			end
		end
	end
	return true
end

function App.showSaved(mode, iconName, title, list, emptyText)
	App.selectTab("Results")
	App.beginView(mode)
	local section, grid = App.section(iconName, title, nil, {{"Home", App.goHome}, {title}})
	State.items = list
	for _, item in ipairs(list) do
		App.card(grid, item)
	end
	if #list == 0 then
		App.message(section, emptyText, "annoyed")
	end
	App.publish()
	App.status(#list .. " scripts", "ok")
	return section
end

function App.favorites()
	local supported = App.loadFavorites()
	local list = table.clone(State.favorites)
	table.sort(list, function(a, b)
		return a.title:lower() < b.title:lower()
	end)
	App.showSaved("favorite", "bookmark", "Favorite", list, supported and "No favorites yet" or "Executor cannot read files")
end



function App.recordRun(source)
	local item = State.current
	if not item then
		return
	end
	local copy = {}
	for k, v in pairs(item) do
		copy[k] = v
	end
	copy.script = source
	State.raw[copy], State.hydrated[copy] = {}, true
	for i = #State.runs, 1, -1 do
		local old = State.runs[i]
		if old.slug == copy.slug and old.title == copy.title then
			table.remove(State.runs, i)
		end
	end
	table.insert(State.runs, 1, copy)
	while #State.runs > 20 do
		table.remove(State.runs)
	end
	App.saveHistory()
end

function App.runHistory()
	local list = table.clone(State.runs)
	local section = App.showSaved("history", "activity", "History", list, "No scripts run yet")
	if #list > 0 then
		UI.button(section, "eraser", "Clear history", UDim2.new(1, 0, 0, Const.CTRL), nil, function()
			table.clear(State.runs)
			App.saveHistory()
			App.runHistory()
		end, State.cardConns)
	end
end

function App.loadHistory()
	local data = App.readJson(Const.ROOT .. "/history.json")
	local searches, runs = {}, {}
	if type(data) == "table" then
		if data[1] ~= nil then
			searches = data
		else
			searches, runs = data.searches or {}, data.runs or {}
		end
	end
	for _, query in ipairs(searches) do
		if type(query) == "string" then
			table.insert(State.history, query)
		end
	end
	local function addRuns(entries)
		for _, entry in ipairs(entries) do
			local item = App.restore(entry)
			if item and #State.runs < 20 then
				table.insert(State.runs, item)
			end
		end
	end
	addRuns(runs)
	local old = Const.ROOT .. "/run_history.json"
	if App.fileExists(old) then
		local entries = App.readJson(old)
		if type(entries) == "table" then
			addRuns(entries)
			if App.saveHistory() then
				App.removeFile(old, "[]")
			end
		end
	end
end

function App.saveHistory()
	if type(ApiEnv.writefile) ~= "function" then
		return false
	end
	pcall(Engine.ensureFolders)
	local body = Utils.pretty({searches = State.history, runs = State.runs})
	return (pcall(ApiEnv.writefile, Const.ROOT .. "/history.json", body))
end

function App.remember(query)
	for i = #State.history, 1, -1 do
		if State.history[i]:lower() == query:lower() then
			table.remove(State.history, i)
		end
	end
	table.insert(State.history, 1, query)
	while #State.history > 20 do
		table.remove(State.history)
	end
	App.saveHistory()
end

function App.suggestions(typed)
	local list, seen = {}, {}
	local needle = typed:lower()
	local function add(text, iconName)
		local low = text:lower()
		if #list < 6 and not seen[low] and low ~= needle and low:find(needle, 1, true) then
			seen[low] = true
			table.insert(list, {text, iconName})
		end
	end
	for _, query in ipairs(State.history) do
		add(query, "search")
	end
	if needle ~= "" then
		for _, item in ipairs(State.items) do
			add(item.game, "gamepad-2")
			add(item.title, "code")
		end
	end
	return list
end

function App.hideSuggest()
	local box = GUI.suggest
	if box then
		GUI.suggest = nil
		Utils.disconnect(State.suggestConns)
		box:Destroy()
	end
end

function App.showSuggest()
	App.hideSuggest()
	local C = Const.C
	local list = App.suggestions(GUI.search.Text)
	if State.minimized or #list == 0 then
		return
	end
	State.suggestConns = State.suggestConns or {}
	local bag = State.suggestConns
	local clear = GUI.search.Text == ""
	local box = UI.blank(GUI.main, UDim2.new(1, 0, 0, (#list + (clear and 1 or 0)) * 22), {
		Position = UDim2.fromOffset(0, Const.HEADER + Const.CTRL), BackgroundColor3 = C.popup, ZIndex = 25,
	})
	GUI.suggest = box
	UI.shadow(box)
	UI.list(box, false, 0)
	local function row(iconName, text, color, fn)
		local button = UI.blank(box, UDim2.new(1, 0, 0, 22))
		UI.list(button, true, 8)
		UI.pad(button, 8, 0)
		UI.icon(button, iconName, 12, C.muted)
		UI.text(button, text, "control", color, {Size = UDim2.new(1, -20, 1, 0)})
		UI.interactive(button, {base = C.popup, over = C.raised}, bag)
		UI.click(button, fn, bag)
	end
	for _, entry in ipairs(list) do
		row(entry[2], entry[1], C.fg, function()
			GUI.search.Text = entry[1]
			GUI.search:ReleaseFocus()
			App.search()
		end)
	end
	if clear then
		row("eraser", "Clear search history", C.muted, function()
			table.clear(State.history)
			App.saveHistory()
			App.hideSuggest()
		end)
	end
end

function App.setMinimized(on)
	State.minimized = on
	App.closePopup()
	for _, grip in ipairs(GUI.grips) do
		grip.Visible = not on
	end
	GUI.root:TweenSize(UDim2.fromOffset(State.w, on and Const.HEADER or State.h), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true)
	GUI.minIcon.Image = Const.ICON[on and "chevron-down" or "minus"]
end

function App.confirmClose()
	if GUI.confirm then
		return
	end
	if State.minimized then
		App.setMinimized(false)
	end
	App.closePopup()
	local C = Const.C
	local overlay = UI.blank(GUI.main, UDim2.new(1, 0, 1, -Const.HEADER), {
		Position = UDim2.fromOffset(0, Const.HEADER), BackgroundColor3 = C.shadow, BackgroundTransparency = 0.45, ZIndex = 40,
	})
	GUI.confirm = overlay
	local card = UI.blank(overlay, UDim2.fromOffset(240, 96), {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.45), BackgroundColor3 = C.panel,
	})
	UI.shadow(card)
	UI.list(card, false, 6)
	UI.pad(card, 8)
	UI.text(card, "Close ScriptBlox?", "title", C.fg, {Size = UDim2.new(1, 0, 0, 16)})
	UI.text(card, "Cached files in image and game_image will be deleted.", "label", C.muted, {
		Size = UDim2.new(1, 0, 0, 28), TextWrapped = true,
	})
	local row = UI.frame(card, UDim2.new(1, 0, 0, Const.CTRL))
	UI.list(row, true, 4)
	UI.button(row, "x", "Cancel", UDim2.new(0.5, -2, 1, 0), nil, function()
		GUI.confirm = nil
		overlay:Destroy()
	end)
	UI.button(row, "check", "Confirm", UDim2.new(0.5, -2, 1, 0), {base = C.accent, over = C.accentHover}, App.close)
	UI.slide(card, UDim2.fromOffset(0, 10))
end

function App.buildHeader()
	local C = Const.C
	local header = UI.frame(GUI.main, UDim2.new(1, 0, 0, Const.HEADER), C.bar, {Active = true})
	GUI.menuButton = UI.blank(header, UDim2.fromOffset(20, Const.HEADER), {Position = UDim2.fromOffset(2, 0)})
	UI.centerIcon(GUI.menuButton, "menu", 12, C.fg)
	UI.interactive(GUI.menuButton, {base = C.bar, pick = C.track})
	UI.click(GUI.menuButton, App.toggleSidebar)
	local logo = UI.icon(header, "logo", 12, C.fg, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 26, 0.5, 0)})
	App.loadLogo(logo)
	UI.text(header, '<font color="#' .. C.brand:ToHex() .. '">Script</font>Blox  <font size="10" color="#' .. C.muted:ToHex() .. '">Powered by ScriptBlox.com</font>', "title", C.fg, {
		Position = UDim2.fromOffset(42, 0), Size = UDim2.new(1, -84, 1, 0), RichText = true, Font = Enum.Font.BuilderSans,
	})
	local function control(iconName, x, over)
		local b = UI.blank(header, UDim2.fromOffset(18, 18), {Position = UDim2.new(1, x, 0, 0)})
		local image = UI.centerIcon(b, iconName, 12, C.muted)
		UI.interactive(b, {base = C.bar, over = over})
		return b, image
	end
	local close = control("x", -18, C.err)
	local minimize, minIcon = control("minus", -36, C.hover)
	GUI.minIcon = minIcon
	UI.click(minimize, function()
		App.setMinimized(not State.minimized)
	end)
	UI.click(close, App.confirmClose)
	Utils.on(header.InputBegan, function(input)
		if UI.isPress(input) then
			State.drag = {kind = "window", start = input.Position, origin = GUI.root.Position}
		end
	end)
end

function App.buildToolbar()
	local C = Const.C
	local font = Const.FONT.control
	local bar = UI.frame(GUI.main, UDim2.new(1, 0, 0, Const.CTRL), C.input, {Position = UDim2.fromOffset(0, Const.HEADER)})
	UI.list(bar, true, 6)
	UI.pad(bar, 8, 0)
	GUI.search = UI.new("TextBox", {
		Size = UDim2.new(1, -18, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Search script",
		PlaceholderColor3 = C.muted, TextColor3 = C.fg, Font = font[1], TextSize = font[2],
		ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true, Parent = bar,
	})
	UI.icon(bar, "search", 12, C.muted)
	Utils.on(GUI.search.Focused, App.showSuggest)
	Utils.on(GUI.search:GetPropertyChangedSignal("Text"), function()
		if GUI.search:IsFocused() then
			App.showSuggest()
		end
	end)
	Utils.on(GUI.search.FocusLost, function(enter)
		if enter then
			App.search()
		end
	end)
end

function App.buildTabs()
	local C = Const.C
	local strip = UI.frame(GUI.main, UDim2.new(1, 0, 0, Const.CTRL), C.track, {Position = UDim2.fromOffset(0, Const.HEADER + Const.CTRL)})
	local holder = UI.frame(strip, UDim2.fromOffset(232, Const.CTRL))
	UI.list(holder, true, 0)
	GUI.tabs, GUI.pages = {}, {}
	for _, def in ipairs({{"Results", "layout-list", 96, "Browse"}, {"Script", "code", 68}, {"JSON", "terminal", 68, "Output"}}) do
		local name = def[1]
		local button, label = UI.button(holder, def[2], def[4] or name, def[3], {base = C.track, pick = C.panel}, function()
			App.selectTab(name)
		end)
		GUI.tabs[name] = button
		if name == "Results" then
			GUI.tabLabel = label
		end
		GUI.pages[name] = UI.frame(GUI.main, UDim2.new(1, 0, 1, -Const.TOP), C.panel, {
			Position = UDim2.fromOffset(0, Const.TOP), Visible = false, ClipsDescendants = true,
		})
	end
	GUI.status = UI.text(strip, "Ready", "label", C.muted, {
		Position = UDim2.fromOffset(238, 0), Size = UDim2.new(1, -244, 1, 0),
		TextXAlignment = Enum.TextXAlignment.Right, TextWrapped = true,
	})
end

function App.buildResults()
	GUI.results = UI.scroller(GUI.pages.Results, UDim2.fromScale(1, 1), false)
	UI.list(GUI.results, false, 8)
	UI.pad(GUI.results, 6, 6, 10, 6)
end

function App.buildScript()
	local C = Const.C
	local page = GUI.pages.Script
	GUI.scriptEmpty = UI.empty(page, "mouse-pointer-click", "Pick a script from the Browse tab", UDim2.fromScale(1, 1))
	local pane = UI.frame(page, UDim2.fromScale(1, 1), nil, {Visible = false})
	GUI.scriptPane = pane
	UI.list(pane, false, 4)
	UI.pad(pane, 6)
	GUI.path = UI.scroller(pane, UDim2.new(1, 0, 0, 16), true)
	UI.list(GUI.path, true, 4)
	UI.dragScroll(GUI.path)

	GUI.meta = UI.scroller(pane, UDim2.new(1, 0, 0, 14), true)
	UI.list(GUI.meta, true, 8)
	UI.dragScroll(GUI.meta)
	local function metaPart(iconName)
		local group = UI.frame(GUI.meta, UDim2.fromOffset(0, 14), nil, {AutomaticSize = Enum.AutomaticSize.X})
		UI.list(group, true, 2)
		UI.icon(group, iconName, 12, C.muted)
		return UI.autoText(group, "", "label", C.muted)
	end
	GUI.metaGame = metaPart("gamepad-2")
	GUI.metaViews = metaPart("eye")
	GUI.metaLikes = metaPart("thumbs-up")
	GUI.metaDislikes = metaPart("thumbs-down")
	GUI.ownerText = metaPart("user-round")

	GUI.flags = UI.scroller(pane, UDim2.new(1, 0, 0, 16), true)
	UI.list(GUI.flags, true, 4)
	UI.dragScroll(GUI.flags)

	GUI.code = Viewer.new(pane, State.w - 12, State.h - Const.TOP - 98, Lex.lua)
	Utils.on(GUI.code.box.FocusLost, function()
		App.saveEdit()
		App.syncFavorite()
		App.syncActions()
	end)

	local actions = UI.frame(pane, UDim2.new(1, 0, 0, Const.CTRL))
	UI.list(actions, true, 4)
	GUI.runButton = UI.button(actions, "play", "Run", UDim2.new(1, -168, 0, Const.CTRL), {base = C.accent, over = C.accentHover}, App.run)
	local _, editIcon
	GUI.editButton, _, editIcon = UI.button(actions, "pen-line", nil, Const.CTRL, {ghost = true}, function()
		App.setEditing(not State.editing)
	end)
	GUI.editIcon = editIcon
	local favoriteIcon
	GUI.favoriteButton, _, favoriteIcon = UI.button(actions, "bookmark", nil, Const.CTRL, {ghost = true}, function()
		App.toggleFavorite()
	end)
	GUI.favoriteIcon = favoriteIcon
	GUI.copyButton = UI.button(actions, "copy", nil, Const.CTRL, {ghost = true}, function()
		App.copy(App.source(), "Script copied")
	end)
	GUI.linkButton = UI.button(actions, "link", nil, Const.CTRL, {ghost = true}, function()
		local item = State.current
		App.copy(item and item.slug ~= "" and (Const.BASE .. "/script/" .. item.slug) or "", "Link copied")
	end)
	GUI.keyButton = UI.button(actions, "key", nil, Const.CTRL, {ghost = true}, function()
		local item = State.current
		App.copy(item and Utils.val(item.key_link), "Key link copied")
	end)
	GUI.discordButton = UI.button(actions, "discord", nil, Const.CTRL, {ghost = true}, function()
		local item = State.current
		App.copy(item and Utils.val(item.discord), "Discord copied")
	end)
end

function App.download(text)
	if type(ApiEnv.writefile) ~= "function" then
		return nil
	end
	pcall(Engine.ensureFolders)
	local function path(n)
		return Const.ROOT .. "/scriptblox_data" .. n .. ".json"
	end
	local index = (State.saved or 0) + 1
	while type(ApiEnv.isfile) == "function" and index < 10000 do
		local ok, exists = pcall(ApiEnv.isfile, path(index))
		if not (ok and exists) then
			break
		end
		index = index + 1
	end
	if not pcall(ApiEnv.writefile, path(index), text) then
		return nil
	end
	State.saved = index
	return path(index)
end

function App.buildJson()
	local page = GUI.pages.JSON
	UI.list(page, false, 4)
	UI.pad(page, 6)
	GUI.jsonEmpty = UI.empty(page, "info", "No data yet", UDim2.fromScale(1, 1))
	GUI.jsonRow = UI.frame(page, UDim2.new(1, 0, 0, Const.CTRL))
	UI.list(GUI.jsonRow, true, 4)
	local copyLabel, saveLabel
	local _
	_, copyLabel = UI.button(GUI.jsonRow, "copy", "Copy", 72, {ghost = true}, function()
		if State.json == "" then
			App.flash(copyLabel, "Empty")
		elseif Utils.clip(State.json) then
			App.flash(copyLabel, "Copied")
		else
			App.flash(copyLabel, "No clipboard")
		end
	end)
	_, saveLabel = UI.button(GUI.jsonRow, "download", "Download", 96, {ghost = true}, function()
		if State.json == "" then
			App.flash(saveLabel, "Empty")
		else
			local path = App.download(State.json)
			App.flash(saveLabel, path and "Saved" or "Failed")
			App.status(path and ("Saved: " .. path) or "Failed to save file", path and "ok" or "err")
		end
	end)
	GUI.json = Viewer.new(page, State.w - 12, State.h - Const.TOP - 40, Lex.json)
	GUI.json:setText("")
	App.showJson(false)
end

function App.buildFilter()
	local C = Const.C
	local card = UI.blank(GUI.main, UDim2.fromOffset(236, math.min(384, State.h - 22)), {
		Position = UDim2.new(1, -240, 0, Const.HEADER + 2), BackgroundColor3 = C.panel, ZIndex = 10, Visible = false,
	})
	GUI.filterCard = card
	GUI.steppers, GUI.refreshers = {}, {}
	UI.shadow(card)
	UI.list(card, false, 0)
	local header = UI.frame(card, UDim2.new(1, 0, 0, 20), C.bar)
	UI.list(header, true, 6)
	UI.pad(header, 8, 0, 0, 0)
	UI.icon(header, "funnel-filter", 12, C.blue)
	UI.text(header, "Filter", "title", C.fg, {Size = UDim2.new(1, -44, 1, 0)})
	local close = UI.blank(header, UDim2.fromOffset(20, 20))
	UI.centerIcon(close, "x", 12, C.muted)
	UI.interactive(close, {base = C.bar, over = C.err})
	UI.click(close, App.toggleFilter)
	local rows = UI.scroller(card, UDim2.new(1, 0, 1, -52), false)
	UI.list(rows, false, 0)
	UI.pad(rows, 0, 4)
	Utils.on(rows:GetPropertyChangedSignal("CanvasPosition"), App.closePopup)
	for _, filter in ipairs(Const.FILTERS) do
		if filter.group then
			App.group(rows, filter.group)
		end
		local build = (filter.check and App.checkbox) or (#filter.options > 3 and App.dropdown) or App.segment
		table.insert(GUI.refreshers, build(App.property(rows, filter.text), filter))
	end
	App.stepper(App.property(rows, "Max"), "max", 1, Const.MAX_API)
	App.stepper(App.property(rows, "Page"), "page", 1, 999)
	local footer = UI.frame(card, UDim2.new(1, 0, 0, 32), C.bar)
	UI.list(footer, true, 4)
	UI.pad(footer, 4)
	local resetIcon
	local _
	_, _, resetIcon = UI.button(footer, "refresh-cw", "Reset", UDim2.new(0.5, -2, 1, 0), nil, function()
		UI.spinOnce(resetIcon)
		App.reset()
	end)
	UI.button(footer, "check", "Apply", UDim2.new(0.5, -2, 1, 0), {base = C.accent, over = C.accentHover}, App.apply)
end

function App.bindInput()
	Utils.on(UserInputService.InputChanged, function(input)
		local drag = State.drag
		local kind = input.UserInputType
		if not drag or (kind ~= Enum.UserInputType.MouseMovement and kind ~= Enum.UserInputType.Touch) then
			return
		end
		local d = input.Position - drag.start
		if drag.kind == "window" then
			local o = drag.origin
			GUI.root.Position = UDim2.new(o.X.Scale, o.X.Offset + d.X, o.Y.Scale, o.Y.Offset + d.Y)
		elseif drag.kind == "resize" then
			App.resize(drag.w + drag.dx * d.X, drag.h + drag.dy * d.Y)
			local o = drag.origin
			local shiftX = drag.dx < 0 and drag.w - State.w or 0
			local shiftY = drag.dy < 0 and drag.h - State.h or 0
			GUI.root.Position = UDim2.new(o.X.Scale, o.X.Offset + shiftX, o.Y.Scale, o.Y.Offset + shiftY)
		elseif drag.kind == "strip" then
			drag.frame.CanvasPosition = Vector2.new(math.max(0, drag.x - d.X), 0)
		elseif drag.kind == "pan" then
			drag.viewer:moveTo(drag.x - d.X, drag.y - d.Y)
		else
			local viewer, bar = drag.viewer, drag.bar
			local maxX, maxY = viewer:limits()
			if bar.travel > 0 then
				if bar.vertical then
					viewer:moveTo(drag.x, drag.y + d.Y * maxY / bar.travel)
				else
					viewer:moveTo(drag.x + d.X * maxX / bar.travel, drag.y)
				end
			end
		end
	end)
	Utils.on(UserInputService.InputEnded, function(input)
		if UI.isPress(input) then
			if State.drag and State.drag.release then
				State.drag.release()
			end
			State.drag = nil
			State.hold = State.hold + 1
		end
	end)
	Utils.on(UserInputService.InputBegan, function(input)
		if not UI.isPress(input) then
			return
		end
		local at = input.Position
		local function inside(object)
			local corner, extent = object.AbsolutePosition, object.AbsoluteSize
			return at.X >= corner.X and at.Y >= corner.Y and at.X <= corner.X + extent.X and at.Y <= corner.Y + extent.Y
		end
		if GUI.suggest and not inside(GUI.suggest) and not inside(GUI.search.Parent) then
			App.hideSuggest()
		end
		if not GUI.popup then
			return
		end
		local pos, size = GUI.main.AbsolutePosition, GUI.main.AbsoluteSize
		if at.X < pos.X or at.Y < pos.Y or at.X > pos.X + size.X or at.Y > pos.Y + size.Y then
			App.closePopup()
		end
	end)
	Utils.on(GUI.screen:GetPropertyChangedSignal("AbsoluteSize"), function()
		App.resize(State.w, State.h)
	end)
end

function App.close()
	if State.closed then
		return
	end
	State.closed = true
	State.gen = State.gen + 1
	State.hold = State.hold + 1
	State.drag = nil
	table.clear(State.queue)
	App.closePopup()
	UI.sweep()
	Utils.disconnect(State.conns)
	Utils.disconnect(State.cardConns)
	Utils.disconnect(State.popupConns)
	Utils.disconnect(State.crumbConns)
	if GUI.screen then
		GUI.screen:Destroy()
	end
	Engine.clearCache()
end

function App.start()
	local registry = _G
	if type(Env.getgenv) == "function" then
		local ok, shared_ = pcall(Env.getgenv)
		if ok and type(shared_) == "table" then
			registry = shared_
		end
	end
	if type(registry.__NocturnScriptblox) == "function" then
		pcall(registry.__NocturnScriptblox)
	end
	registry.__NocturnScriptblox = App.close

	Engine.clearCache()
	if Engine.canCache() then
		Engine.ensureFolders()
	end

	GUI.screen = UI.new("ScreenGui", {
		ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = 100,
	})
	if type(ApiEnv.protect) == "function" then
		pcall(ApiEnv.protect, GUI.screen)
	end
	GUI.screen.Parent = host
	GUI.root = UI.frame(GUI.screen, UDim2.fromOffset(State.w, State.h), nil, {
		Position = UDim2.new(0.5, -State.w / 2, 0.5, -State.h / 2),
	})
	GUI.main = UI.frame(GUI.root, UDim2.fromScale(1, 1), Const.C.panel, {ClipsDescendants = true, Active = true})
	UI.shadow(GUI.main)

	Utils.on(RunService.RenderStepped, function()
		local angle = (os.clock() * 450) % 360
		for image in pairs(State.spinners) do
			image.Rotation = angle
		end
		local fade = 0.3 + 0.3 * math.sin(os.clock() * 5)
		for part in pairs(State.pulses) do
			part.BackgroundTransparency = fade
		end
	end)

	App.buildGrips()
	App.buildHeader()
	App.buildToolbar()
	App.buildTabs()
	App.buildResults()
	App.buildScript()
	App.buildJson()
	App.buildFilter()
	App.bindInput()
	App.loadHistory()
	App.loadFavorites()
	if #State.legacy > 0 then
		App.saveFavorites()
	end
	App.resize(State.w, State.h)
	App.selectTab("Results")
	App.home()
end

App.start()
