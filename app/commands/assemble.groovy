description('Creates a JAR or WAR archive for production deployment') {
    usage 'grace [ENV] assemble'
    synonyms 'war', 'package'
    flag name: 'clean', type: 'boolean', description: "Execute 'clean' prior to creating WAR", required: false
    flag name: 'env', aliases: '-e', type: 'string', description: "The environment to run 'assemble' in (e.g. test / dev / prod), default: prod", banner: 'ENV', required: false
}

// configure environment to production if it is not specified
if (!commandLine.isEnvironmentSet()) {
    String env = commandLine.optionValue('env') ?: commandLine.optionValue('e') ?: 'dev'
    System.setProperty('grails.env', env)
}
else {
    System.setProperty('grails.env', commandLine.environment)
}

grails.util.Environment.reset()

def arguments = []
commandLine.systemProperties.each { key, value ->
    arguments << "-D${key}=$value".toString()
}

gradle.'assemble'(*arguments)

buildPath = projectPath("${buildDir}/libs")
addStatus "Built application to $buildPath using environment: ${grails.util.Environment.current.name}"
