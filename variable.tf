variable "vpc_config" {
    description = "to get the cidr and name of vpc from user"
  type = object({
    cidr_block = string
    name = string
  })
  validation {
    condition = can(cidrnetmask(var.vpc_config.cidr_block))
    error_message = "invalid CIDR format ${var.vpc_config.cidr_block}"
  }
}


variable "subnet_config" {
  #get the cidr and azs for the subnet
  
  type = map(object({
    cidr_block = string
    az = string
    public = optional(bool, false)
  }))
  validation {
    condition = alltrue([for config in var.subnet_config: can(cidrnetmask(config.cidr_block))])
    error_message = "invalid CIDR format ${var.vpc_config.cidr_block}"
  }
}