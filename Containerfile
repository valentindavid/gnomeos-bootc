# Built from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/tree/alatiera/add-kernel-to-image
FROM ghcr.io/alatiera/gnomeos-custom/gnomeos-core:nightly

RUN rm -rf /usr/share/doc /usr/libexec/gcc

RUN systemd-sysusers

RUN mkdir -p /boot

RUN rm -rf /usr/include /usr/debug

# Necessary for `bootc install`
RUN mkdir -p /usr/lib/ostree && \
    printf "[composefs]\nenabled = yes\n[sysroot]\nreadonly = true\n" | \
    tee "/usr/lib/ostree/prepare-root.conf"

RUN sed -i 's|^HOME=.*|HOME=/var/home|' "/etc/default/useradd"

# Also make sure to create a root password by doing `init=/sbin/bash` or setting this on the containerfile when building locally.
# RUN echo 'root:HASH_THAT_YOU_WANT:20311:0:99999:7:::' | tee /etc/shadow

RUN bootc container lint || true
