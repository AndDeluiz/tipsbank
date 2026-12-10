resource "multipass_instance" "cplane" {
  for_each = var.control_plane
  name     = var.control_plane[each.key].name
  image    = var.control_plane[each.key].image
  cpus     = var.control_plane[each.key].cpus
  memory   = var.control_plane[each.key].memory
  disk     = var.control_plane[each.key].disk
  zone     = var.control_plane[each.key].zone
}

resource "multipass_instance" "workers" {
  for_each = var.workers
  name     = var.workers[each.key].name
  image    = var.workers[each.key].image
  cpus     = var.workers[each.key].cpus
  memory   = var.workers[each.key].memory
  disk     = var.workers[each.key].disk
  zone     = var.workers[each.key].zone
}