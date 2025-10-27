# Angular Date Format Pipe

这是一个用于格式化日期的Angular管道，可以将日期对象、字符串或时间戳转换为指定格式的字符串。

## 功能特性

- 支持多种输入类型：Date对象、字符串、时间戳
- 灵活的日期格式化选项
- 支持常见的日期格式占位符

## 支持的格式占位符

| 占位符 | 描述 | 示例 |
|--------|------|------|
| YYYY | 四位年份 | 2023 |
| YY | 两位年份 | 23 |
| MM | 两位月份 | 05 |
| M | 月份 (1-12) | 5 |
| DD | 两位日期 | 07 |
| D | 日期 (1-31) | 7 |
| HH | 24小时制小时 | 14 |
| H | 24小时制小时 (0-23) | 14 |
| hh | 12小时制小时 | 02 |
| h | 12小时制小时 (1-12) | 2 |
| mm | 两位分钟 | 30 |
| m | 分钟 (0-59) | 30 |
| ss | 两位秒 | 45 |
| s | 秒 (0-59) | 45 |
| A | AM/PM | AM |
| a | am/pm | am |

## 使用方法

### 在组件中使用

```typescript
import { DateFormatPipe } from './date-format.pipe';

// 在模板中使用
{{ dateValue | dateFormat:'YYYY-MM-DD' }}
```

### 在模块中注册（如果使用传统模块系统）

```typescript
import { DateFormatPipe } from './date-format.pipe';

@NgModule({
  declarations: [
    DateFormatPipe,
    // 其他组件
  ],
  // ...
})
export class AppModule { }
```

### 在独立组件中使用（如果使用standalone组件）

```typescript
import { DateFormatPipe } from './date-format.pipe';

@Component({
  selector: 'app-example',
  template: `<p>{{ dateValue | dateFormat:'MM/DD/YYYY' }}</p>`,
  standalone: true,
  imports: [DateFormatPipe]
})
export class ExampleComponent {
  dateValue = new Date();
}
```

## 示例

假设当前日期是 2023年5月7日 14:30:45：

- `dateFormat` → `2023-05-07` (默认格式)
- `dateFormat:'YYYY-MM-DD'` → `2023-05-07`
- `dateFormat:'MM/DD/YYYY'` → `05/07/2023`
- `dateFormat:'DD/MM/YYYY HH:mm'` → `07/05/2023 14:30`
- `dateFormat:'YYYY年MM月DD日'` → `2023年05月07日`
- `dateFormat:'hh:mm A'` → `02:30 PM`

## 错误处理

- 如果输入值为 `null` 或 `undefined`，返回空字符串
- 如果输入值不能转换为有效日期，返回 "Invalid Date"