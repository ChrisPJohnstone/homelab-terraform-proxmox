# renovate: datasource=deb depName=postgresql registryUrl=https://deb.debian.org/debian?suite=trixie&components=main&binaryArch=amd64
postgresql_version = "17"

# This is the version at cluster creation. Changing this value would trigger
# recreate on the VM's thus deleting everything in your cluster.
#
# The `talos_version` variable will trigger in place upgrades when changed
talos_version_creation = "1.14.7"

# renovate: datasource=github-releases depName=siderolabs/talos
talos_version = "1.14.8"
