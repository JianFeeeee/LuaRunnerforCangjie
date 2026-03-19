package LuaCangjie_api

import std.console.*

// ==================== @C 修饰的回调函数 ====================


// ==================== main ====================

main(): Int64 {
    try {
        // 创建 LuaRunner 实例，使用 @C 函数作为回调
        let runner = LuaRunner()
        
        println("LuaRunner initialized successfully")
        
        // 运行 test.lua 脚本，无参数传入
        let result = runner.runScript("test.lua", "")
        
        println("Script output: ${result}")
        
        // 清理缓存（析构函数会自动释放资源）
        runner.clear()
        
    } catch (e: LuaError) {
        println("Error [code=${e.code}]: ${e.message}")
        return 1
    }
    
    0
}