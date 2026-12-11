-- Adds a "WWU courses" note to the end of a notes page (HTML output only).
--
-- The note lists the WWU courses whose topics link to this page's topics in
-- the course-connections data of the CSCI 201 site
-- (https://github.com/Morrison-Lab/csci201, data/course-connections.yml),
-- so the course lists are not copied into the pages.
-- The data is read at render time from the default branch of that repository.
--
-- A page matches the topics whose `url` is its own page of this site:
-- <site>/<repo>/chapters/<page>.html, with an optional #section.
-- `<repo>` is the `course-notes-repo` metadata value, default "mcs"
-- (fp and dsc set it to their own names).
-- A page that no topic's url names gets no note.
--
-- Run from a project that has this file: in `filters:` of _quarto.yml,
-- or as `mcs/course-notes.lua` where mcs is a submodule.

local DATA_URL = "https://raw.githubusercontent.com/Morrison-Lab/csci201/main/data/course-connections.yml"
local SITE = "https://morrison-lab.github.io/"
local BANNER = "https://web4u.banner.wwu.edu/pls/wwis/bwckctlg.p_disp_course_detail"
  .. "?cat_term_in=%s&subj_code_in=%s&crse_numb_in=%s"

local str = pandoc.utils.stringify

-- A YAML value that is a scalar or a list of scalars, as a Lua list of strings.
local function as_list(v)
  if pandoc.utils.type(v) == "List" then
    local out = {}
    for _, x in ipairs(v) do out[#out + 1] = str(x) end
    return out
  end
  return { str(v) }
end

local function read_file(file)
  local f = io.open(file, "r")
  if not f then return nil end
  local text = f:read("a")
  f:close()
  return text
end

local function write_file(file, text)
  local f = io.open(file, "w")
  if not f then return end
  f:write(text)
  f:close()
end

-- The data is cached in .quarto/course-notes/, so a site render fetches it
-- once an hour rather than once per page, as topic-neighborhoods.lua does.
-- The stamp records the last attempt, failed or not, so after a failure the
-- other pages do not each wait on the network again; with no network a cached
-- copy of any age is used.
local MAX_AGE = 3600

local function fetch_data()
  local root = quarto and quarto.project and quarto.project.directory
  local dir = root and pandoc.path.join({ root, ".quarto", "course-notes" })
  local cache = dir and pandoc.path.join({ dir, "course-connections.yml" })
  local stamp_file = dir and pandoc.path.join({ dir, "course-connections.time" })
  local text = cache and read_file(cache)
  local stamp = stamp_file and tonumber(read_file(stamp_file) or "")
  if not stamp or os.time() - stamp > MAX_AGE then
    local ok, _, contents = pcall(pandoc.mediabag.fetch, DATA_URL)
    if dir then
      pandoc.system.make_directory(dir, true)
      write_file(stamp_file, tostring(os.time()))
    end
    if ok and contents then
      text = contents
      if cache then write_file(cache, text) end
    end
  end
  return text
end

local function load_data()
  local contents = fetch_data()
  if not contents then
    io.stderr:write("course-notes.lua: could not read " .. DATA_URL .. "; no WWU courses note\n")
    return nil
  end
  return pandoc.read("---\n" .. contents .. "\n---\n", "markdown").meta
end

local function page_stem()
  -- Quarto hands pandoc a temporary file, so ask Quarto for the page's own path.
  local input = (quarto and quarto.doc and quarto.doc.input_file)
    or PANDOC_STATE.input_files[1] or ""
  return input:match("([^/\\]+)%.%w+$")
end

local function course_link(course, term)
  local subj, num = str(course.code):match("^(%u+) (%d%d%d)$")
  if not subj then return pandoc.Str(str(course.code)) end
  return pandoc.Link(str(course.code), string.format(BANNER, term, subj, num))
end

-- Courses on the other end of links that touch the page's topics, in data order.
local function related_courses(meta, mine)
  local by_topic, by_course = {}, {}
  for _, t in ipairs(meta.topics) do by_topic[str(t.id)] = t end
  for _, c in ipairs(meta.courses) do by_course[str(c.id)] = c end
  local before, after, seen_b, seen_a = {}, {}, {}, {}
  for _, link in ipairs(meta.links) do
    for _, from in ipairs(as_list(link["from"])) do
      for _, to in ipairs(as_list(link["to"])) do
        local function add(list, seen, topic_id)
          local topic = by_topic[topic_id]
          local cid = topic and str(topic.course)
          if cid and by_course[cid] and not seen[cid] and cid ~= "csci201" then
            seen[cid] = true
            list[#list + 1] = by_course[cid]
          end
        end
        if mine[to] and not mine[from] then add(before, seen_b, from) end
        if mine[from] and not mine[to] then add(after, seen_a, to) end
      end
    end
  end
  return before, after
end

local function course_inlines(courses, term)
  local out = pandoc.Inlines({})
  for i, c in ipairs(courses) do
    if i > 1 then out:insert(pandoc.Str(", ")) end
    out:insert(course_link(c, term))
  end
  return out
end

local function add_note(doc)
  if not FORMAT:match("html") then return nil end
  local stem = page_stem()
  if not stem then return nil end
  local meta = load_data()
  if not meta then return nil end
  local repo = doc.meta["course-notes-repo"] and str(doc.meta["course-notes-repo"]) or "mcs"
  local prefix = SITE .. repo .. "/chapters/" .. stem .. ".html"
  local mine = {}
  for _, t in ipairs(meta.topics) do
    if t.url then
      local url = str(t.url)
      if url == prefix or url:sub(1, #prefix + 1) == prefix .. "#" then
        mine[str(t.id)] = true
      end
    end
  end
  if next(mine) == nil then return nil end
  local before, after = related_courses(meta, mine)
  if #before == 0 and #after == 0 then return nil end
  local term = str(meta.banner_term)
  local items = {}
  if #before > 0 then
    items[#items + 1] = { pandoc.Plain(pandoc.Inlines({ pandoc.Strong("Before this: ") }) .. course_inlines(before, term)) }
  end
  if #after > 0 then
    items[#items + 1] = { pandoc.Plain(pandoc.Inlines({ pandoc.Strong("After this: ") }) .. course_inlines(after, term)) }
  end
  local blocks = {
    pandoc.BulletList(items),
    pandoc.Para({
      pandoc.Str("Each link opens the course's catalog entry. "),
      pandoc.Str("The topic-by-topic links are on "),
      pandoc.Link("Where CSCI 201 Fits", "https://morrison-lab.github.io/csci201/chapters/course-connections.html"),
      pandoc.Str("."),
    }),
  }
  local note = quarto.Callout({
    type = "note",
    title = "WWU courses",
    appearance = "simple",
    collapse = true,
    content = blocks,
  })
  -- Before the References heading when the page has one, else at the end.
  local pos = #doc.blocks + 1
  for i, b in ipairs(doc.blocks) do
    if b.t == "Header" and b.identifier == "references" then pos = i; break end
  end
  table.insert(doc.blocks, pos, note)
  return doc
end

-- The data lives in another repository, so a mistake there (a link that names
-- a topic the data does not define) must not stop the render of every page
-- that uses this filter: report it and leave the page without the note.
function Pandoc(doc)
  local ok, result = pcall(add_note, doc)
  if not ok then
    io.stderr:write("course-notes.lua: " .. tostring(result) .. "; no WWU courses note\n")
    return nil
  end
  return result
end
