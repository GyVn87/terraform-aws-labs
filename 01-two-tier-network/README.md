# Lab: Provision a Two-Tier Network (App Server & Database)

## Objectives
- Provision a VPC (`10.10.0.0/16`) with: 
    - For the app server:           1 public subnet
    - For the database instance:    2 private subnets (satisfies RDS DB subnet group multi-AZ requirement)
- Create two security groups with cross-referenced rules 
    - **App server SG:**:
        - Inbound: Allow TCP `443` (HTTPS) from `0.0.0.0/0`.
        - Outbound: Allow TCP `443` (HTTPS) to `0.0.0.0/0`.
        - Outbound: Allow DB port (TCP `5432`) to the database security group.
    - **Database SG:**
        - Inbound: Allow DB port (TCP `5432`) from the app server security group.