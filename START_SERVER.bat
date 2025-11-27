@echo off
echo Starting local server on port 8080...
echo.
echo Open in browser:
echo   REALISTIC JEWELRY: http://127.0.0.1:8080/index-realistic.html
echo   Original version: http://127.0.0.1:8080/index.html
echo   Simple test: http://127.0.0.1:8080/test-simple.html
echo.
echo Press Ctrl+C to stop the server
echo.
py -3 -m http.server 8080
