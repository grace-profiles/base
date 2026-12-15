import org.grails.io.support.*

description('Stops the running Grace application') {
    usage 'grace stop-app'
    synonyms 'stop'
    flag name: 'host', type: 'string', description: 'Specifies the host the Grace application is bound to', banner: 'HOST', required: false
    flag name: 'port', type: 'integer', description: 'Specifies the port which the Grace application is running on (defaults to 8080 or 8443 for HTTPS)', banner: 'PORT', required: false
}

System.setProperty('run-app.running', 'false')

Integer port = flag('port')?.toInteger() ?: config.getProperty('server.port', Integer) ?: 8080
String host = flag('host') ?: config.getProperty('server.address', String) ?: 'localhost'
String contextPath = config.getProperty('server.context-path') ?: config.getProperty('server.contextPath') ?: ''
String managementPath = config.getProperty('management.endpoints.web.base-path') ?: config.getProperty('management.endpoints.web.basePath') ?: '/actuator'

console.updateStatus 'Shutting down application...'

def url = new URL("http://$host:${port}${contextPath}${managementPath}/shutdown")
try {
    def connection = url.openConnection()
    connection.setRequestMethod('POST')
    connection.doOutput = true
    connection.connect()
    console.updateStatus connection.content.text
    while (isServerAvailable(host, port)) {
        sleep 100
    }
    console.updateStatus 'Application shutdown.'
    return true
}
catch (java.net.ConnectException e) {
    console.error 'Application not running.', e
    return true
}
catch (java.io.FileNotFoundException ignored) {
    console.info '''# Please check that '/shutdown' endpoint enabled in 'app/conf/application.yml'
management:
    endpoint:
        shutdown:
            enabled: true

'''
    return true
}
catch (Exception e) {
    console.error 'Application shutdown error: ', e
    return true
}
