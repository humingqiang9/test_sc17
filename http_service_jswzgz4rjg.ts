import { Injectable } from '@angular/core';
import { HttpClient, HttpErrorResponse } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError } from 'rxjs/operators';

export interface DataItem {
  id: number;
  name: string;
  value: string;
}

@Injectable({
  providedIn: 'root'
})
export class HttpService {
  private apiUrl = 'https://api.example.com/data';

  constructor(private http: HttpClient) {}

  getData(): Observable<DataItem[]> {
    return this.http.get<DataItem[]>(this.apiUrl)
      .pipe(
        catchError(this.handleError)
      );
  }

  getDataById(id: number): Observable<DataItem> {
    return this.http.get<DataItem>(`${this.apiUrl}/${id}`)
      .pipe(
        catchError(this.handleError)
      );
  }

  createData(data: DataItem): Observable<DataItem> {
    return this.http.post<DataItem>(this.apiUrl, data)
      .pipe(
        catchError(this.handleError)
      );
  }

  updateData(data: DataItem): Observable<DataItem> {
    return this.http.put<DataItem>(`${this.apiUrl}/${data.id}`, data)
      .pipe(
        catchError(this.handleError)
      );
  }

  deleteData(id: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/${id}`)
      .pipe(
        catchError(this.handleError)
      );
  }

  private handleError(error: HttpErrorResponse) {
    let errorMessage = 'Произошла ошибка';
    
    if (error.error instanceof ErrorEvent) {
      errorMessage = `Ошибка: ${error.error.message}`;
    } else {
      errorMessage = `Код ошибки: ${error.status}\nСообщение: ${error.message}`;
    }
    
    console.error(errorMessage);
    return throwError(() => new Error(errorMessage));
  }
}
