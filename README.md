# FitTrail

> Native Android fitness tracker built with Jetpack Compose for serious workout logging.

---

## Overview

FitTrail is a native Android app that helps users log workouts, track exercise progress over time, and stay consistent with their fitness goals. It supports custom exercise libraries, set/rep/weight logging, rest timers, and visual progression charts — all on-device with cloud backup.

---

## Problem

Many fitness apps are packed with social features and upsells that get in the way of simply logging a workout. Serious gym-goers want a fast, reliable, and private workout journal with solid charting and offline-first operations.

---

## Solution

FitTrail is intentionally minimal: log exercises, track your numbers, see progress. No social feed, no paywalled basics. Data lives locally in Room and optionally syncs to Firebase for backup and multi-device access.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Kotlin |
| UI | Jetpack Compose + Material 3 |
| Architecture | MVVM + Clean Architecture |
| DI | Hilt |
| Local DB | Room (SQLite) |
| Network | Retrofit 2 + OkHttp |
| Auth | Firebase Authentication (email + Google) |
| Cloud Backup | Firebase Firestore |
| Health Data | Health Connect API |
| Charts | Vico (Compose charts library) |
| Async | Kotlin Coroutines + Flow |
| Navigation | Compose Navigation |

---

## Features

**Core**
- Custom exercise library: add exercises with name, muscle group, equipment type, and optional notes
- Workout session builder: add exercises, log sets with reps and weight (or time for cardio)
- In-session rest timer with vibration alert
- Workout history with full drill-down per session
- Volume/1RM progression charts per exercise via Vico
- Body weight log and progression graph

**Backend & Infrastructure**
- Firebase Auth with email/password and Google OAuth; per-user data namespaced server-side
- Local Room database as the primary store: `workouts`, `exercises`, `sets`, `body_log` tables with full relational model
- Firebase Firestore cloud backup: user taps "Backup Now" and all Room data serializes and upserts to Firestore
- Cloud restore flow on new device install — pulls Firestore snapshot into local Room on first login
- Retrofit client for future API nutrition data integration (endpoint-ready, currently mocked)
- Health Connect integration: reads step count and active calories; writes completed workout duration

**Session UX**
- Drag-to-reorder exercises mid-session
- Superset grouping — mark two exercises as a pair
- Previous session numbers shown greyed beneath each set input for reference
- Session timer running in the status bar via a foreground Service

**Offline & Data**
- Full offline-first architecture: Room is the source of truth at all times
- Workouts logged without connectivity are backed up on next cloud sync
- Hilt provides scoped ViewModel dependencies for clean unit testing
- All database operations run on Dispatchers.IO via Coroutines

---

## Challenges

- Keeping the in-session rest timer alive accurately when the app is backgrounded without excessive battery drain
- Designing the Room schema to support both free-weight and bodyweight and cardio exercises in one unified model
- Reconciling conflicts when Firestore backup contains a newer session than local Room on a restored device

---

## Screenshots

_Dashboard · Active Session · Exercise History · Charts_
