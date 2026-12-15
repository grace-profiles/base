description('Runs the Grace interactive console') {
    usage 'grace console'
    flag name: 'help', aliases: '-h', type: 'boolean', description: "Print the options and usage", required: false
    flag name: 'verbose', type: 'boolean', description: 'Show verbose output', required: false
    flag name: 'env', aliases: '-e', type: 'string', description: 'The environment to run in (e.g. test / dev / prod).', banner: 'ENV', required: false
    flag name: 'debug-jvm', type: 'boolean', description: 'Starts the JVM in debug mode allowing attachment of a remote debugger', required: false
}

// configure environment if it is not specified
if (!commandLine.isEnvironmentSet()) {
    String env = commandLine.optionValue('env') ?: commandLine.optionValue('e') ?: 'dev'
    System.setProperty('grails.env', env)
}
else {
    System.setProperty('grails.env', commandLine.environment)
}

def isIm = org.grails.cli.GrailsCli.isInteractiveModeActive()
if (isIm) {
    System.setProperty('org.gradle.console', 'plain')
}

def arguments = []

def con = getConsole()
if (!(flag('verbose') || con.verbose)) {
    arguments << '--quiet'
}

arguments.addAll commandLine.remainingArgs

def g = isIm ? gradle.async : gradle
con.updateStatus 'Running console...'

if (flag('debug-jvm')) {
    g.'console --debug-jvm'(*arguments)
}
else {
    g.'console'(*arguments)
}
