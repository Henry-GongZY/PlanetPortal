-- Run from the repository root with Lua 5.2+ or texlua.
local events, api, migrate, tick = {}, nil, nil, nil
defines = {events = setmetatable({}, {__index = function(_, key) return key end})}
storage = {}
script = {
    on_event = function(k, fn) events[k] = fn end,
    on_init = function(fn) fn() end,
    on_configuration_changed = function(fn) migrate = fn end,
    on_nth_tick = function(n, fn) assert(n == 2) tick = fn end
}
commands = {add_command = function() end}
remote = {add_interface = function(_, t) api = t end}
local rings = 0
rendering = {draw_circle = function()
    rings = rings + 1
    return {valid = true, destroy = function() rings = rings - 1 end}
end}
dofile("control.lua")
local function endpoint(id, side)
    return {valid=true, unit_number=id, force=1, surface={name="test"}, position={x=id,y=0},
        type=side and "underground-belt" or "pipe-to-ground", belt_to_ground_type=side,
        name=side and "portal-underground-belt" or "portal-pipe-to-ground"}
end
local a,b,c,d = endpoint(1,"output"),endpoint(2,"input"),endpoint(3),endpoint(4)
for i,e in ipairs({a,b,c,d}) do assert(api.register(e)==i and api.register(e)==i) end
assert(not api.pair(3,3) and not api.pair(1,3))
b.force=2
assert(not api.pair(1,2))
b.force=1
assert(api.pair(1,2) and not api.pair(2,1))
local snapshots, moved, blocked = 0,0,true
b.get_transport_line=function(i)
    return {valid=true,get_item_count=function() return 2-i end,
        get_detailed_contents=function()
            snapshots=snapshots+1
            return {{stack={valid=true,name="iron-plate",quality={name="rare"},count=2}}}
        end,remove_item=function(item) assert(item.count==1) moved=moved+1 end}
end
a.get_transport_line=function(i)
    assert(i==1)
    return {valid=true,can_insert_at_back=function() return not blocked end,
        insert_at_back=function(item) return item.quality=="rare" end}
end
for i=5,10004 do api.register(endpoint(i)) end
storage.links,storage.by_unit=nil,nil
migrate()
assert(rings==2 and storage.links[1]==2 and next(storage.links,1)==nil)
tick()
assert(snapshots==0)
blocked=false
tick()
assert(moved==1 and snapshots==1)
events.script_raised_destroy{entity=b}
assert(rings==0 and not api.get_portals()[1].paired_with)
local writes=0
for _,e in ipairs({c,d}) do
    e.get_fluid=function() return e.fluid end
    e.set_fluid=function(_,v) e.fluid=v writes=writes+1 end
end
c.fluid={name="water",amount=75,temperature=20}
d.fluid={name="water",amount=25,temperature=60}
assert(api.pair(4,3))
tick()
assert(c.fluid.amount==50 and d.fluid.temperature==30)
tick()
d.fluid.name="oil"
tick()
assert(writes==2)
c.valid=false
tick()
assert(rings==0 and not storage.portal_belts[4].paired_with)
print("PASS: migration, 10000 idle endpoints, pairing, blocked lane, quality, fluids and cleanup")
