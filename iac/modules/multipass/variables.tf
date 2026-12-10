variable "control_plane" {
  description = "Control Plane instances configuration"
  type = map(object({
    name   = string
    image  = optional(string, "24.04")
    cpus   = optional(number, 2)
    memory = optional(string, "2GiB")
    disk   = optional(string, "10GiB")
    zone   = optional(string, "zone3")
  }))
}

variable "workers" {
  description = "Worker instances configuration"
  type = map(object({
    name   = string
    image  = optional(string, "24.04")
    cpus   = optional(number, 2)
    memory = optional(string, "4GiB")
    disk   = optional(string, "10GiB")
    zone   = optional(string, "zone3")
  }))
}