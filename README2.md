# DevOps Lab — Commands, Setup & Verification Guide

This guide contains the detailed command references used during the setup of the DevOps pipeline, along with simple steps to start, verify, and run the pipeline on exam day.

---

## 📋 1. Prerequisites & Version Check Commands
Run these commands to verify that the environment is set up and configured correctly:

```cmd
:: Check the Java version (Jenkins requires JDK 17, 21, or 25)
java -version

:: Check the Apache Maven version (used to build the project)
mvn -version

:: Check the Git version (used to push source code to GitHub)
git --version
```

---

## 📁 2. Tomcat Folder Structure Adjustment
To align Tomcat with the manual's folder paths (`C:\Tomcat9\bin` and `C:\Tomcat9\conf`), the nested files were moved up. 

**Powershell Commands Used:**
```powershell
# Move nested files from extraction folder to root C:\Tomcat9
Move-Item -Path "C:\Tomcat9\apache-tomcat-9.0.118\*" -Destination "C:\Tomcat9\"

# Delete the empty extraction folder
Remove-Item -Path "C:\Tomcat9\apache-tomcat-9.0.118" -Force
```

---

## 🚀 3. How to Start the Services

### Start Apache Tomcat 9
Tomcat is the web application server that hosts the compiled web application.
* **Manual execution (keeps Tomcat running in foreground)**:
  Open **File Explorer**, go to `C:\Tomcat9\bin`, and double-click **`startup.bat`**.
  *Keep the command prompt window open. Closing it stops the server.*
* **Command Line execution (using PowerShell)**:
  ```powershell
  # Starts Tomcat 9 in the current terminal window
  C:\Tomcat9\bin\catalina.bat run
  ```

### Start Jenkins
Jenkins is the automation controller. It runs as a Windows Service on port `8081`.
```cmd
:: Run in Command Prompt / PowerShell as Administrator to start the service
net start Jenkins
```

---

## 🏗️ 4. Build, Build Trigger, and Git Commands

### Project Build (Local compilation test)
```cmd
:: Compiles the project and outputs a target/myapp.war file
mvn clean install
```

### Git Repository Synchronization
```cmd
:: Initialize a local Git repository
git init

:: Stage and commit all changes
git add .
git commit -m "DevOps Lab CI/CD pipeline setup"

:: Set up remote origin and push changes
git remote add origin https://github.com/reshekareddypatlolla/myapp.git
git push -u origin main
```

### Triggering Jenkins Build Programmatically
You can trigger a build in Jenkins via PowerShell by retrieving the CSRF Crumb and requesting a build trigger:
```powershell
# 1. Fetch CSRF Crumb
$crumb = Invoke-RestMethod -Uri "http://localhost:8081/crumbIssuer/api/json" -SessionVariable session

# 2. Trigger Jenkins Job Build
Invoke-RestMethod -Method Post -Uri "http://localhost:8081/job/myapp/build" -Headers @{ $crumb.crumbRequestField = $crumb.crumb } -WebSession $session
```

---

## 🔬 5. How to See and Verify the Result

### Step 1: Open Services in Browser
* **Tomcat Web Console**: [http://localhost:8080](http://localhost:8080)
* **Jenkins Automation Portal**: [http://localhost:8081](http://localhost:8081)

### Step 2: Build the project
1. Log into **Jenkins** ([http://localhost:8081](http://localhost:8081)).
2. Click on the **`myapp`** job.
3. Click **Build Now** on the left panel.
4. Go to **Console Output** to verify the logs show a `Finished: SUCCESS` message.

### Step 3: Verify Deployment
Run this curl check in your terminal or open the URL in your browser:
```cmd
curl.exe -i http://localhost:8080/myapp/
```

**Expected Response Output:**
```html
HTTP/1.1 200 
Content-Type: text/html;charset=ISO-8859-1
Content-Length: 57

<html>
<body>
<h2>Hello World!</h2>
</body>
</html>
```
This confirms that Tomcat is successfully hosting the app built and deployed by Jenkins!
