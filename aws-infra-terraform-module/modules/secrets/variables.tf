variable "secret_name" {
  description = "Name of the secret"
  type        = string
}
variable "description" {
  description = "Secret description"
  type        = string
  default     = "aws secrets"
}
variable "recovery_window_days" {
  description = "Days before secret is permanently deleted"
  type        = number
  default     = 7
}
variable "secret_values" {
  description = "Key-value map stored in the secret"
  type        = map(string)
  sensitive   = true
}
variable "tags" {
  description = "Common tags"
  type        = map(string)
}
