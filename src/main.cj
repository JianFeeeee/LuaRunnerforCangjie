package LuaCangjie_api

// ==================== main ====================

main(): Int64 {
    try {
        let runner = LuaRunner(pathio:"test")
        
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