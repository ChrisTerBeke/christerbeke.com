+++
date = 2024-06-04T08:00:00+01:00
title = "Nomad on GCP"
tags = ["Open Source", "Terraform", "Google Cloud Platform"]
+++

[Nomad on GCP](https://github.com/ChrisTerBeke/nomad-on-gcp) is a Terraform reference implementation of HashiCorp Nomad on Google Cloud Platform.

Nomad servers and clients run in Managed Instance Groups, with auto-healing based on HTTP health checks. Every node has a private IP address on a VPC, and Cloud Firewall restricts traffic to and from those nodes.

Persistent volumes are provided in two ways: Compute Engine Persistent Disks through CSI GCE PD, and Cloud Storage through CSI Fuse.

The Nomad UI is reached through a Global Load Balancer with Identity-Aware Proxy. Workload services are reached through a Global Load Balancer, with Traefik handling ingress and routing.

Cloud Init provisions Nomad and plugins such as CNI. Workloads use Workload Identity Federation. An OpenTelemetry collector and Cloud Monitoring are used to autoscale the clients.
