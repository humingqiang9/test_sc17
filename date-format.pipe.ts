import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: Date | string | number | null | undefined, format: string = 'YYYY-MM-DD'): string {
    if (value === null || value === undefined) {
      return '';
    }

    let date: Date;

    // 根据输入类型创建Date对象
    if (value instanceof Date) {
      date = value;
    } else if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      date = new Date(value);
    } else {
      return '';
    }

    // 检查日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 解析格式字符串并替换为实际日期值
    let formatted = format;
    
    // 年份
    const year = date.getFullYear();
    formatted = formatted.replace(/YYYY/g, year.toString());
    formatted = formatted.replace(/YY/g, year.toString().slice(-2));
    
    // 月份 (0-11)
    const month = date.getMonth() + 1;
    formatted = formatted.replace(/MM/g, month < 10 ? `0${month}` : month.toString());
    formatted = formatted.replace(/M/g, month.toString());
    
    // 日期
    const day = date.getDate();
    formatted = formatted.replace(/DD/g, day < 10 ? `0${day}` : day.toString());
    formatted = formatted.replace(/D/g, day.toString());
    
    // 小时
    let hours = date.getHours();
    const ampm = hours >= 12 ? 'PM' : 'AM';
    formatted = formatted.replace(/HH/g, hours < 10 ? `0${hours}` : hours.toString());
    formatted = formatted.replace(/H/g, hours.toString());
    
    // 12小时制小时
    const hours12 = hours % 12 || 12;
    formatted = formatted.replace(/hh/g, hours12 < 10 ? `0${hours12}` : hours12.toString());
    formatted = formatted.replace(/h/g, hours12.toString());
    
    // 分钟
    const minutes = date.getMinutes();
    formatted = formatted.replace(/mm/g, minutes < 10 ? `0${minutes}` : minutes.toString());
    formatted = formatted.replace(/m/g, minutes.toString());
    
    // 秒
    const seconds = date.getSeconds();
    formatted = formatted.replace(/ss/g, seconds < 10 ? `0${seconds}` : seconds.toString());
    formatted = formatted.replace(/s/g, seconds.toString());
    
    // AM/PM
    formatted = formatted.replace(/A/g, ampm);
    formatted = formatted.replace(/a/g, ampm.toLowerCase());
    
    return formatted;
  }
}