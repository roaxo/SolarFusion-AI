# solarfusion

SolarFusion is a cross-platform Flutter application that connects homeowners 
and engineers in a solar panel installation workflow.

Features:
- Authentication — sign up, sign in, OTP verification, password reset, 
  Google/LinkedIn social login, and persistent sessions via JWT
- Panel Requests — submit installation requests with property details 
  and map-picked coordinates (OpenStreetMap + Nominatim)
- Request Management — paginated pending/history tabs with infinite scroll, 
  approve/reject actions with reason input
- Panel Management — view, update, and soft-delete installed solar panels
- Profile — update personal info and profile photo
- Role-aware UI — different card layouts and actions based on user role

Tech stack:
- Flutter + Dart
- GetX (state management, routing, dependency injection)
- Dio (HTTP client with JWT interceptor)
- flutter_map + latlong2 (map picker, OpenStreetMap tiles)
- SharedPreferences (persistent login)
- Material 3 with custom EnergyColors theme extension
