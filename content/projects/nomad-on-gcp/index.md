+++
date = 2024-06-04T08:00:00+01:00
title = "Nomad on GCP"
tags = ["Open Source", "Terraform", "Google Cloud Platform"]
+++

[Nomad on GCP](https://github.com/ChrisTerBeke/nomad-on-gcp) is a Terraform reference implementation of HashiCorp Nomad on Google Cloud Platform.

Nomad servers and clients run in Managed Instance Groups with auto-healing using HTTP health checks, on VPC networking with private IP addresses. Cloud Firewall restricts access to and from the nodes. Persistent volumes use Compute Engine Persistent Disks (CSI GCE PD) and Cloud Storage (CSI Fuse). The Nomad UI is reached through a Global Load Balancer with Identity-Aware Proxy, and workload services through a Global Load Balancer with Traefik for ingress and routing. Cloud Init provisions Nomad and plugins like CNI, workloads use Workload Identity Federation, and an Open Telemetry collector with Cloud Monitoring is used for autoscaling of clients.
