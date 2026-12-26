$ErrorActionPreference = 'Stop'
$kubeconfig = Join-Path $PSScriptRoot '../../plutarch-config/bootstrap/talos-config/kubeconfig'
kubectl --kubeconfig $kubeconfig -n headlamp create token headlamp-viewer --duration=8h
if ($LASTEXITCODE -ne 0) { throw 'Could not create a Headlamp token.' }
