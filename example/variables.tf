variable "location" {
  default     = {}
  description = "Region"
  type        = map(any)
}

variable "common_tags" {
  description = "common tags for all the resouces as per Annalect's tagging strategy"
  type        = map(any)
  default     = {}
}
