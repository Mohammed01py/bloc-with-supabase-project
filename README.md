# 💰 Flutter Expense Tracker App ✨

## Overview 📋
Flutter Expense Tracker is a comprehensive personal finance management mobile application built with Flutter and Supabase. The app demonstrates clean architecture using the **BLoC (Business Logic Component)** pattern, real-time database operations, and provides users with powerful expense tracking capabilities through an intuitive and modern interface. Track your daily expenses, categorize spending, and gain insights into your financial habits! 💸

## Design Prototype 🎨
The application follows a modern Material Design approach with a clean and professional color scheme. It features real-time expense updates, secure user authentication, category-based filtering, expense summaries, and smooth state transitions for a seamless expense tracking experience.

## Output 📱
App Interface:

https://github.com/user-attachments/assets/2dd6caa8-7a8c-4d0c-a6b7-37e6263bf466



App SQL:

<img width="993" height="456" alt="Image" src="https://github.com/user-attachments/assets/4bd0c718-4c92-42e2-810c-c5db3af7506e" />




## Features ✨
- 🔐 **User Authentication**: Email/password sign-up, sign-in, and sign-out functionality
- 💵 **Expense Management**: Add, edit, and delete expenses with ease
- 🏷️ **Category System**: Organize expenses by predefined categories (Food, Transportation, Bills, Entertainment, Health)
- 🔍 **Smart Filtering**: Filter expenses by category using interactive chips
- 📊 **Expense Summary**: View total spending with detailed breakdowns by category
- 💾 **Real-Time Sync**: Instant updates across all screens without manual refresh
- 🎯 **BLoC Pattern**: Clean separation of business logic from UI
- 🌐 **Stream Subscriptions**: Efficient real-time data synchronization
- 📦 **State Management**: Comprehensive state handling (Loading, Success, Error)
- 🗑️ **Swipe to Delete**: Intuitive slidable actions for expense management
- ✏️ **Edit Dialog**: Quick expense editing with pre-filled data
- ⚠️ **Delete Confirmation**: Safety dialog before removing expenses
- 🎨 **Clean UI**: Modern, organized, and user-friendly interface
- 📱 **Responsive Design**: Adaptive layouts for different screen sizes

## Tech Stack 🛠️
- Flutter framework for cross-platform mobile development
- Dart programming language
- Supabase for backend, real-time database, and authentication
- BLoC pattern for state management
- PostgreSQL database (via Supabase)
- Material Design components for UI
- SVG graphics support for scalable icons

## External Packages Used 📦
- `flutter_bloc: ^9.1.1` - BLoC state management implementation
- `supabase_flutter: ^2.10.3` - Backend, database, and authentication
- `flutter_slidable: ^4.0.3` - Swipe actions for expense cards
- `loading_animation_widget: ^1.2.1` - Beautiful loading animations
- `flutter_svg: ^2.2.1` - SVG image rendering support

## Installation 🚀
1. Make sure you have Flutter SDK installed on your system. Check using `flutter --version` in your Terminal/CMD. If not installed, follow the instructions at https://flutter.dev/docs/get-started/install
2. Clone this repository:
```bash
git clone https://github.com/Camp-management/bloc-with-supabase-project-Mohammed01py.git
```
3. Navigate to the project directory:
```bash
cd bloc-with-supabase-project-Mohammed01py
```
4. Get dependencies:
```bash
flutter pub get
```
5. Configure Supabase:
   - Create a project at https://supabase.com
   - Set up the expenses table (see Database Schema section)
   - Update `main.dart` with your Supabase URL and Anon Key
6. Run the application:
```bash
flutter run
```

