class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                                      \
                                 --enable-shared                                     \
                                 #{option(name: "Nasm") ? "enable-asm" : "--disable-asm"}  \
                                 --disable-cli",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
