output "object_key" {
    value = aws_s3_object.challenge.key

}
output "object_bucket" {
    value = aws_s3_object.challenge.bucket
}
output "mouhib_subnet_id" {
  value = aws_subnet.mouhib_subnet.id
}

output "adam_sg_id" {
  value = aws_security_group.adam_sg.id
}