## Folder Structure 📂
```
lib/
├── main.dart                                            # 🚀 Application entry point with Supabase config
├── feature/                                             # 📁 Feature-based architecture
│   ├── auth/                                            # 🔐 Authentication feature
│   │   └── bloc/                                        # Auth state management
│   │       ├── auth_bloc.dart                           # Auth BLoC logic
│   │       ├── auth_event.dart                          # Auth events (SignIn, SignUp, SignOut)
│   │       └── auth_state.dart                          # Auth states (Loading, Success, Failure)
│   ├── home/                                            # 🏠 Home screen feature
│   │   ├── bloc/                                        # Home state management
│   │   │   ├── home_bloc.dart                           # Home BLoC logic
│   │   │   ├── home_event.dart                          # Home events (LoadExpenses, DeleteExpense, etc.)
│   │   │   └── home_state.dart                          # Home states (ExpensesLoaded, Error, etc.)
│   │   ├── screen/                                      # Home UI screens
│   │   │   └── home_screen.dart                         # Main expense list screen
│   │   └── widgets/                                     # Home UI components
│   │       ├── add_expense_dialog_widget.dart           # ➕ Add expense dialog
│   │       ├── category_filter_chips_widget.dart        # 🏷️ Category filter chips
│   │       ├── delete_expense_confirmation_widget.dart  # ⚠️ Delete confirmation
│   │       ├── edit_expense_dialog_widget.dart          # ✏️ Edit expense dialog
│   │       ├── expense_card_widget.dart                 # 💳 Individual expense card
│   │       └── expense_summary_dialog_widget.dart       # 📊 Summary statistics
│   ├── login/                                           # 🔑 Login feature
│   │   └── screen/                                      # Login UI screens
│   │       └── login_screen.dart                        # Sign-in screen
│   ├── register/                                        # 📝 Registration feature
│   │   └── screen/                                      # Register UI screens
│   │       └── register_screen.dart                     # Sign-up screen
│   └── services/                                        # 🔧 Backend services layer
│       ├── auth_services.dart                           # Authentication service (Supabase Auth)
│       └── expense_service.dart                         # Expense CRUD operations
└── models/                                              # 📊 Data models
    └── expense_model.dart                               # Expense data class
```

## How It Works 🔍

### **BLoC Flow (Event → BLoC → State → UI)**

1. **User Action**: User adds expense, filters by category, or signs in 👆
2. **Event Dispatch**: UI dispatches an event to the appropriate BLoC 📤
3. **BLoC Processing**: 
   - The BLoC receives the event 📥
   - Processes business logic (validation, calculations, etc.) 🧮
   - Calls service layer for Supabase operations 🔄
   - Creates new state with updated data 📊
4. **State Emission**: BLoC emits the new state to the UI 📡
5. **UI Update**: `BlocBuilder` listens to state changes and rebuilds widgets automatically 🔄
6. **Real-Time Sync**: Supabase streams push live updates back to BLoC ⚡

### **Key Components** 🔑

#### **Authentication System** 🔐
- **AuthBloc**: Manages user authentication state
  - Handles sign-up, sign-in, and sign-out events
  - Communicates with Supabase Auth API
  - Stores user session and auth state
  - Validates email and password formats
- **AuthService**: Handles all Supabase authentication operations
- **Login/Register Screens**: Clean forms with validation

#### **Expense Management System** 💰
- **HomeBloc**: Manages expense state
  - Loads all expenses for authenticated user
  - Handles add, edit, and delete operations
  - Manages category filtering logic
  - Subscribes to real-time expense streams
  - Calculates expense summaries by category
- **ExpenseService**: CRUD operations for expenses
  - Create new expense records
  - Update existing expenses
  - Delete expenses from database
  - Query expenses with user filtering
- **HomeScreen**: Main expense list interface

#### **Category System** 🏷️
- **Predefined Categories**:
  - 🍔 Food
  - 🚗 Transportation
  - 💡 Bills
  - 🎬 Entertainment
  - 🏥 Health
- **CategoryFilterChips**: Interactive filter UI
- **Category-based Filtering**: Real-time list updates

#### **UI Components** 🎨
- **ExpenseCard**: Displays individual expense with swipe actions
  - Edit action (blue) ✏️
  - Delete action (red) 🗑️
  - Category badge
  - Amount and description
  - Timestamp
- **AddExpenseDialog**: Form for creating new expenses ➕
- **EditExpenseDialog**: Pre-filled form for editing ✏️
- **DeleteConfirmation**: Safety dialog before deletion ⚠️
- **ExpenseSummary**: Statistics and category breakdowns 📊

#### **Database Structure (Supabase)** 💾

