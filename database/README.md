\# Database Migration Artifact



\## employee\_directory\_dump.sql



This dummy SQL dump contains the synthetic source dataset used for the AWS database migration project.



\### Contents



\- Employee records

\- Department records

\- Database schema and table definitions



\### Purpose



The SQL dump simulates an existing application database that needs to be migrated to a newly provisioned MySQL database server.



\### Migration Workflow



1\. Transfer the SQL dump from the local workstation to the target database server.

2\. Create the target database, if it does not already exist.

3\. Import the SQL dump into MySQL.

4\. Configure database access for the WordPress application.

5\. Validate database connectivity and application queries.



Step 1: Transfer the SQL Dump to the Web Server



From Windows PowerShell, transfer the SQL dump to the public web server:



scp -i "C:\\Users\\Ebow\\Downloads\\employee\_directory\_dump.sql" `

ubuntu@<WEB\_SERVER\_PUBLIC\_IP>:/home/ubuntu/



Step 2: Transfer the SQL Dump to the Private Database Server



SSH into the web server:



ssh -i ubuntu@<WEB\_SERVER\_PUBLIC\_IP>



From the web server, transfer the dump to the database server using its private IP:



scp -i 

/home/ubuntu/employee\_directory\_dump.sql \\

ubuntu@<DB\_SERVER\_PRIVATE\_IP>:/home/ubuntu/



The database server is accessed over the VPC's private network. SSH access must be permitted from the web server's security group.



Step 3: Import the SQL Dump



On the database server:



mysql -u root -p employee\_directory < /home/ubuntu/employee\_directory\_dump.sql



Step 4: Validate the Migration



Connect to MySQL:



mysql -u root -p



Run:



USE employee\_directory;

SHOW TABLES;

SELECT \* FROM employees;

SELECT \* FROM departments;



Data Classification



Synthetic demonstration data only. No production employee records, passwords, or database credentials are included.

