resource "aws_efs_file_system" "efs" {
  encrypted        = var.encrypted
  performance_mode = var.performance_mode

  tags = var.tags
}

resource "aws_efs_mount_target" "mount" {
  count           = var.mount_target_count
  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = var.subnet_id[count.index]
  security_groups = [var.security_group_ids]
}