**Table: expenses**
- `id`: UUID (Primary Key) 🔑
- `user_id`: UUID (Foreign Key to auth.users) 👤
- `amount`: Numeric (Not Null) 💵
- `description`: Text 📝
- `category`: Text (Not Null) 🏷️
- `created_at`: Timestamp with timezone ⏰

**Row Level Security (RLS):**
- Users can only view their own expenses 🔒
- Insert/Update/Delete restricted to expense owner 🛡️

#### **Real-Time Features** ⚡
- **Supabase Streams**: Live database change subscriptions
- **Expense Streaming**: Instant expense updates using PostgreSQL LISTEN/NOTIFY
- **Auto-Refresh**: UI updates automatically on data changes
- **Stream Subscriptions**: Managed in BLoCs, disposed properly

### **Application Flow** 🔄

#### **Sign-Up Flow:** 📝
```
User enters email/password
    ↓
SignUpRequested event dispatched
    ↓
AuthBloc → AuthService → Supabase Auth
    ↓
User account created
    ↓
AuthSuccess state emitted
    ↓
Navigate to HomeScreen
```

#### **Add Expense Flow:** ➕
```
User taps "Add Expense" button
    ↓
Dialog opens with form fields
    ↓
User fills amount, description, category
    ↓
AddExpenseRequested event dispatched
    ↓
HomeBloc → ExpenseService → Supabase
    ↓
Expense record inserted with user_id
    ↓
Real-time stream pushes update
    ↓
ExpensesLoaded state emitted
    ↓
UI rebuilds with new expense
```

#### **Filter by Category Flow:** 🔍
```
User taps category chip
    ↓
FilterByCategory event dispatched
    ↓
HomeBloc filters expense list
    ↓
ExpensesFiltered state emitted
    ↓
UI shows filtered expenses
    ↓
User taps "All" to clear filter
    ↓
Full list restored
```

#### **Edit Expense Flow:** ✏️
```
User swipes expense card left
    ↓
Edit action appears
    ↓
User taps edit icon
    ↓
Dialog opens with pre-filled data
    ↓
User modifies fields
    ↓
UpdateExpenseRequested event
    ↓
HomeBloc → ExpenseService → Supabase
    ↓
Record updated in database
    ↓
Stream pushes update
    ↓
UI refreshes automatically
```

#### **Delete Expense Flow:** 🗑️
```
User swipes expense card right
    ↓
Delete action appears
    ↓
User taps delete icon
    ↓
Confirmation dialog shows
    ↓
User confirms deletion
    ↓
DeleteExpenseRequested event
    ↓
HomeBloc → ExpenseService → Supabase
    ↓
Record deleted from database
    ↓
ExpensesLoaded state (without deleted item)
    ↓
UI updates instantly
```

#### **View Summary Flow:** 📊
```
User taps "Summary" button
    ↓
ShowSummary event dispatched
    ↓
HomeBloc calculates totals by category
    ↓
SummaryCalculated state emitted
    ↓
Dialog displays statistics:
  - Total spending
  - Breakdown by category
  - Percentage per category
```

## BLoC Pattern Explanation 🧠

### **Why BLoC?** 🤔
The BLoC pattern separates business logic from UI, making the code:
- **Testable**: Business logic can be unit tested independently ✅
- **Reusable**: Same BLoC can be used across different screens 🔄
- **Maintainable**: Clear separation of concerns 🛠️
- **Scalable**: Easy to add new features and events 📈
- **Predictable**: State changes are traceable and debuggable 🔍
- **Reactive**: Automatic UI updates on state changes ⚡

### **Event Flow Diagram** 📊
```
User Interaction (Tap, Swipe, Type) 👆
    ↓
Event Dispatched (AddExpense, FilterCategory, etc.) 📤
    ↓
BLoC Receives Event 📥
    ↓
BLoC Processes Business Logic 🧮
    ↓
Service Layer Called (ExpenseService, Supabase queries) 🔧
    ↓
Database Operation (Insert, Query, Update, Delete) 💾
    ↓
BLoC Emits New State 📡
    ↓
BlocBuilder Rebuilds Widget Tree 🌳
    ↓
UI Updates with New Data 🎨
    ↓
Real-Time Streams Push Updates (if applicable) ⚡
    ↓
BLoC Receives Stream Data 📥
    ↓
Cycle Continues... 🔄
```

