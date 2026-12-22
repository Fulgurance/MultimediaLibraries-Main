class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr                                \
                                    -DCMAKE_BUILD_TYPE=Release                                  \
                                    -DEXIV2_ENABLE_VIDEO=yes                                    \
                                    -DEXIV2_ENABLE_WEBREADY=yes                                 \
                                    -DEXIV2_ENABLE_CURL=#{option(name: "Curl") ? "yes" : "no"}        \
                                    -DEXIV2_ENABLE_INIH=#{option(name: "Inih") ? "yes" : "no"}        \
                                    -DEXIV2_ENABLE_BROTLI=#{option(name: "Brotli") ? "yes" : "no"}    \
                                    -DEXIV2_BUILD_SAMPLES=no                                    \
                                    -G \"Unix Makefiles\"                                       \
                                    ..",
                        path:       buildPath)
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
