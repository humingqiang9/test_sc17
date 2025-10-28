# Elixir 宏：打印编译时信息并保存到随机命名的.ex文件

## 功能描述

我们创建了一个名为 `PrintCompileInfo` 的Elixir模块，其中包含一个宏 `print_compile_info/1`，其功能如下：

1. 接收一个消息参数
2. 在编译时生成随机命名的.ex文件（使用时间戳和随机数）
3. 将编译时信息（文件名、行号、模块、函数、消息内容和时间戳）保存到该文件中
4. 在运行时打印消息内容和生成的文件名

## 文件结构

- `/workspace/print_compile_info.ex` - 包含宏定义的主文件
- `/workspace/elixir_test/test_macro.exs` - 初始测试文件
- `/workspace/elixir_test/example_usage.exs` - 示例使用文件
- `compile_info_*.ex` - 由宏生成的随机命名的.ex文件

## 宏实现细节

宏使用了以下技术：

- `__ENV__` 获取编译时上下文信息
- `System.system_time(:second)` 和 `:rand.uniform/1` 生成随机文件名
- `quote` 和 `unquote` 进行宏展开
- `File.write/2` 将信息写入文件

## 使用方法

```elixir
defmodule YourModule do
  require PrintCompileInfo

  def your_function do
    PrintCompileInfo.print_compile_info("Your compile-time message")
    :ok
  end
end
```

## 生成的文件内容

生成的.ex文件包含一个Elixir映射，其中包含：

- `file`: 源文件路径
- `line`: 源代码行号
- `module`: 当前模块
- `function`: 当前函数
- `message`: 传递给宏的消息
- `timestamp`: 生成文件的时间戳

每次运行代码时，都会生成新的随机命名文件，保存编译时的上下文信息。