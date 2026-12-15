description('Runs the Grace interactive shell') {
    usage 'grace shell'
    synonyms 'sh'
    flag name: 'help', aliases: '-h', type: 'boolean', description: "Print the options and usage", required: false
    flag name: 'verbose', type: 'boolean', description: 'Show verbose output', required: false
    flag name: 'env', aliases: '-e', type: 'string', description: 'The environment to run in (e.g. test / dev / prod).', banner: 'ENV', required: false
}

// configure environment if it is not specified
if (!commandLine.isEnvironmentSet()) {
    String env = commandLine.optionValue('env') ?: commandLine.optionValue('e') ?: 'dev'
    System.setProperty('grails.env', env)
}
else {
    System.setProperty('grails.env', commandLine.environment)
}

System.setProperty('org.gradle.console', 'plain')

def arguments = []

if (!(flag('verbose') || console.verbose)) {
    arguments << '-q' << '--console=plain'
}

gradle.'shell'(*arguments)

return true