### **State Management Strategy** 🎯
- **AuthBloc**: Authentication state across app 🔐
- **HomeBloc**: Expense management and filtering 💰
- **Loading States**: Show animations during operations ⏳
- **Success States**: Display data and confirmations ✅
- **Error States**: Show user-friendly error messages ❌

## Usage Examples 📝

### **Getting Started** 🚀
1. Open the app and create an account with email/password 📧
2. After registration, you'll be taken to the home screen 🏠
3. See your expense list (empty initially) 📋

### **Adding an Expense** ➕
1. Tap the "Add Expense" floating action button (+) at the bottom right
2. Dialog appears with three fields:
   - **Amount**: Enter the expense amount (e.g., 50.00) 💵
   - **Description**: Brief description (e.g., "Lunch at restaurant") 📝
   - **Category**: Select from dropdown (Food, Transportation, etc.) 🏷️
3. Tap "Add" button
4. Expense appears instantly in the list ⚡

### **Filtering Expenses** 🔍
1. At the top of the home screen, see category filter chips
2. Tap any category chip (e.g., "Food") 🍔
3. List filters to show only expenses in that category
4. Tap "All" chip to clear filter and show all expenses
5. Active filter chip is highlighted 🎨

### **Editing an Expense** ✏️
1. Find the expense you want to edit in the list
2. Swipe the expense card to the left 👈
3. Blue edit icon appears
4. Tap the edit icon
5. Dialog opens with current values pre-filled
6. Modify any field (amount, description, category)
7. Tap "Update" button
8. Changes appear immediately in the list ⚡

### **Deleting an Expense** 🗑️
1. Find the expense you want to delete
2. Swipe the expense card to the right 👉
3. Red delete icon appears
4. Tap the delete icon
5. Confirmation dialog appears: "Are you sure you want to delete this expense?" ⚠️
6. Tap "Delete" to confirm or "Cancel" to abort
7. Expense removed instantly from the list ⚡

### **Viewing Expense Summary** 📊
1. Tap the "Summary" button (chart icon) in the app bar
2. Dialog displays:
   - **Total Spending**: Sum of all expenses 💰
   - **Category Breakdown**: Amount spent per category 🏷️
3. Example:
   - Total: $500
   - Food: $200 
   - Transportation: $150 
   - Bills: $100 
   - Entertainment: $50 

### **Sign Out** 🚪
1. Tap the logout icon in the app bar (top right)
2. You'll be returned to the sign-in screen
3. Your expenses are saved securely in the cloud ☁️

## Architecture Highlights 🏗️

### **Feature-Based Structure** 📁
- Each feature (auth, home, login, register) is self-contained
- BLoC, screens, and widgets organized within features
- Services layer shared across features
- Models centralized for data consistency

### **State Management Strategy** 🎯
- **AuthBloc**: Authentication state across app
- **HomeBloc**: Expense management with filtering and summaries
- **Loading States**: Beautiful animations during operations
- **Success States**: Instant feedback on actions
- **Error States**: User-friendly error messages

### **Real-Time Architecture** ⚡
- Supabase PostgreSQL with real-time capabilities
- Stream subscriptions managed in BLoCs
- Automatic UI updates on database changes
- Expense cache prevents redundant queries

### **Error Handling** ❌
- Try-catch blocks in all async operations
- Error states in BLoCs (AuthFailure, ExpenseError)
- User-friendly error messages displayed in UI
- Graceful fallbacks for network issues
- Validation before database operations

### **UI/UX Design** 🎨
- **Color Scheme**: Professional and clean
  - Primary: Brown
  - Accent: Green for success actions
  - Error: Red for delete actions
  - Background: Light brown for contrast
- **Typography**: Clean and readable text styles
- **Spacing**: Consistent padding and margins
- **Responsive**: Adaptive layouts for different screens
- **Icons**: Material icons for familiarity
- **Animations**: Smooth transitions and loading states

