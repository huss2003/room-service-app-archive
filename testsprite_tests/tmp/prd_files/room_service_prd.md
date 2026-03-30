# Product Requirements Document: Room Service App

## 1. Overview
The Room Service App is a Flutter mobile application for hotel/hospitality room service management. It enables Admin and Staff users to manage guest service request tickets — from creation through assignment and completion.

## 2. User Roles
| Role  | Description |
|-------|-------------|
| Admin | Full access: view all tickets, assign to staff, complete, cancel, reassign |
| Staff | Limited access: view assigned tickets, mark as completed |

## 3. Core Features

### 3.1 Authentication
- **Login Screen**: Users enter User ID and Password to authenticate.
- The app posts to `POST Users/ValidateUser` with `{UserName, Password, fcmtoken}`.
- On success, the JWT token and UserModel (including role list) are saved to local storage (SharedPreferences).
- On failure, an error is shown.
- **Splash Screen**: On launch, checks if a valid user session exists. If yes, navigates to HomeScreen; otherwise, navigates to LoginScreen.
- **Logout**: Available from HomeScreen toolbar. Shows a confirmation dialog before clearing session and returning to LoginScreen.

### 3.2 Ticket Management (Home Screen)
- Displays a list of room service request tickets filtered by status.
- **Filter Pills**: Row of status filter pills at the top:
  - Admin sees: All, New/Unassigned, In Process, Completed
  - Staff sees: All, In Process, Completed
- **Ticket Card**: Shows room number, service name, visitor name, status, assigned staff, comment, time.
- **Pull-to-Refresh**: Swipe down to reload tickets from API.
- **Loading State**: Shows skeleton loader while fetching.
- **Error State**: Shows error message if API fails.

### 3.3 Ticket Status Workflow
```
Unassigned (1) → Assigned (2) → Completed (4)
                ↘ Cancelled (5)   ↗ Cancelled (5)
```
- **Action Button on Ticket**: Triggers the next action based on current status.
- **Status Change Flow**:
  1. If assigning (status → 2): Show Staff Picker bottom sheet first to select a staff member.
  2. Show Ticket Status Change Confirmation dialog (bottom sheet) with optional comment field.
  3. On confirm: Call `POST Request/m_ChangeRequestStatus`.
  4. On success: Show success dialog and refresh ticket list.
  5. On failure: Show error dialog.
- **Cancel Ticket**: Available for Unassigned and Assigned tickets (Admin only).
- **Reassign Ticket**: Separate action on assigned tickets (Admin only). Shows staff picker → confirmation → API call.

### 3.4 Push Notifications
- Firebase Cloud Messaging (FCM) token is registered on login.
- Background and foreground notifications are handled via `flutter_local_notifications`.

### 3.5 App Version Check
- Firebase Remote Config is used to check if a newer version of the app is available.
- If a newer version exists, the user is prompted to update.

## 4. API Endpoints (Backend)
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `Users/ValidateUser` | Login – returns UserModel with JWT token |
| POST | `Request/GetRequestListForAdminMobile` | Fetch tickets filtered by status ID |
| POST | `Request/m_ChangeRequestStatus` | Update ticket status |
| GET | `Staff/GetStaffListForAdminMobile` | Fetch list of staff members |

Base URL: `https://roomserviceadmin.babjisoftech.com/API/`

## 5. Data Models

### UserModel
- `id`, `userName`, `token` (JWT), `name`, `roleName`, `rList` (list of roles)
- Methods: `isAdminMember()`, `isStaffMember()`, `isUserPermittedAction(status)`

### TicketModel
- `requestId`, `requestNumber`, `roomNumber`, `serviceName`, `statusId`, `statusName`
- `visitorName`, `comment`, `adminComment`, `requestAssignedTo`, `createdOn`

### StaffModel
- `userid`, `displayName`

## 6. Acceptance Criteria
1. Users cannot log in with empty credentials — validation error shown.
2. Invalid credentials should display an error message.
3. Valid credentials navigate to HomeScreen.
4. Ticket list filters work correctly by status.
5. Status change flow completes end-to-end without errors.
6. Reassign flow works with staff picker.
7. Cancel ticket triggers proper confirmation and API call.
8. Logout clears session and navigates to LoginScreen.
9. Pull-to-refresh reloads ticket list.
10. Error states display appropriate messages.
11. Admin-only actions (cancel, reassign) are not available to Staff users.
