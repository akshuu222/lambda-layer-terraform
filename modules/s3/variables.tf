variable "bucket_name" {
  type        = string
  description = "Name of the bucket (required)."
  validation {
    condition     = length(var.bucket_name) > 0
    error_message = "bucket name must not be empty."
  }
}
