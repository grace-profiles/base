hibernate:
    dialect: <% if (options['database'] == 'h2') { %>org.hibernate.dialect.H2Dialect<% } else if (options['database'] == 'mariadb') { %>org.hibernate.dialect.MariaDB106Dialect<% } else if (options['database'] == 'mysql') { %>org.hibernate.dialect.MySQL8Dialect<% } else if (options['database'] == 'postgresql') { %>org.hibernate.dialect.PostgreSQL10Dialect<% } else if (options['database'] == 'sqlserver') { %>org.hibernate.dialect.SQLServer2016Dialect<% } else if (options['database'] == 'oracle') { %>org.hibernate.dialect.Oracle12cDialect<% } else if (options['database'] == 'hsqldb') { %>org.hibernate.dialect.HSQLDialect<% } else { %><% }%>
    cache:
        queries: false
        use_second_level_cache: false
        use_query_cache: false
dataSource:
    pooled: true
    driverClassName: <% if (options['database'] == 'h2') { %>org.h2.Driver<% } else if (options['database'] == 'mysql') { %>com.mysql.cj.jdbc.Driver<% } else if (options['database'] == 'mariadb') { %>org.mariadb.jdbc.Driver<% } else if (options['database'] == 'postgresql') { %>org.postgresql.Driver<% } else if (options['database'] == 'sqlserver') { %>com.microsoft.sqlserver.jdbc.SQLServerDriver<% } else if (options['database'] == 'oracle') { %>oracle.jdbc.OracleDriver<% } else if (options['database'] == 'hsqldb') { %>org.hsqldb.jdbc.JDBCDriver<% } else { %><% } %>
    username: <% if (options['database'] == 'h2') { %>sa<% } else if (options['database'] == 'mysql') { %>root<% } else if (options['database'] == 'mariadb') { %>root<% } else if (options['database'] == 'postgresql') { %>postgres<% } else if (options['database'] == 'oracle') { %>sys<% } else if (options['database'] == 'hsqldb') { %>sa<% } else { %>''<% } %>
    password: <% if (options['database'] == 'h2') { %>''<% } else if (options['database'] == 'mysql') { %>''<% } else if (options['database'] == 'mariadb') { %>''<% } else if (options['database'] == 'postgresql') { %>'postgres'<% } else { %>''<% } %>

environments:
    development:
        dataSource:
            dbCreate: create-drop
            url: <% if (options['database'] == 'h2') { %>jdbc:h2:mem:@grace.codegen.projectSnakeCaseName@_dev;LOCK_TIMEOUT=10000;DB_CLOSE_ON_EXIT=FALSE<% } else if (options['database'] == 'mariadb') { %>jdbc:mariadb://localhost:3306/@grace.codegen.projectSnakeCaseName@_dev<% } else if (options['database'] == 'mysql') { %>jdbc:mysql://localhost:3306/@grace.codegen.projectSnakeCaseName@_dev<% } else if (options['database'] == 'postgresql') { %>jdbc:postgresql://localhost:5432/@grace.codegen.projectSnakeCaseName@_dev<% } else if (options['database'] == 'sqlserver') { %>jdbc:sqlserver://localhost:1433/@grace.codegen.projectSnakeCaseName@_dev<% } else if (options['database'] == 'oracle') { %>jdbc:oracle:thin:@localhost:1521/@grace.codegen.projectSnakeCaseName@_dev<% } else if (options['database'] == 'hsqldb') { %>jdbc:hsqldb:mem:@grace.codegen.projectSnakeCaseName@_dev;DB_CLOSE_DELAY=-1<% } else { %><% } %>
    test:
        dataSource:
            dbCreate: update
            url: <% if (options['database'] == 'h2') { %>jdbc:h2:mem:@grace.codegen.projectSnakeCaseName@_test;LOCK_TIMEOUT=10000;DB_CLOSE_ON_EXIT=FALSE<% } else if (options['database'] == 'mariadb') { %>jdbc:mariadb://localhost:3306/@grace.codegen.projectSnakeCaseName@_test<% } else if (options['database'] == 'mysql') { %>jdbc:mysql://localhost:3306/@grace.codegen.projectSnakeCaseName@_test<% } else if (options['database'] == 'postgresql') { %>jdbc:postgresql://localhost:5432/@grace.codegen.projectSnakeCaseName@_test<% } else if (options['database'] == 'sqlserver') { %>jdbc:sqlserver://localhost:1433/@grace.codegen.projectSnakeCaseName@_test<% } else if (options['database'] == 'oracle') { %>jdbc:oracle:thin:@localhost:1521/@grace.codegen.projectSnakeCaseName@_test<% } else if (options['database'] == 'hsqldb') { %>jdbc:hsqldb:mem:@grace.codegen.projectSnakeCaseName@_test;DB_CLOSE_DELAY=-1<% } else { %><% } %>
    production:
        dataSource:
            dbCreate: none
            url: <% if (options['database'] == 'h2') { %>jdbc:h2:./@grace.codegen.projectSnakeCaseName@_prod;LOCK_TIMEOUT=10000;DB_CLOSE_ON_EXIT=FALSE<% } else if (options['database'] == 'mariadb') { %>jdbc:mariadb://localhost:3306/@grace.codegen.projectSnakeCaseName@_prod<% } else if (options['database'] == 'mysql') { %>jdbc:mysql://localhost:3306/@grace.codegen.projectSnakeCaseName@_prod<% } else if (options['database'] == 'postgresql') { %>jdbc:postgresql://localhost:5432/@grace.codegen.projectSnakeCaseName@_prod<% } else if (options['database'] == 'sqlserver') { %>jdbc:sqlserver://localhost:1433/@grace.codegen.projectSnakeCaseName@_prod<% } else if (options['database'] == 'oracle') { %>jdbc:oracle:thin:@localhost:1521/@grace.codegen.projectSnakeCaseName@_prod<% } else if (options['database'] == 'hsqldb') { %>jdbc:hsqldb:hsql://localhost:9001/@grace.codegen.projectSnakeCaseName@_prod<% } else { %><% } %>
