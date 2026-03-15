# MiniTaskHub

## Mini TaskHub - Personal Task Tracker

A responsive, cross-platform personal task tracking application built with Flutter and Supabase. This app allows users to securely log in, manage their daily tasks, and seamlessly toggle between completed and ongoing items.

---

## ✨ Features

* **Authentication:** Secure Email/Password login and registration powered by Supabase Auth.
* **Task Management:** Create, read, update (mark as complete), and delete tasks (CRUD).
* **Responsive UI:** Clean, modern interface with a custom bottom sheet, swipe-to-delete functionality, and animated transitions.
* **State Management:** Fully reactive UI using the **BLoC (Business Logic Component)** pattern for clear separation of concerns.
* **Theming:** Custom Light and Dark mode toggle utilizing Material 3 design principles.

---

# 🚀 Setup Instructions

## Prerequisites

* Flutter SDK installed on your machine
* A Supabase account

---

## 1. Clone the Repository

```bash
git clone <your-github-repo-url>
cd taskhub
```

---

## 2. Install Dependencies

```bash
flutter pub get
```

---

## 3. Environment Variables

Create a file named `.env` in the root directory of the project (at the same level as `pubspec.yaml`). Add your Supabase credentials to this file:

```
SUPABASE_URL=your_project_url_here
SUPABASE_ANON_KEY=your_anon_key_here
```

**Note:** Ensure `.env` is listed in your `pubspec.yaml` under the `assets:` section so Flutter can bundle it.

---

## 4. Run the App

```bash
flutter run
```

---

# Supabase Setup Steps

To connect the app to your own Supabase backend, follow these steps.

---

## 1. Create a Project & Configure Auth

1. Create a new project in the Supabase Dashboard.
2. Go to **Project Settings → API** to get your **Project URL** and **Anon Public Key** for the `.env` file.
3. Go to **Authentication → Providers → Email**.
4. Toggle **Confirm Email** to **OFF** for easier testing.

---

## 2. Database Schema & Security

Go to the **SQL Editor** in your Supabase dashboard, paste the following query, and click **Run** to create the `tasks` table and configure Row Level Security (RLS).

```sql
-- 1. Create the tasks table
CREATE TABLE tasks (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) NOT NULL,
  title TEXT NOT NULL,
  is_completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 2. Turn on Row Level Security (RLS)
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;

-- 3. Create a policy so users can only see and manage their own tasks
CREATE POLICY "Users can manage their own tasks"
ON tasks
FOR ALL
USING (auth.uid() = user_id);
```

---

# Hot Reload vs Hot Restart

Flutter's development cycle relies heavily on two features, but they serve different purposes.

---

## Hot Reload

**What it does:**
Hot Reload injects updated source code files directly into the running Dart Virtual Machine (VM). It updates the UI to reflect code changes **without destroying the current app state**.

**When to use it:**

* Tweaking UI layouts
* Changing colors
* Adjusting padding
* Modifying simple logic inside a `build()` method

**Speed:**
Almost instant (sub-second).

---

## Hot Restart

**What it does:**
Hot Restart destroys the preserved state of your app and completely recompiles the code. It restarts the Dart VM from scratch, running the `main()` function again.

**When to use it:**

* Adding new assets (like `.env` files or images)
* Adding new packages to `pubspec.yaml`
* Modifying global variables
* Changing state management initializations

**Speed:**
Slightly slower than Hot Reload (usually 2–3 seconds).
