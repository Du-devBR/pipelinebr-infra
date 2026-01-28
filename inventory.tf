locals {
  masters = [
    for node in module.k8s_cluster.master.nodes :
    node if can(regex("master", lower(node.name)))
  ]

  workers = [
    for node in module.k8s_cluster.worker.nodes :
    node if can(regex("worker", lower(node.name)))
  ]

  rendered_inventory = templatefile(
    "${path.root}/templates/hosts.ini.tmpl",
    {
      masters = local.masters
      workers = local.workers
    }
  )
}


resource "local_file" "generate_inventory" {
  filename = "${path.root}/../ansible/inventories/lab/hosts.ini"
  content  = local.rendered_inventory
  depends_on = [module.k8s_cluster]
}
