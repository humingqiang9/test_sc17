import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase?: string;
    bs?: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo?: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container" *ngIf="user">
      <h2>User Profile</h2>
      <div class="profile-card">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="username">@{{ user.username }}</p>
        </div>
        
        <div class="profile-details">
          <div class="detail-item">
            <strong>ID:</strong> {{ user.id }}
          </div>
          <div class="detail-item">
            <strong>Email:</strong> {{ user.email }}
          </div>
          <div class="detail-item">
            <strong>Phone:</strong> {{ user.phone }}
          </div>
          <div class="detail-item">
            <strong>Website:</strong> {{ user.website }}
          </div>
          
          <div class="address-section" *ngIf="user.address">
            <h4>Address</h4>
            <div class="detail-item">
              <strong>Street:</strong> {{ user.address.street }}
            </div>
            <div class="detail-item">
              <strong>Suite:</strong> {{ user.address.suite }}
            </div>
            <div class="detail-item">
              <strong>City:</strong> {{ user.address.city }}
            </div>
            <div class="detail-item">
              <strong>Zipcode:</strong> {{ user.address.zipcode }}
            </div>
            
            <div class="geo-section" *ngIf="user.address.geo">
              <h5>Geographic Coordinates</h5>
              <div class="detail-item">
                <strong>Latitude:</strong> {{ user.address.geo.lat }}
              </div>
              <div class="detail-item">
                <strong>Longitude:</strong> {{ user.address.geo.lng }}
              </div>
            </div>
          </div>
          
          <div class="company-section" *ngIf="user.company">
            <h4>Company</h4>
            <div class="detail-item">
              <strong>Name:</strong> {{ user.company.name }}
            </div>
            <div class="detail-item" *ngIf="user.company.catchPhrase">
              <strong>Catch Phrase:</strong> {{ user.company.catchPhrase }}
            </div>
            <div class="detail-item" *ngIf="user.company.bs">
              <strong>Business:</strong> {{ user.company.bs }}
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <div class="no-user" *ngIf="!user">
      <p>No user data available</p>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      background-color: #f9f9f9;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      border-bottom: 1px solid #eee;
      padding-bottom: 15px;
      margin-bottom: 15px;
    }
    
    .profile-header h3 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      margin: 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      padding: 8px 0;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4, .company-section h4 {
      margin: 0 0 10px 0;
      color: #444;
    }
    
    .geo-section h5 {
      margin: 10px 0 8px 0;
      color: #555;
      font-size: 1em;
    }
    
    .no-user {
      text-align: center;
      padding: 40px;
      color: #666;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}