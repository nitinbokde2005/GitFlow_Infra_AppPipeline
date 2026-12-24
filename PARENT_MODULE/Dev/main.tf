module "resourcegroup" {
  source = "../../CHILD_MODULE/azure_resourcegroup"
  rg     = var.rg
}

module "vnet" {
  source     = "../../CHILD_MODULE/azure_vnet"
  depends_on = [module.resourcegroup]
  vnet       = var.vnet

}

module "subnet" {

  source     = "../../CHILD_MODULE/azure_subnet"
  depends_on = [module.vnet]
  subnet     = var.subnet

}

module "nic" {

  source     = "../../CHILD_MODULE/azure_nic"
  depends_on = [module.subnet, module.publicip]
  nic        = var.nic

}

module "publicip" {

  source     = "../../CHILD_MODULE/azure_publicip"
  depends_on = [module.resourcegroup]
  publicip   = var.publicip

}

module "nsg" {

  source     = "../../CHILD_MODULE/azure_nsg"
  depends_on = [module.nic]
  nsg        = var.nsg

}

module "VM" {

  source     = "../../CHILD_MODULE/azure_VM"
  depends_on = [module.nic]
  VM         = var.VM

}