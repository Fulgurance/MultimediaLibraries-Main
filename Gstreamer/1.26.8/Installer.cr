class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup                                                                      \
                                    --reconfigure                                                               \
                                    #{@buildDirectoryNames["MainBuild"]}                                        \
                                    --prefix=/usr                                                               \
                                    --buildtype=release                                                         \
                                    --wrap-mode=nodownload                                                      \
                                    -Dbase=#{option(name: "Base") ? "enabled" : "disabled"}                           \
                                    -Dgood=#{option(name: "Good") ? "enabled" : "disabled"}                           \
                                    -Dbad=#{option(name: "Bad") ? "enabled" : "disabled"}                             \
                                    -Dugly=#{option(name: "Ugly") ? "enabled" : "disabled"}                           \
                                    -Dintrospection=#{option(name: "Gobject-Introspection") ? "enabled" : "disabled"} \
                                    -Dtests=disabled                                                            \
                                    -Dgpl=enabled",
                        path:       sourcePath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
