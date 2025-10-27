import { Component } from '@angular/core';
import { DateFormatPipe } from './date-format.pipe';

@Component({
  selector: 'app-date-format-example',
  template: `
    <div>
      <h3>Date Format Pipe Examples:</h3>
      <p>Default format (YYYY-MM-DD): {{ currentDate | dateFormat }}</p>
      <p>Full date: {{ currentDate | dateFormat:'YYYY-MM-DD HH:mm:ss' }}</p>
      <p>US format: {{ currentDate | dateFormat:'MM/DD/YYYY' }}</p>
      <p>European format: {{ currentDate | dateFormat:'DD/MM/YYYY' }}</p>
      <p>Custom format: {{ currentDate | dateFormat:'DD-MM-YYYY hh:mm A' }}</p>
    </div>
  `,
  standalone: true,
  imports: [DateFormatPipe]
})
export class DateFormatExampleComponent {
  currentDate: Date = new Date();
}