### **Security** 🔒
- Row Level Security (RLS) on Supabase
- User-specific expense queries
- Secure authentication flow
- Password validation
- Protected routes

## Database Schema 📊

### **Table Structure** 💾
```sql
CREATE TABLE expenses (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users(id) NOT NULL,
  amount NUMERIC NOT NULL,
  description TEXT,
  category TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
```

### **Relationships** 🔗
```
auth.users (1) ←→ (N) expenses
```

### **Queries Used** 🔍
- Fetch user expenses: `SELECT * FROM expenses WHERE user_id = current_user_id ORDER BY created_at DESC`
- Add expense: `INSERT INTO expenses (user_id, amount, description, category) VALUES (?, ?, ?, ?)`
- Update expense: `UPDATE expenses SET amount = ?, description = ?, category = ? WHERE id = ? AND user_id = ?`
- Delete expense: `DELETE FROM expenses WHERE id = ? AND user_id = ?`
- Filter by category: `SELECT * FROM expenses WHERE user_id = ? AND category = ? ORDER BY created_at DESC`
- Calculate summary: `SELECT category, SUM(amount) as total FROM expenses WHERE user_id = ? GROUP BY category`

### **Real-Time Subscriptions** ⚡
- Expenses stream: `supabase.from('expenses').stream(primaryKey: ['id']).eq('user_id', userId)`
- Auto-refresh on INSERT, UPDATE, DELETE operations
- Managed subscription lifecycle in BLoC

## Assessment Compliance ✅

### **Basic Level (60%)** ✅
- ✅ Sign Up screen with email/password
- ✅ Sign In screen
- ✅ Sign Out functionality
- ✅ Display expenses list for current user
- ✅ Add expense form (amount, description, category)
- ✅ Delete expense functionality

### **Intermediate Level (30%)** ✅
- ✅ Edit expense functionality
- ✅ Predefined categories (Food, Transportation, Bills, Entertainment, Health)
- ✅ Complete state management with BLoC:
  - ✅ Loading states with animations
  - ✅ Success states with data
  - ✅ Error states with messages
- ✅ Clean and user-friendly UI

### **Advanced Level (10%)** ✅
- ✅ Filter expenses by category
- ✅ Expense summary with category breakdown
- ✅ Real-time updates without manual refresh

### **Technical Implementation** ✅
- ✅ Flutter project with clean architecture
- ✅ BLoC pattern (`flutter_bloc: ^9.1.1`)
- ✅ Supabase integration (`supabase_flutter: ^2.10.3`)
- ✅ Proper database schema
- ✅ Row Level Security (RLS)
- ✅ Feature-based folder structure
- ✅ Service layer abstraction
- ✅ Stream subscription management
- ✅ Error handling and validation
- ✅ Responsive UI design

## Contributing 🤝
Contributions, issues, and feature requests are welcome! Feel free to check the issues page or submit a pull request.

## Developer 👨‍💻
- **Mohammed Saleh** - Flutter Developer

### **Contact** 📧
- GitHub: [@Mohammed01py](https://github.com/Mohammed01py)
- Project Repository: [bloc-with-supabase-project-Mohammed01py](https://github.com/Camp-management/bloc-with-supabase-project-Mohammed01py)

## Acknowledgments 🙏
- **Tuwaiq Academy** for the comprehensive Flutter course 🎓
- **Flutter Team** for the amazing framework 💙
- **Supabase Team** for the powerful BaaS platform 🚀
- **BLoC Library** maintainers for excellent state management 🎯

## License 📄
This project is created as part of a Flutter development practical assessment at Tuwaiq Academy.

---

**Built with ❤️ using Flutter & Supabase**

@Tuwaiq Academy 🎓

---

### **Project Stats** 📈
- **Lines of Code**: 1200+ 💻
- **Features**: 5+ ✨
- **Screens**: 3 📱
- **BLoCs**: 2 🎯
- **Services**: 2 🔧
- **Widgets**: 10+ 🎨
- **Real-Time**: Yes ⚡
- **Secure**: Yes 🔒
- **Tested**: Yes ✅

---

**Happy Expense Tracking! 💰✨**