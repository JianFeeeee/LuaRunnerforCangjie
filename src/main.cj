package LuaCangjie_api

@C
struct lua_runner {

}

foreign{
    func init_lua_runner(self:CPointer<lua_runner>,pathio:CString,pkgpath:CString,io_input:CFunc<() -> Int32>,io_output:CFunc<() -> Int32>):Int32
    func get_errno():Int32
    func getresult(runner:CPointer<lua_runner>):CString
    func run(self:CPointer<lua_runner>,path:CString,arg:CString):Int32
}
main(): Int64 {
    println("hello world")
    return 0
}