# This page contains all the architecture diagrams.

---




### Architecture Overview

![Basic Architecture](images/Basic&#32;Architecture.jpg)

#### The architecture is divided into basic 2 layers.
- Client
  - Client provides UI to end users.
  - Client has webapp and mobile app.
  - The webapp is developed using Angular.
  - Mobile app current;y is for Android.

- Backend
  - Backend server provides web services to client and access to database.
  - Web services are restful, developed using spring boot microservices.
  - Database is developed in MySQL.


---


### 1. Web Service Layer


#### Component Overview
![](images/WebService&#32;Component&#32;Diagram.jpg)


#### User Module Component Overview
![](images/WebService&#32;Component&#32;Diagram&#32;User&#32;Modules.jpg)


#### Security Component Overview
![](images/WebService&#32;Component&#32;Diagram&#32;Security.jpg)


#### Service Management Component Overview
![](images/WebService&#32;Component&#32;Diagram&#32;Service&#32;Manager.jpg)



### 2. Database Schema
This is the initial schema for billing module support. 


**v0.1**
[Download](assets/v0.1.sql) ver 0.1 script. 
![v0.1](images/v0.1.png)


**v0.2**
[Download](assets/v0.2.sql) ver 0.2 script.

[Download](assets/v0.2.mwb) ver 0.2 Model.

**Upgrade to v0.2**
[Download](assets/v0.1-v0.2-update-script) database version update script. Updates v0.1 to v0.2.

**Upgrade to v0.2.1**
[Download](assets/v0.2-v0.2.1-update-script) database version update script. Updates v0.2 to v0.2.1.


**v0.3**
[Download](assets/v0.3.sql) ver 0.3 script.

[Download](assets/v0.3.mwb) ver 0.3 Model.

**Upgrade to v0.3**
[Download](assets/v0.2.1-v0.3-update-script.sql) database version update script. Updates v0.2.1 to v0.3. Please execute previous update scripts as per your version.


**Upgrade to v0.3.1**
[Download](assets/v0.3-0.3.1-update-script.sql) database version update script. Updates v0.3 to v0.3.1


**v0.4**

[Download](assets/v0.4.sql) ver 0.4 script.

[Download](assets/v0.4.mwb) ver 0.4 Model.

**Upgrade to v0.4**

[Download](assets/v0.3.1-v0.4-update-script.sql) database version update script. This script updates version v0.3.1 to v0.4. In this version, previous mapping betweem BillHasService and SalonSerivce has been removed. New Table Staffinfo_has_Role has been added for staff and role many-to-many mapping.

**Upgrade to v0.4.1**

[Download](assets/v0.4-v0.4.1-update-script.sql) upgrade script for v0.4 to v0.4.1

[Download](assets/v0.4.1.mwb) ver 0.4.1. Model

[Download](assets/v0.4.1.sql) ver 0.4.1 Script



**Updgrade to v0.4.2**

[Download](assets/v0.4.1-v0.4.2-update-script.sql) upgrade script for v0.4.1 to v0.4.2

[Download](assets/v0.4.2.mwb) ver 0.4.2. Model

[Download](assets/v0.4.2.sql) ver 0.4.2 Script




**Current Schema: v0.4.2**

![v0.2](images/v0.4.2.png) 



### 3. Sequence Diagrams

**Create Bill**

![bill-seq](images/CreateBill-Seq.jpg)