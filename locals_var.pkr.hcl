locals {
  nvidia_driver_metapackage_name = join(" ", [for item in var.nvidia_driver_metapackage_prefix : "${item}-${var.nvidia_driver_branch}" ])
  nvidia_tool_metapackage_name = join(" ", [for item in var.nvidia_tool_metapackage_prefix : "${item}-${var.nvidia_driver_branch}" ])
}
