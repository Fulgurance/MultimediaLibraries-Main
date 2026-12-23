class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --disable-static",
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

        createDirectory(path: "#{stagedPath}usr/share/doc/libvorbis-1.3.7")

        copyFile(   path: "#{buildPath}doc/Vorbis*",
                    targetPath: "#{stagedPath}usr/share/doc/libvorbis-1.3.7")
    end

end
