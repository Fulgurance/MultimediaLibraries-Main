class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --disable-gtk   \
                                 --disable-gtk3  \
                                 --disable-oss",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "docdir=/usr/share/doc/libcanberra-0.30 DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
