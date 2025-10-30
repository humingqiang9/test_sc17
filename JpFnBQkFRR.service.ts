import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class RandomDataService {
  private apiUrl = 'https://api.example.com'; // Replace with your API URL

  constructor(private http: HttpClient) {}

  /**
   * Fetches data from the specified endpoint
   * @param endpoint The API endpoint to fetch data from
   * @returns An Observable containing the response data
   */
  fetchData<T>(endpoint: string): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Posts data to the specified endpoint
   * @param endpoint The API endpoint to post data to
   * @param data The data to be sent in the request body
   * @returns An Observable containing the response data
   */
  postData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    const httpOptions = {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    };
    return this.http.post<T>(url, data, httpOptions);
  }

  /**
   * Updates data at the specified endpoint using PUT method
   * @param endpoint The API endpoint to update data at
   * @param data The updated data to be sent in the request body
   * @returns An Observable containing the response data
   */
  updateData<T>(endpoint: string, data: any): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    const httpOptions = {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    };
    return this.http.put<T>(url, data, httpOptions);
  }

  /**
   * Deletes data at the specified endpoint
   * @param endpoint The API endpoint to delete data from
   * @returns An Observable containing the response data
   */
  deleteData<T>(endpoint: string): Observable<T> {
    const url = `${this.apiUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }
}