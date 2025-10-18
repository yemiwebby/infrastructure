terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

 "aws" ">provider "aws" {
  region = var.aws_region
}

"aws_s3_bucket"">resource "aws_s3_bucket" "app_storage" {
  bucket = "${var.project_name}-storage-${random_id.bucket_suffix.hex}"
}

"random_id"">resource "random_id" "bucket_suffix" {
  byte_length = 4
}

 "aws_region" ">variable "aws_region" {
  description = "AWS region for resources"
  default     = "us-east-1"
}

 "project_name" ">variable "project_name" {
  description = "Name of the project"
  default     = "access-control-demo"
}