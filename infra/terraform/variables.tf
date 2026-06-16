variable "aws_region" {
  description = "AWS region for TASQ shared infrastructure."
  type        = string
  default     = "us-east-1"
}

variable "artifact_bucket_name" {
  description = "Globally unique S3 bucket for TASQ run artifacts, logs, and review assets."
  type        = string
}
