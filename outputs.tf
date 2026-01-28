output "master" {
  value = module.k8s_cluster.master.nodes
}

output "worker" {
  value = module.k8s_cluster.worker.nodes
}
