resource "aws_codecatalyst_project" "codecatalyst_projects" {
  for_each = var.codecatalyst_projects

  display_name = each.value.display_name
  space_name   = each.value.space_name
  description  = each.value.description
  region       = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

