# DevOps Lab Setup & CI/CD Pipeline

This project contains the complete automated DevOps pipeline setup for a Java Maven web application (`myapp`) deployed automatically to an Apache Tomcat 9 web server via Jenkins.

---

## 📋 What was Done

We have configured and integrated the following DevOps workflow components:

1. **Java & Maven Web App (`myapp`)**:
   - Created the Java web application framework using Maven (`maven-archetype-webapp`).
   - Configured [pom.xml](file:///c:/Users/Rishika%20Reddy/OneDrive/Desktop/DevOps/pom.xml) and pushed the code to the [reshekareddypatlolla/myapp](https://github.com/reshekareddypatlolla/myapp) repository on GitHub.
   
2. **Apache Tomcat 9 Integration**:
   - Configured Tomcat's manager script roles to allow automated remote deployments.
   - Configured Tomcat user credentials (`deployer` / `deployer123`).
   - Verified Tomcat runs successfully on port `8080`.

3. **Jenkins Automation (CI/CD)**:
   - Configured Jenkins to run on port `8081`.
   - Bypassed security temporarily to configure configurations without credential lockouts.
   - Registered the GitHub repository connection in Jenkins.
   - Saved Tomcat deployment credentials securely inside the Jenkins credential manager.
   - Set up the **Freestyle Build Job** (`myapp`):
     - **Build Phase**: Pulls from GitHub (`main` branch) and executes `clean install` using Maven.
     - **Post-Build Phase**: Automatically transfers and redeploys the compiled WAR file (`myapp.war`) to the Tomcat server.

---

## 🔑 Port & Credential Reference

| Service | Address / URL | Username | Password |
| :--- | :--- | :--- | :--- |
| **Apache Tomcat** | [http://localhost:8080](http://localhost:8080) | `admin` | `admin` |
| **Tomcat Deployer API** | [http://localhost:8080/manager/text](http://localhost:8080/manager/text) | `deployer` | `deployer123` |
| **Jenkins Console** | [http://localhost:8081](http://localhost:8081) | *(No Login Required)* | *(None / Security Bypassed)* |
| **Deployed Web Application** | [http://localhost:8080/myapp](http://localhost:8080/myapp) | - | - |

---

## 🚀 How to Use the Pipeline

Follow these simple steps on exam day to run and demonstrate the pipeline to faculty:

### Step 1: Start Apache Tomcat
Open an **Administrator Command Prompt** and start the Tomcat service:
```cmd
net start Tomcat9
```
*Note: To stop Tomcat later, run `net stop Tomcat9`.*

### Step 2: Trigger the Build in Jenkins
1. Open Jenkins in your browser at [http://localhost:8081](http://localhost:8081).
2. Click on the **myapp** job.
3. Click **Build Now** on the left menu.
4. Watch the progress under **Build History** on the bottom-left. You can click on the build number (e.g., `#4`) and select **Console Output** to monitor compilation and deployment logs in real-time.

### Step 3: Verify Deployed App
Once Jenkins shows a **green checkmark** indicating build completion success, open your browser and navigate to:
[http://localhost:8080/myapp](http://localhost:8080/myapp)

You should see the message:
> **Hello World!**

This confirms your code change on GitHub has successfully built and deployed automatically!
