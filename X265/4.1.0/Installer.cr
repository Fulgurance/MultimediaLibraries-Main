class Target < ISM::Software

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr        \
                                    -DCMAKE_BUILD_TYPE=Release          \
                                    -DCMAKE_POLICY_VERSION_MINIMUM=3.5  \
                                    -DBUILD_TESTING=OFF                 \
                                    -DENABLE_LIBNUMA=OFF                \
                                    -W no-dev",
                        path:       "#{inSourceBuildPath}/source")
    end

    def build
        super

        runMakeCommand(path: "#{inSourceBuildPath}/source")
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       "#{inSourceBuildPath}/source")
    end

end
