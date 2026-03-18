@FFI("LuaCangjie_api")

@C
struct lua_runner {
    
}

foreign func init_lua_runner(self:CPointer<lua_runner>,pathio:CString,pkgpath:CString,io_input:CFunc<() -> Int32>,io_output:CFunc<() -> Int32>):Int32
foreign func get_errno():Int32
foreign func getresult(runner:CPointer<lua_runner>):CString
foreign func run(self:CPointer<lua_runner>,path:CString,arg:CString):Int32

main(): Int64 {
    var runnr = lua_runner
    println("hello world")
    return 0
}